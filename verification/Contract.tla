---- MODULE Contract ----
\* sync: 896087ed2e487a35fdf9fa7eb4d5a0a30edb932d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@896087e
\* anchor accepted: verification/model.k:5@896087e
\* anchor post: verification/model.k:5@896087e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5}
Observed == {3,4,5}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@896087e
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
