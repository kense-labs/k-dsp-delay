---- MODULE Contract ----
\* sync: b8b11dae04814f79003dc6cbabcf60c135b60e65
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@b8b11da
\* anchor accepted: verification/model.k:5@b8b11da
\* anchor post: verification/model.k:5@b8b11da
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3}
Observed == {3}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@b8b11da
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
