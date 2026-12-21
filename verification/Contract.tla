---- MODULE Contract ----
\* sync: 7f38582a1f5d29195e4d157980e3c9c6d0e2b90e
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@7f38582
\* anchor accepted: verification/model.k:5@7f38582
\* anchor post: verification/model.k:5@7f38582
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8}
Observed == {3,4,5,6,7,8}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@7f38582
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
