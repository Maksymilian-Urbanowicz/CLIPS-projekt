(deftemplate UI-state
  (slot id (default-dynamic (gensym*)))
  (slot display)
  (multislot candies)
  (slot relation-asserted (default none))
  (slot response (default none))
  (multislot valid-answers)
  (slot state (default middle)))

(deftemplate state-list
  (slot current)
  (multislot sequence))

(defrule startup
=>
  (assert (UI-state (display WelcomeMessage)
            (relation-asserted start)
            (state initial)
            (valid-answers))))

(defrule start-question
  (logical (start))
=>
  (assert (UI-state (display JapanQuestion)
            (relation-asserted in-japan)
            (response No)
            (valid-answers Yes No))))

(defrule japan-yes
  (logical (in-japan Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_01)
            (state final))))

(defrule movies-question
  (logical (in-japan No))
=>
  (assert (UI-state (display MoviesQuestion)
            (relation-asserted at-movies)
            (response No)
            (valid-answers Yes No))))

(defrule movies-yes
  (logical (at-movies Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_03 candy_04 candy_08 candy_13 candy_14 candy_15)
            (state final))))

(defrule great-depression-question
  (logical (at-movies No))
=>
  (assert (UI-state (display GreatDepressionQuestion)
            (relation-asserted great-depression)
            (response No)
            (valid-answers Yes No))))

(defrule great-depression-yes
  (logical (great-depression Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_05 candy_06 candy_07 candy_12 candy_16)
            (state final))))

(defrule wyld-stallyns-question
  (logical (great-depression No))
=>
  (assert (UI-state (display WyldStallynsQuestion)
            (relation-asserted wyld-stallyns)
            (response No)
            (valid-answers Yes No))))

(defrule wyld-stallyns-yes
  (logical (wyld-stallyns Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_18 candy_19)
            (state final))))

(defrule at-fair-question
  (logical (wyld-stallyns No))
=>
  (assert (UI-state (display FairQuestion)
            (relation-asserted at-fair)
            (response No)
            (valid-answers Yes No))))

(defrule at-fair-yes
  (logical (at-fair Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_22 candy_24 candy_26)
            (state final))))

(defrule care-teeth-question
  (logical (at-fair No))
=>
  (assert (UI-state (display ToothQuestion)
            (relation-asserted care-teeth)
            (response Yes)
            (valid-answers Yes No))))

(defrule care-teeth-no
  (logical (care-teeth No))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_20 candy_21 candy_27 candy_28 candy_29)
            (state final))))

(defrule thurgood-question
  (logical (care-teeth Yes))
=>
  (assert (UI-state (display ThurgoodQuestion)
            (relation-asserted name-thurgood)
            (response No)
            (valid-answers Yes No))))

(defrule thurgood-yes
  (logical (name-thurgood Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_31)
            (state final))))

(defrule charlie-bucket-question
  (logical (name-thurgood No))
=>
  (assert (UI-state (display CharlieBucketQuestion)
            (relation-asserted charlie-bucket)
            (response No)
            (valid-answers Yes No))))

(defrule charlie-bucket-yes
  (logical (charlie-bucket Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_32)
            (state final))))

(defrule vending-machine-question
  (logical (charlie-bucket No))
=>
  (assert (UI-state (display VendingMachineQuestion)
            (relation-asserted vending-machine)
            (response No)
            (valid-answers Yes No))))

(defrule vending-machine-yes
  (logical (vending-machine Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_30 candy_33)
            (state final))))

(defrule under-16-question
  (logical (vending-machine No))
=>
  (assert (UI-state (display Under16Question)
            (relation-asserted under-16)
            (response No)
            (valid-answers Yes No))))

(defrule under-10-question
  (logical (under-16 Yes))
=>
  (assert (UI-state (display Under10Question)
            (relation-asserted under-10)
            (response No)
            (valid-answers Yes No))))

(defrule under-10-yes
  (logical (under-10 Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_36 candy_37 candy_38 candy_41 candy_42)
            (state final))))

(defrule under-10-no
  (logical (under-10 No))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_45 candy_46 candy_47 candy_51 candy_52 candy_53 candy_54)
            (state final))))

(defrule eating-chalk-question
  (logical (under-16 No))
=>
  (assert (UI-state (display ChalkQuestion)
            (relation-asserted eating-chalk)
            (response No)
            (valid-answers Yes No))))

(defrule eating-chalk-yes
  (logical (eating-chalk Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_34 candy_35 candy_40)
            (state final))))

(defrule play-with-it-question
  (logical (eating-chalk No))
=>
  (assert (UI-state (display PlayWithItQuestion)
            (relation-asserted play-with-it)
            (response No)
            (valid-answers Yes No))))

(defrule play-with-it-yes
  (logical (play-with-it Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_43 candy_48 candy_49)
            (state final))))

