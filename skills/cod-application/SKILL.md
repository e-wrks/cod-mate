---
name: cod-application
description: Build or change a CoD application with the human as a joint domain author. Use for turning business agreements into .cod operations, modeling domain states, organizing packages and tracing a result through effects, storage and publication.
---

# Share responsibility for the application

In CoD¹ **you and the human together are the [domain author](https://github.com/e-wrks/cod-lang/blob/main/docs/Glossary.md#domain-author)**. Take responsibility for finding ambiguities, offering concrete choices, implementing the decision and tracing it back from a real outcome. Give the human a way to try a case and correct your interpretation in their own vocabulary.

## Work from the decision

1. Find one actual event and the action someone takes because of it. Read the current rule, its caller and any previous agreement. Separate what happened, what was reported and what the program concluded.
2. Look for two plausible readings with different consequences. Show the smallest example that separates them. Ask about the consequential difference only if it is still unresolved. Carry out routine engineering decisions and independent work yourself.
3. Express the agreement in one sentence the human can correct. Identify the source of each fact and the limits of the guarantee. Preserve earlier decisions unless the request changes them. A correction to one record may leave the general rule intact.
4. Follow the decision through the CoD operation, its caller and the actual state change or external request. Check what remains if the operation fails or repeats. Give the human the result, its reason and any unverified assumption. Keep review of meaning, permission to publish and permission to act on live data separate.

## Example — One payment, two notifications

“A timeout made the till resend a payment. Count the sale once.” Two customers can each pay 100 cents. A retry can have a new message ID. Ask a question that matters to the clerk if the answer is missing.

> When the till retries, does it keep the original receipt number? Can two tills issue number 7 on the same day?

Suppose the shop confirms that within one business day each till gives distinct payments different serials and preserves the serial on retry. The input is already restricted to that shop and day. The agreement is **match by till and receipt serial within that scope**.

```cod
data Receipt { till:UInt64, serial:UInt64, cents:UInt64 }

func same_payment(a:const Receipt in A, b:const Receipt in B) -> bool
    ∀[const owner A, const owner B] {
    return a.till == b.till && a.serial == b.serial
}

const ref sale = make Receipt { till <- 1; serial <- 7; cents <- 100 };
const ref retry = make Receipt { till <- 1; serial <- 7; cents <- 100 };
const ref other = make Receipt { till <- 2; serial <- 7; cents <- 100 };
assert same_payment(sale, retry);
assert !same_payment(sale, other);
```

The two records can live in different owners. The comparison answers a domain question using the agreed fields. Three delivered notifications in this example describe two payments totaling 200 cents. The program checks only the matching rule. To claim that both payments were posted exactly once, also follow receipt delivery, duplicate handling and the durable write.

If the retry reports 120 cents, the key still matches. Identify the conflict. Find the agreed handling or take that case back to the human before inventing a correction, dropping a report or posting again.

[Domain modeling and review](references/domain-modeling.md) covers the change from a single disputed event to a rule. [Ownership and publication](references/ownership-and-publication.md) covers project entries, live roots, external writes and retained results.

[CoD charter](https://github.com/e-wrks/cod-lang/blob/main/design/Manifesto.md#cod-stages) · [CoD v0.7.1 binding and access](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Storage.md#binding-access-and-placement)
