import javax.swing.*;
import java.awt.*;
import java.awt.event.*;
import java.net.URL;
import java.text.BreakIterator;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.ResourceBundle;
import java.util.MissingResourceException;
import CLIPSJNI.*;

class CandyDemo implements ActionListener {
    JLabel displayLabel;
    JPanel imagesPanel;
    JButton nextButton;
    JButton prevButton;
    JPanel choicesPanel;
    ButtonGroup choicesButtons;
    ResourceBundle candyResources;

    Environment clips;
    boolean isExecuting = false;
    Thread executionThread;

    CandyDemo() {
        try {
            candyResources = ResourceBundle.getBundle("resources.CandyResources", Locale.getDefault());
        } catch (MissingResourceException mre) {
            mre.printStackTrace();
            return;
        }

        JFrame jfrm = new JFrame(candyResources.getString("CandyDemo"));
        jfrm.getContentPane().setLayout(new BorderLayout(10, 10));
        jfrm.setSize(900, 640);
        jfrm.setLocationRelativeTo(null);
        jfrm.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);

        JPanel displayPanel = new JPanel(new BorderLayout(10, 10));
        displayPanel.setBorder(BorderFactory.createEmptyBorder(15, 15, 5, 15));
        displayLabel = new JLabel("", SwingConstants.CENTER);
        imagesPanel = new JPanel();
        JPanel imagesHolder = new JPanel(new FlowLayout(FlowLayout.CENTER, 15, 15));
        imagesHolder.add(imagesPanel);
        JScrollPane imagesScroll = new JScrollPane(imagesHolder);
        imagesScroll.setBorder(BorderFactory.createEmptyBorder());
        choicesPanel = new JPanel();
        JPanel questionPanel = new JPanel(new BorderLayout(10, 10));
        questionPanel.add(displayLabel, BorderLayout.NORTH);
        questionPanel.add(choicesPanel, BorderLayout.CENTER);
        displayPanel.add(questionPanel, BorderLayout.NORTH);
        displayPanel.add(imagesScroll, BorderLayout.CENTER);

        choicesButtons = new ButtonGroup();

        JPanel buttonPanel = new JPanel();
        prevButton = new JButton(candyResources.getString("Prev"));
        prevButton.setActionCommand("Prev");
        buttonPanel.add(prevButton);
        prevButton.addActionListener(this);

        nextButton = new JButton(candyResources.getString("Next"));
        nextButton.setActionCommand("Next");
        buttonPanel.add(nextButton);
        nextButton.addActionListener(this);

        jfrm.getContentPane().add(displayPanel, BorderLayout.CENTER);
        jfrm.getContentPane().add(buttonPanel, BorderLayout.SOUTH);

        clips = new Environment();
        clips.load(rulesFile());
        clips.reset();
        runCandy();

