---- MODULE Contract ----
\* sync: 9a488c0885900c405144c2b3073933beb4f44749
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@9a488c0
\* anchor accepted: verification/model.k:5@9a488c0
\* anchor post: verification/model.k:5@9a488c0
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3}
Observed == {3}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@9a488c0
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