(defrule fruity-question
  (logical (play-with-it No))
=>
  (assert (UI-state (display FruityQuestion)
            (relation-asserted fruity)
            (response No)
            (valid-answers Yes No))))

(defrule rainbow-question
  (logical (fruity Yes))
=>
  (assert (UI-state (display TasteTheRainbowQuestion)
            (relation-asserted rainbow)
            (response No)
            (valid-answers Yes No))))

(defrule rainbow-yes
  (logical (rainbow Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_50)
            (state final))))

(defrule rainbow-no
  (logical (rainbow No))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_56 candy_59 candy_60)
            (state final))))

(defrule licorice-question
  (logical (fruity No))
=>
  (assert (UI-state (display LicoriceQuestion)
            (relation-asserted licorice)
            (response No)
            (valid-answers Yes No))))

(defrule real-licorice-question
  (logical (licorice Yes))
=>
  (assert (UI-state (display RealLicoriceQuestion)
            (relation-asserted real-licorice)
            (response No)
            (valid-answers Yes No))))

(defrule real-licorice-yes
  (logical (real-licorice Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_62 candy_63)
            (state final))))

(defrule real-licorice-no
  (logical (real-licorice No))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_57 candy_58)
            (state final))))

(defrule easter-question
  (logical (licorice No))
=>
  (assert (UI-state (display EasterQuestion)
            (relation-asserted easter)
            (response No)
            (valid-answers Yes No))))

(defrule easter-yes
  (logical (easter Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_61 candy_65)
            (state final))))

(defrule diet-question
  (logical (easter No))
=>
  (assert (UI-state (display DietQuestion)
            (relation-asserted diet)
            (response No)
            (valid-answers Yes No))))

(defrule diet-yes
  (logical (diet Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_64)
            (state final))))

(defrule truck-stop-question
  (logical (diet No))
=>
  (assert (UI-state (display TruckStopQuestion)
            (relation-asserted truck-stop)
            (response No)
            (valid-answers Yes No))))

(defrule truck-stop-yes
  (logical (truck-stop Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_66 candy_67 candy_70 candy_71)
            (state final))))

(defrule coconut-question
  (logical (truck-stop No))
=>
  (assert (UI-state (display CoconutQuestion)
            (relation-asserted coconut)
            (response No)
            (valid-answers Yes No))))

(defrule coconut-yes
  (logical (coconut Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_68 candy_72)
            (state final))))

(defrule couch-cushions-question
  (logical (coconut No))
=>
  (assert (UI-state (display CouchCushionsQuestion)
            (relation-asserted couch-cushions)
            (response No)
            (valid-answers Yes No))))

(defrule couch-cushions-yes
  (logical (couch-cushions Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_74 candy_75 candy_76 candy_77)
            (state final))))

(defrule toothpaste-question
  (logical (couch-cushions No))
=>
  (assert (UI-state (display ToothpasteQuestion)
            (relation-asserted toothpaste)
            (response No)
            (valid-answers Yes No))))

(defrule toothpaste-yes
  (logical (toothpaste Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_73)
            (state final))))

(defrule sundae-question
  (logical (toothpaste No))
=>
  (assert (UI-state (display SundaeQuestion)
            (relation-asserted sundae)
            (response No)
            (valid-answers Yes No))))

(defrule sundae-yes
  (logical (sundae Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_80 candy_83 candy_84)
            (state final))))

(defrule nothing-else-question
  (logical (sundae No))
=>
  (assert (UI-state (display NothingElseQuestion)
            (relation-asserted nothing-else)
            (response No)
            (valid-answers Yes No))))

(defrule nothing-else-yes
  (logical (nothing-else Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_79 candy_82 candy_85 candy_86 candy_90)
            (state final))))

(defrule old-fashioned-question
  (logical (nothing-else No))
=>
  (assert (UI-state (display OldFashionedQuestion)
            (relation-asserted old-fashioned)
            (response No)
            (valid-answers Yes No))))

(defrule classic-question
  (logical (old-fashioned Yes))
=>
  (assert (UI-state (display ClassicQuestion)
            (relation-asserted classic)
            (response No)
            (valid-answers Yes No))))

(defrule classic-yes
  (logical (classic Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_87 candy_88 candy_89)
            (state final))))

(defrule classic-no
  (logical (classic No))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_92 candy_93 candy_94)
            (state final))))

(defrule time-of-month-question
  (logical (old-fashioned No))
=>
  (assert (UI-state (display TimeOfMonthQuestion)
            (relation-asserted time-of-month)
            (response No)
            (valid-answers Yes No))))

(defrule time-of-month-yes
  (logical (time-of-month Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_95 candy_96)
            (state final))))

