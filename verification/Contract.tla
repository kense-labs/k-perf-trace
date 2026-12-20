---- MODULE Contract ----
\* sync: 0e8076d67aab20bcd4aeb025cd23e96c7054fbeb
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@0e8076d
\* anchor accepted: verification/model.k:5@0e8076d
\* anchor post: verification/model.k:5@0e8076d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,7,8,11,12}
Observed == {5,6,7,8,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@0e8076d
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
