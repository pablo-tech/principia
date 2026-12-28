---
name: warp
description: The delegation mode. Say "warp" to take an approved plan from approval to deployed product with no further check-ins — what that authorizes, the four things it still stops for, what a stop says and the form a decision crosses back in, why blast radius is read off the declared trigger rather than off your diff, why a procedure handed to a person is reduced to one act, the mark it starts with, the report it ends with, and where an item it is not going to finish has to land.
---

# Warp

*Delegation is only useful if its edges are fixed in advance.*

**Named:** mission command — Helmuth von Moltke, *Verordnungen für die höheren Truppenführer*
("Instructions for Large Unit Commanders"), 1869. The principal–agent problem — Stephen Ross, "The
Economic Theory of Agency: The Principal's Problem", *American Economic Review*, 1973.
[Lineage](../LINEAGE.md#mission-command--moltke-1869). Not making decisions that others should make
— Chester Barnard, *The Functions of the Executive*, 1938
([Lineage](../LINEAGE.md#not-making-decisions-that-others-should-make--barnard-1938)). Shared
decision making — Cathy Charles, Amiram Gafni and Tim Whelan, "Shared decision-making in the medical
encounter: what does it mean? (or it takes at least two to tango)", *Social Science & Medicine*,
1997 ([Lineage](../LINEAGE.md#shared-decision-making--charles-gafni-and-whelan-1997)). Framing
effects — Amos Tversky and Daniel Kahneman, "The Framing of Decisions and the Psychology of Choice",
*Science*, 1981
([Lineage](../LINEAGE.md#framing-effects--tversky-and-kahneman-1981)).

**"warp" means: take the plan from approval to deployed product with no further check-ins.**
Commit, push, open and merge the pull requests, run the migrations, set the secrets, deploy to
production, and make every decision along the way by best judgement. The authority is delegated at
the moment the word is said, and it overrides a standing "don't commit or push unless I ask".

A warp is scoped to one approved plan. It is not a standing grant, and it does not carry into the
next request.

**A warp marks its start in that plan, naming the phases it covers.** The report at the end says
what happened; without a mark at the beginning, nothing in the record says when the work began, and
no duration is recoverable from it afterwards — the branch and the pull request are both created
late, so neither one dates the work.

## What it still stops for

Warp covers reversible work. Four things are not reversible, and each one stops and asks however
small it looks:

- **Publishing externally.** Making a repository public, publishing a package, posting to anything
  the world can read. A minute of public is public forever; indexing and forks do not honour a
  reversal.
- **Destroying data.** Destructive migrations, dropping a table, deleting a bucket or a repository.
- **Spending money above noise.**
- **Losing a credential irreversibly.** This is the only one that is about *reading* rather than
  writing, and it cuts the other way: a warp is explicitly authorized to read credentials, and to
  commit one to the repository that holds them. It stops in two places. One is where a later step
  could not recover the value, and the ordering that follows is: salvage the credential first, then
  delete whatever held it. The other is the repository — *the one that holds them* is a repository
  whose own tracked declaration says it does, not merely the one the value was found in, because
  [rotation is the only removal](git.md#credentials-rotation-is-the-only-removal). So a warp refused
  there has not hit an obstacle; it has found a repository that never made that declaration, and
  committing the value anyway is the first bullet rather than a step in this one.

**An automated action fires on its declared condition, not on what you think you changed.** Where
merging to a branch runs a release job, that merge belongs to the owner however small the diff, and
*the diff not touching the published artefact is not an exemption* — the job keys on the push, not on
the paths. The general failure is an **automation surprise**: the operator's model of what an
automated system will do diverges from what it will do, and the divergence is discovered by the
system acting (Nadine Sarter and David Woods, "How in the World Did We Ever Get into That Mode? Mode
Error and Awareness in Supervisory Control", *Human Factors*, 1995). That literature is about a
running system whose state the operator cannot see, and here every trigger's condition is declared,
static and readable before the merge — which makes the remedy cheaper than anything it proposes and
the failure less forgivable. **Read the declaration.** Blast radius is read off the mechanism, and
"this change could not possibly have published anything" is a prediction about a trigger rather than
a fact about a diff.

## What a stop says

The section above says what a warp stops for. This one says what the stop itself has to be, because
a decision returned in the wrong form has not been returned.

**The invariant: an unresolved decision is never handed back and never resolved in silence.** A set
of options offered with no recommendation hands it back — the delegate holds the information and
declines to use it, which returns the work rather than the decision. A decision taken quietly
withholds it — the act is performed, the principal never learns a choice existed, and by the time it
surfaces the work is already built on it. Those are the same test failed in opposite directions,
which is why they are one rule. **Not making decisions that others should make** is one of the four
things the art of executive decision is said to consist in (Chester Barnard, *The Functions of the
Executive*, 1938), and a delegate who settles a question belonging to the principal has not been
decisive but has taken something.

**Which calls cross is a composition, not a preference.** A call settleable by reading the code, or
by weighing two costs that are both the delegate's to pay, is the delegate's to make — and to name
in one clause, so that it can still be overturned. What crosses is a decision only the principal
holds: a commercial judgement, a credential, a write reserved to them, the boundary of what was
asked. It crosses too wherever a different answer would produce materially different work, a
different artefact, or an irreversible act — **including where a conventional default exists.** A
default is a prediction about the usual case, and every stop this document enumerates is the unusual
one by construction, so the default's warrant is absent exactly where it would be leaned on.

**The recommendation is owed, and it is owed with a discipline's standard behind it.** Name the field
the decision belongs to, argue from that field's standard rather than from what is convenient in the
repository at hand, and carry the reasoning and not only the verdict: a verdict can be accepted or
refused and nothing else, while reasoning can be corrected. That is the strong form the clinical
literature gives this rule — the expert states the options and their consequences *and* recommends
one, and the choice stays the principal's (Cathy Charles, Amiram Gafni and Tim Whelan, 1997) — and an
expert who withholds the recommendation has not been neutral, they have abandoned the decision.

**An enumeration is not neutral, and the remedy is to say so rather than to claim otherwise.**
Whoever writes the options has already exercised part of the choice: logically equivalent
presentations of one decision produce systematically different answers (Amos Tversky and Daniel
Kahneman, 1981). So the options are declared non-exhaustive, what was excluded is said where the
question is asked rather than left to be noticed, the principal's own answer is always available, and
refusal stays available with it. Where no mechanism supplies that last option it is written out as a
closing line. This is a partial answer to an objection that has no complete one, and stating it as
partial is the whole of what is available.

## A procedure handed to a person is not a transaction

A warp that cannot take a step itself hands it over, which is delegation at its narrowest — and what
has to be fixed in advance there is not the intent but the **shape**. A sequence of steps carries no
all-or-nothing guarantee: the second step runs after the first has failed, so a guard on the first
step protects that step and nothing after it, and partial execution is a state nobody designed while
the real world has already moved. That is **atomicity** and its absence (the A in ACID — Jim Gray,
"The Transaction Concept: Virtues and Limitations", 1981).

**The departure is that rollback is not available**, because the earlier steps were performed rather
than recorded. So the available form of atomicity is not recovery but **irreducibility**: reduce the
handover to one act whose partial execution is not a meaningful state, and put the sequence behind
that act, where it either runs or does not. That is a **forcing function** — design the task so the
wrong action is impossible rather than discouraged (**poka-yoke**: Shigeo Shingo, *Zero Quality
Control: Source Inspection and the Poka-Yoke System*, 1986; named for design generally by Donald
Norman, *The Psychology of Everyday Things*, 1988). It is also why a procedure valid in only one
place names that place *inside* the act rather than in the prose above it: prose does not travel with
a copied line. Length is the variable that decides all of this, which makes brevity a control rather
than a courtesy, and review before handover is the only holder there is — the failure happens in
someone else's terminal, past the last point anything here can see.

## Working around other sessions

Sessions run in parallel, so no session's work waits on another's checkout. A shared checkout often
holds someone else's uncommitted work, sometimes on its own branch. Leave it exactly as found and
say nothing about it: it is not the warp's to commit, stash, revert or report. Route around it — the
warp's own work happens in a separate worktree off the deploy branch, which is a plain
`git worktree add`, no coordination and nothing to wait for.

A session that finishes by reporting itself blocked on where someone else parked a checkout has not
finished.

## The closing report

A warp ends with a report: an **Executive Summary** first, then the itemized list of what was done,
the decisions made, how to test it, and the rollback.

**The Executive Summary is written for an architect who does not know this codebase** — no
continuous-integration, web or product implementation background assumed. What was broken, what it
cost, what changed, what it costs now, and what is still open. Name a tool or a file only when the
sentence fails without it, and spell out any acronym the first time. The itemized sections below it
stay as technical as they need to be; the summary is the part someone can act on without reading them.

**The summary says what it took against what was estimated.** The plan carries a per-phase estimate
and a sentence on the shape of the calendar (`planning.md`); the report answers it — the hours, the
number of sittings, and where it diverged, why. A warp marks its start so that a duration is
recoverable at all, and this is what the mark is for. An estimate nothing ever grades is decoration,
and the next plan's is written by somebody with no record of how the last one went.

**The report is filed, not just printed.** A warp confined to one repository updates that repository's
own planning document with the outcome, and *that* is the record — no second file. A warp spanning
several has no such home and is filed once, under a dated path, report first with the approved plan
below it. Either way the scratch plan goes: it is working material, not a record, and leaving the
outcome only there files nothing.

The report is what happened; a planning document is the intent. A lesson meant to outlive the warp
belongs in the planning document it concerns, not restated in the report.


## A deferred item has a destination something reads

A warp produces three kinds of thing it is not going to finish: a finding outside the scope, an
approved plan whose later phases were never reached, and a lesson meant to outlive the warp. Each is
intent that has to survive the session that formed it, and each is lost by default, because the
record above is written at completion and these are the parts that did not complete.

**So the act of deferring something names where it goes, and the destination is one that something
reads.** A code comment is not one: it is found by whoever opens that file for another reason. An
uncommitted note is not one: it exists on a single machine. A section headed with what was measured
and not acted on is not one: it is read by whoever is already reading that document. A scratch plan
in an ignored directory is not one. Each of those is a place an item can be *written* and none is a
place one is *read from*, so writing there ends this session's obligation without starting anybody
else's.

**What makes a destination a destination is that something goes to it unbidden** — a check that runs
on a schedule, a register a routine opens, a document a question is routed to. The test is whether
the item would reach somebody who was not looking for it.

That the sweep is a step with an owner rather than a hope that word spreads is **horizontal
deployment**, which Toyota calls *yokoten* (Jeffrey Liker, *The Toyota Way: 14 Management Principles
from the World's Greatest Manufacturer*, 2004), and the obligation to look for the same cause
elsewhere is **systemic corrective action** (ISO 9001:2015, *Quality management systems —
Requirements*, §10.2.1(d): determine "if similar nonconformities exist, or could potentially occur").
**The departure is that neither is asked for here.** Both suppose an organization that can assign
the sweep to somebody who was not involved in the fix; a warp has one party, so what is required is
narrower — not that the sweep be performed, only that the item reach a place where something will
raise it.

**Why the loss is silent rather than noisy** is that an item deferred into such a place is a **latent
condition**: a decision taken earlier, often correctly, which stays harmless and invisible until
something depends on it, so nothing in the system's present behaviour reports it (James Reason,
*Managing the Risks of Organizational Accidents*, 1997). The standing objection to that literature is
that any accident can be narrated as a latent condition afterwards, which licenses unbounded
retrospective attribution — so this rule is written about a finding the session *actually made* and
recorded, never about one it could in principle have made.

**The finding is not the fix.** Scope discipline refuses the unrequested repair and says nothing
about discarding the observation; [`clean-code.md`](clean-code.md)'s *introduce the one thing that
was asked for* governs the change, not the record of what the change revealed. A rule reading *a
finding outside the scope goes in the turn that finds it, or nowhere* is right in its first clause,
and the second clause is the cost: **nowhere** is a destination with no reader, phrased as
discipline.

**A horizon is part of the deferral.** An item carried with no date is a decision to carry it, which
is a real state and is recorded as one; an item carried with a date is one something can report as
overdue. What is not available is a deferral with neither — that is the item being dropped while the
record says it was kept.

Which destination, and what reads it, is the tenant's to name and not this document's. What is
required is that one exist, that something reach it without being asked, and that the act of
deferring land there rather than end at the sentence describing it.
## Cleanup

Once the goal is deployed and verified, remove the warp's worktrees and delete its local and remote
branches. A merged branch left behind is noise the next session must re-audit.

**A worktree or branch outliving the merge of its phase is a finding, named with its age.** That is
not "Working around other sessions" reversed: a checkout holding live work is left alone and
unremarked, and what makes this the other case is that the phase has landed. What is left is
residue, and residue nobody names reads as work in progress for as long as it sits.
