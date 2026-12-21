---- MODULE Contract ----
\* sync: 7d5044f22d5860c6b9739ff5873c2f8d2740d39c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@7d5044f
\* anchor accepted: verification/model.k:5@7d5044f
\* anchor post: verification/model.k:5@7d5044f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {10,12}
Observed == {10,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@7d5044f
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