(defrule love-nuts-question
  (logical (time-of-month No))
=>
  (assert (UI-state (display LoveNutsQuestion)
            (relation-asserted love-nuts)
            (response No)
            (valid-answers Yes No))))

(defrule love-nuts-yes
  (logical (love-nuts Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_98 candy_99 candy_100 candy_103 candy_104 candy_105)
            (state final))))

(defrule want-chocolate-question
  (logical (love-nuts No))
=>
  (assert (UI-state (display ChocolateQuestion)
            (relation-asserted want-chocolate)
            (response No)
            (valid-answers Yes No))))

(defrule want-chocolate-no
  (logical (want-chocolate No))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_101 candy_102 candy_106 candy_107)
            (state final))))

(defrule with-a-bite-question
  (logical (want-chocolate Yes))
=>
  (assert (UI-state (display BiteQuestion)
            (relation-asserted with-bite)
            (response No)
            (valid-answers Yes No))))

(defrule with-a-bite-yes
  (logical (with-bite Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_108 candy_109 candy_113 candy_114)
            (state final))))

(defrule mouth-love-you-question
  (logical (with-bite No))
=>
  (assert (UI-state (display MouthLoveYouQuestion)
            (relation-asserted mouth-love)
            (response No)
            (valid-answers Yes No))))

(defrule mouth-love-you-yes
  (logical (mouth-love Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_110 candy_111 candy_116 candy_117)
            (state final))))

(defrule christmas-question
  (logical (mouth-love No))
=>
  (assert (UI-state (display ChristmasQuestion)
            (relation-asserted christmas)
            (response No)
            (valid-answers Yes No))))

(defrule christmas-yes
  (logical (christmas Yes))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_118 candy_119 candy_123 candy_124 candy_128 candy_129)
            (state final))))

(defrule christmas-no
  (logical (christmas No))
=>
  (assert (UI-state (display RecommendedCandy)
            (candies candy_120 candy_125 candy_126 candy_130 candy_131)
            (state final))))

(defrule handle-next-no-change-none-middle-of-chain
  ?f1 <- (next ?id)
  ?f2 <- (state-list (current ?id) (sequence $? ?nid ?id $?))
=>
  (retract ?f1)
  (modify ?f2 (current ?nid)))

(defrule handle-next-response-none-end-of-chain
  ?f <- (next ?id)
  (state-list (sequence ?id $?))
  (UI-state (id ?id) (relation-asserted ?relation))
=>
  (retract ?f)
  (assert (add-response ?id)))

(defrule handle-next-no-change-middle-of-chain
  ?f1 <- (next ?id ?response)
  ?f2 <- (state-list (current ?id) (sequence $? ?nid ?id $?))
  (UI-state (id ?id) (response ?response))
=>
  (retract ?f1)
  (modify ?f2 (current ?nid)))

(defrule handle-next-change-middle-of-chain
  ?f1 <- (next ?id ?response)
  ?f2 <- (state-list (current ?id) (sequence $? ?nid ?id $?))
  ?f3 <- (UI-state (id ?id) (response ~?response))
=>
  (retract ?f1)
  (retract ?f3)
  (modify ?f2 (current ?nid) (sequence ?nid ?id)))

(defrule handle-next-response-end-of-chain
  ?f1 <- (next ?id ?response)
  (state-list (sequence ?id $?))
  ?f2 <- (UI-state (id ?id) (response ?expected) (relation-asserted ?relation))
=>
  (retract ?f1)
  (if (neq ?response ?expected) then (modify ?f2 (response ?response)))
  (assert (add-response ?id ?response)))

(defrule handle-add-response
  (logical (add-response ?id ?response))
  (UI-state (id ?id) (relation-asserted ?relation))
=>
  (assert (assertion ?relation ?response)))

(defrule assert-fact
  ?f <- (assertion ?relation ?response)
=>
  (retract ?f)
  (assert-string (str-cat "(" ?relation " " ?response ")")))

(defrule handle-add-response-none
  (logical (add-response ?id))
  (UI-state (id ?id) (relation-asserted ?relation))
=>
  (assert (assertion-none ?relation)))

(defrule assert-fact-none
  ?f <- (assertion-none ?relation)
=>
  (retract ?f)
  (assert-string (str-cat "(" ?relation ")")))

(defrule state-list-manager
  (UI-state (id ?id))
  ?f <- (state-list (sequence $?s))
  (test (not (member$ ?id ?s)))
=>
  (modify ?f (current ?id) (sequence ?id ?s)))

(defrule init-state-list
  (UI-state (id ?id))
  (not (state-list))
=>
  (assert (state-list (current ?id) (sequence ?id))))

(defrule handle-prev
  ?f1 <- (prev ?id)
  ?f2 <- (state-list (current ?id) (sequence $? ?id ?pid $?))
=>
  (retract ?f1)
  (modify ?f2 (current ?pid)))