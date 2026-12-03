---
name: as-built
description: The document that describes a system is part of that system — changed in the same change that changes the system, corrected on the spot when it is merely found to be wrong, recording a rule nothing enforces as unenforced with the decision attached, shipping the measurement that would settle any comparative claim it makes, checking a claim about a mechanism against the mechanism rather than leaving a sentence that reads as coverage, and writing a value derived from an unsettled input as the derivation and its branches rather than as the result.
---

# As-built

*A document is part of the system it describes, and the evidence for a discrepancy decays from the
moment it is found.*

**Named:** stop the line — Taiichi Ohno, *Toyota Production System*, 1978. As-built record
documents — AIA Document A201–2017, *General Conditions of the Contract for Construction*, §3.11,
which requires a record set marked to show the work as actually executed.
[Lineage](../LINEAGE.md#stop-the-line--ohno-1978).

**The document that describes a system is part of that system.** It is not a report about the work,
written afterwards by whoever has time. A reader who cannot trust it has to re-derive the system from
the system, which is the cost the document existed to remove.

- **A change to a system updates the document that describes it, in the same change.** Not a
  follow-up, not a ticket. This is the documentation analogue of the rule that new or modified
  behaviour gets its test in the same change, and it holds for the same reason: the change and the
  record of it are one unit of work, and splitting them means one of the halves does not happen.
- **State what is, not what was decided.** The document describes the system as it stands. The
  reasoning that led there belongs in the plan, the commit message or a decision record — places that
  are dated by construction and are not read as current. "A decision record" below says what one of
  those is and when a decision has earned one.
- **A setting observed is a setting changed, for this purpose.** Reading a live system and finding it
  configured differently from its document is a discrepancy that has already happened; the reading is
  simply when it was noticed.
- **Correct on discovery.** See "Found wrong" below.
- **If nothing describes it, that is the finding.** A system with no document is not exempt from this
  rule — it is the case the rule is most expensive to have skipped. Write the short true version now
  rather than the complete one later.
- **A rule nothing enforces is recorded as unenforced, with the decision attached.** The failure here
  is particular to absence, which is why it needs its own line: a structure built differently from the
  drawing leaves a trace that contradicts the drawing, and a rule nothing enforces leaves no trace at
  all — so the document asserting it is the only evidence there is, and it reads as coverage. Writing
  the gap down is the same move risk management makes with an exposure nobody is going to remediate:
  it is entered with that decision attached rather than left out because nothing was done about it —
  **accepted risk** (ISO 31000:2018, *Risk management — Guidelines*). The decision is what makes it a
  record; *unenforced* with nothing beside it is a defect waiting to be rediscovered.
- **A comparative claim in a document is an empirical claim, so the document ships what would settle
  it.** *Faster*, *cheaper*, *smaller*, *scales*, *catches more* — each is a sentence a measurement
  could contradict. **Falsifiability** asks only that it could be (Karl Popper, *Logik der Forschung*,
  1934, which [`testing.md`](testing.md) names for tests); a document is held to more than that,
  because the party making the claim and the party publishing it are the same one, so nobody with an
  incentive to try will contradict it. Either the measurement that would settle it ships beside the
  claim, or the claim is cut back to what the document can show.
- **A claim a document makes about a mechanism is checked against the mechanism, or it is cut back to
  what can be checked.** This is the unenforced-rule line above read from the other end, and the
  two failures are mirror images that feel nothing alike: there a rule is written down and nothing
  carries it out, here something is carried out and the document says the wrong thing about what.
  The argument is the same one and it is the reason this needs its own line — a false claim about a
  mechanism leaves no trace either, so the document asserting it is the only evidence there is, and
  it reads as coverage exactly the way an unenforced rule does. A count that was true when it was
  typed, a list called complete, a sentence about what something does when nothing has configured
  it: each is a claim a reader will act on and none of them fails anything when it goes wrong. The
  comparative-claim line above is this one narrowed to *faster* and *cheaper*, where the
  measurement has to be taken; here it does not, because what would settle the claim is the
  mechanism itself and it is in the same repository as the sentence. So either something derives
  the claim from the mechanism, or the claim is recorded as unenforced with the decision attached,
  under the line above. **A document that describes its own enforcement is as-built documentation
  about the thing its reader is standing in**, which is why the rule belongs here and not in a
  document about tests.
- **A value derived from an input that is not settled is written as the derivation, never as the
  result.** The rule that computes it may be exact and the computation correct, and the result is
  still one branch of an open question, stated in the voice the document keeps for what is closed.
  This is not the drift [`clean-code.md`](clean-code.md) is about — there is no source for the copy
  to diverge from, which is why that document's test of who keeps a second copy true returns
  *clean* here while the value spreads anyway — and it is not the line above, whose remedy is to
  derive the claim from the mechanism, because here the derivation is what produced the claim. What
  spreads it is that a result is cheaper to repeat than a derivation is to re-run, so each document
  downstream takes the value and leaves the conditions behind, and one branch of an open question
  arrives everywhere carrying the authority of the rule it came from and none of its inputs. So the
  document carries the placeholder the result would occupy, one row for each reading of the open
  input with what each costs — a set of candidates carried and narrowed as information arrives
  rather than one chosen before the information exists (Allen Ward, Jeffrey Liker, John Cristiano
  and Durward Sobek, "The Second Toyota Paradox: How Delaying Decisions Can Make Better Cars
  Faster", 1995) — and the name of the decision that closes it. [`planning.md`](planning.md)'s
  `Pre-phase SHA` is this rule obeyed in one table cell.

## A decision record

**A decision record is one to three sentences: what the context was, what was decided, and why.**
That is the whole required form — narrower than the architecture decision record it is named from
(Michael Nygard, "Documenting Architecture Decisions", 2011), whose template carries status,
context, decision and consequences as headings. Status, the options considered and the consequences
are added where a reader needs them and left out where they would be ceremony — a template filled
in to be complete is how the three sentences that matter end up on page two.

**A decision has earned one when all three of these hold.** It is **hard to reverse**; it is
**surprising** to a reader who does not have the context that produced it; and it was a **real
trade-off**, with alternatives that were genuinely available. Miss one and there is nothing to
record: an easy decision is simply reversed when it stops fitting, an unsurprising one raises no
question for a record to answer, and a decision with no alternative is a constraint — which is part
of what the system *is*, and belongs in the document that says so. The three conditions are the
whole gate, and they are strict on purpose: a project that records every decision has built a second
changelog nobody reads, and the few records that were worth writing are now buried in it.

**It lives in the repository the decision concerns, as `docs/adr/NNNN-slug.md`, and the first record
that is earned creates the directory.** Whoever meets the surprising code is in that repository, and
the record has to be reachable from there rather than from wherever the work was planned. The path
is named here instead of left to each project to invent, because a location re-derived per project
is a location that drifts — and then the pointer above dangles again in a new way.

**This is a third kind of document, and that is why neither of the other two may carry it.** A plan
says what is intended and is superseded by the work it authorized; an as-built document says what
is; a decision record says why what is, is what it is. The plan cannot hold it because the plan is
replaced, and this document cannot hold it because reasoning stated here reads as current policy
rather than as a choice someone made on a date.

## Found wrong

**A document found to disagree with the system is corrected in the change that found it**, at the
moment of discovery, not queued.

The reason is that the evidence is never again this good. Whoever found the discrepancy has the
system in front of them, knows what they ran to see it, and knows which of the two is right. An hour
later that is a question someone has to re-open; a week later it is an archaeology task, and the
usual outcome is that the document is left alone because nobody can prove it wrong any more.

The cost of deferring is not the edit that was postponed. It is that every reader between the
discovery and the correction is misled by a document someone already knew was false — and they act on
it, because the document is the thing that exists to be acted on.

Two consequences worth stating, because they are the ones people argue with:

- **A correction is in scope by definition.** It is not scope creep to fix the document your change
  just falsified, and it is not scope creep to fix the one you happened to disprove on the way. The
  boundary is the discrepancy you found, not the file it lives in.
- **Small and true beats complete and late.** A one-line correction landed today is worth more than
  the rewrite that would have been thorough. The rewrite is a separate piece of work, and it is
  allowed to be planned; the correction is not allowed to wait for it.

## A value whose input is open

**The breach is observable exactly where the input has a declared home, which is why declaring it
is part of the rule rather than a precondition for applying it.** A result nobody can trace to an
input is unfalsifiable by construction: nothing distinguishes one that was derived from one that
was typed, and no sweep over prose can tell a document asserting a name from a document quoting
one, which is [`tenancy.md`](tenancy.md)'s reason rather than a gap in anybody's patterns. A rule
demanding only that the derivation be written would therefore be a preference, however well
argued — its violation indistinguishable from compliance.

**Declared, the value is a surface that can be derived**, and whatever holds the other projections
([`retrieval.md`](retrieval.md)) holds this one: a result typed beside a declared input disagrees
with it, and a disagreement is a thing a check can see. While the input is open, what the
projection emits is the placeholder and the name of the open decision, never a candidate — the
declared gap reaching a value instead of a corpus, and the one case where emitting nothing would
itself be the defect, since silence is what let the result read as settled.

**Where the input has no declared home, that is the finding**, which is the answer the list above
gives for a system nothing describes and holds here for the same reason. A branch table written
over an undeclared input repairs this document and leaves the next one to re-derive from nothing.
