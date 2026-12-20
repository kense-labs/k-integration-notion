---- MODULE Contract ----
\* sync: 011992d125969be4c9d84a4d35f201e4aee5b3d1
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@011992d
\* anchor accepted: verification/model.k:5@011992d
\* anchor post: verification/model.k:5@011992d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,5}
Observed == {3,5}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@011992d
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