        jfrm.setVisible(true);
    }

    /** Rules file in the working directory, or next to the packaged .exe application. */
    private static String rulesFile() {
        String[] paths = {"candydemo.clp", "app/candydemo.clp"};
        for (String path : paths) {
            if (new java.io.File(path).exists()) {
                return path;
            }
        }
        return System.getProperty("candy.rules", paths[0]);
    }

    private ImageIcon loadCandyIcon(String candyKey) {
        String[] paths = {
                "images/" + candyKey + ".png",
                "src/images/" + candyKey + ".png"
        };
        ImageIcon icon = null;
        for (String path : paths) {
            ImageIcon candidate = new ImageIcon(path);
            if (candidate.getIconWidth() > 0) {
                icon = candidate;
                break;
            }
        }
        if (icon == null) {
            URL imgUrl = getClass().getResource("/images/" + candyKey + ".png");
            if (imgUrl != null) {
                icon = new ImageIcon(imgUrl);
            }
        }
        if (icon != null && icon.getIconWidth() > 0) {
            int maxDim = 90;
            int w = icon.getIconWidth();
            int h = icon.getIconHeight();
            if (w > maxDim || h > maxDim) {
                double scale = Math.min((double) maxDim / w, (double) maxDim / h);
                Image scaled = icon.getImage().getScaledInstance(
                        (int) (w * scale), (int) (h * scale), Image.SCALE_SMOOTH
                );
                return new ImageIcon(scaled);
            }
            return icon;
        }
        return null;
    }

    private void nextUIState() throws Exception {
        String evalStr = "(find-all-facts ((?f state-list)) TRUE)";
        String currentID = clips.eval(evalStr).get(0).getFactSlot("current").toString();

        evalStr = "(find-all-facts ((?f UI-state)) (eq ?f:id " + currentID + "))";
        PrimitiveValue fv = clips.eval(evalStr).get(0);

        String stateType = fv.getFactSlot("state").toString();
        String displayKey = fv.getFactSlot("display").symbolValue();

        imagesPanel.removeAll();

        if (stateType.equals("final")) {
            nextButton.setActionCommand("Restart");
            nextButton.setText(candyResources.getString("Restart"));
            prevButton.setVisible(true);

            wrapLabelText(displayLabel, candyResources.getString("RecommendedCandy"));

            PrimitiveValue candiesPv = fv.getFactSlot("candies");
            imagesPanel.setLayout(new GridLayout(0, Math.max(1, Math.min(5, candiesPv.size())), 10, 10));
            for (int i = 0; i < candiesPv.size(); i++) {
                String candyKey = candiesPv.get(i).symbolValue();
                String candyName = candyResources.getString(candyKey);

                ImageIcon icon = loadCandyIcon(candyKey);
                JLabel itemLabel = new JLabel(candyName, icon, SwingConstants.CENTER);
                itemLabel.setVerticalTextPosition(SwingConstants.BOTTOM);
                itemLabel.setHorizontalTextPosition(SwingConstants.CENTER);
                imagesPanel.add(itemLabel);
            }
        } else {
            String theText = candyResources.getString(displayKey);
            wrapLabelText(displayLabel, theText);

            if (stateType.equals("initial")) {
                nextButton.setActionCommand("Next");
                nextButton.setText(candyResources.getString("Next"));
                prevButton.setVisible(false);
            } else {
                nextButton.setActionCommand("Next");
                nextButton.setText(candyResources.getString("Next"));
                prevButton.setVisible(true);
            }
        }

        imagesPanel.revalidate();
        imagesPanel.repaint();

        choicesPanel.removeAll();
        choicesButtons = new ButtonGroup();
        PrimitiveValue pv = fv.getFactSlot("valid-answers");
        String selected = fv.getFactSlot("response").toString();

        for (int i = 0; i < pv.size(); i++) {
            PrimitiveValue bv = pv.get(i);
            String ansKey = bv.toString();
            JRadioButton rButton = new JRadioButton(
                    candyResources.getString(ansKey),
                    ansKey.equals(selected)
            );
            rButton.setActionCommand(ansKey);
            choicesPanel.add(rButton);
            choicesButtons.add(rButton);
        }

        choicesPanel.revalidate();
        choicesPanel.repaint();

        executionThread = null;
        isExecuting = false;
    }

    public void actionPerformed(ActionEvent ae) {
        try {
            onActionPerformed(ae);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private PrimitiveValue stateList() throws Exception {
        return clips.eval("(find-all-facts ((?f state-list)) TRUE)").get(0);
    }

    private String responseOf(String id) throws Exception {
        return clips.eval("(find-all-facts ((?f UI-state)) (eq ?f:id " + id + "))")
                .get(0).getFactSlot("response").toString();
    }

    /**
     * Called when the user went back and changed an answer. Returns the answers given
     * before that question (oldest first) plus the new one, or null if the question
     * is the newest one or the answer is unchanged. "none" marks the welcome screen.
     */
    private List<String> answersToReplay(String currentID, String newAnswer) throws Exception {
        PrimitiveValue sequence = stateList().getFactSlot("sequence"); // newest first
        if (sequence.get(0).toString().equals(currentID) || responseOf(currentID).equals(newAnswer)) {
            return null;
        }
        List<String> answers = new ArrayList<>();
        for (int i = sequence.size() - 1; !sequence.get(i).toString().equals(currentID); i--) {
            answers.add(responseOf(sequence.get(i).toString()));
        }
        answers.add(newAnswer);
        return answers;
    }

    private void replay(List<String> answers) throws Exception {
        clips.reset();
        clips.run();
        for (String answer : answers) {
            String id = stateList().getFactSlot("current").toString();
            clips.assertString("(next " + id + (answer.equals("none") ? "" : " " + answer) + ")");
            clips.run();
        }
    }

    public void runCandy() {
        runCandy(null);
    }

    private void runCandy(final List<String> answers) {
        Runnable runThread = new Runnable() {
            public void run() {
                try {
                    if (answers == null) {
                        clips.run();
                    } else {
                        replay(answers);
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
                SwingUtilities.invokeLater(new Runnable() {
                    public void run() {
                        try {
                            nextUIState();
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                });
            }
        };
        isExecuting = true;
        executionThread = new Thread(runThread);
        executionThread.start();
    }

    public void onActionPerformed(ActionEvent ae) throws Exception {
        if (isExecuting) return;
        String evalStr = "(find-all-facts ((?f state-list)) TRUE)";
        String currentID = clips.eval(evalStr).get(0).getFactSlot("current").toString();

        if (ae.getActionCommand().equals("Next")) {
            ButtonModel selection = choicesButtons.getSelection();
            if (choicesButtons.getButtonCount() == 0 || selection == null) {
                clips.assertString("(next " + currentID + ")");
            } else {
                List<String> answers = answersToReplay(currentID, selection.getActionCommand());
                if (answers != null) {
                    runCandy(answers);
                    return;
                }
                clips.assertString("(next " + currentID + " " + selection.getActionCommand() + ")");
            }
            runCandy();
        } else if (ae.getActionCommand().equals("Restart")) {
            clips.reset();
            runCandy();
        } else if (ae.getActionCommand().equals("Prev")) {
            clips.assertString("(prev " + currentID + ")");
            runCandy();
        }
    }

    private void wrapLabelText(JLabel label, String text) {
        int containerWidth = 600;
        FontMetrics fm = label.getFontMetrics(label.getFont());
        int textWidth = SwingUtilities.computeStringWidth(fm, text);
        int desiredWidth = (textWidth <= containerWidth) ? containerWidth : (int) (textWidth / ((textWidth + containerWidth) / containerWidth));

        BreakIterator boundary = BreakIterator.getWordInstance();
        boundary.setText(text);
        StringBuffer trial = new StringBuffer();
        StringBuffer real = new StringBuffer("<html><center>");

        int start = boundary.first();
        for (int end = boundary.next(); end != BreakIterator.DONE; start = end, end = boundary.next()) {
            String word = text.substring(start, end);
            trial.append(word);
            int trialWidth = SwingUtilities.computeStringWidth(fm, trial.toString());
            if (trialWidth > containerWidth) {
                trial = new StringBuffer(word);
                real.append("<br>").append(word);
            } else if (trialWidth > desiredWidth) {
                trial = new StringBuffer("");
                real.append(word).append("<br>");
            } else {
                real.append(word);
            }
        }
        real.append("</html>");
        label.setText(real.toString());
    }

    public static void main(String args[]) {
        SwingUtilities.invokeLater(() -> new CandyDemo());
    }
}