# The doctrine

*The documents in this directory are the whole of the protocol. Everything else in the
repository installs them or enforces them — delete `guards/`, `bin/` and `adapters/` and what
remains is still the protocol.*

Each one is written as a **forcing function** rather than as advice.

> A forcing function is not a reminder. A reminder makes you the control, and a control that
> depends on remembering costs nothing until the hour it matters. A forcing function changes the
> shape of the work, so that the failure it prevents either cannot happen or announces itself
> while it is still cheap to fix.

Read them in any order. [`AGENTS.md`](../AGENTS.md) says which one to open before a particular
piece of work; this page says what each one holds you to, and why it is shaped the way it is.

Each document prints the principle it instantiates and the prior work it is named from on a
`Named:` line directly under its opening line. [`INDUCTION.md`](../INDUCTION.md) is why that is a
condition of entry rather than a courtesy, and carries the full lineage and the departures. This
page carries neither: it is the index beside the documents rather than doctrine, and a citation
repeated here would be the copy with no reader of its own.

---

### [Every plan opens with an executive summary](planning.md)

> What is wrong today and what that costs, what will be true when this is done, why this shape and
> not the obvious alternative, and what is deliberately left open. A summary that states only *how*
> fails, however accurate it is.

The rule is about ordering, which is what gives it force. A plan that opens with background reads
as reasonable whatever it proposes, because the reader assembles a goal out of the evidence and
then agrees with themselves. Put the summary first and a plan with no clear objective is visibly a
plan with no clear objective — the defect surfaces in the writing, before anyone has spent a day
executing it. The *how*-only test is the second half of the same idea: a summary of the remediation
reads as thorough and is just as unarguable as background, so the reader is again left assembling
the goal themselves.

### [A test must be able to fail](testing.md)

> One that passes whether or not the property holds is not a test.

The usual form of this defect is not a bad test but a green suite, which is the one signal nobody
re-examines. So the rule arrives with a procedure instead of an exhortation: write it red first,
and when a suite written before its implementation reports some checks already passing, those are
the checks to distrust. A check that has never been red is telling you about its own
construction, not about the code.

### [The same fact in two places will drift](clean-code.md)

> The same fact or logic in two places will drift, and one of them becomes a lie with no signal
> which.

The cost is the missing signal, not the duplication. Two copies that disagree both read as
current, so a reader picks one and is right half the time. It is the rule with the widest reach
here, because it does not distinguish between a helper copy-pasted across call sites and a
paragraph copy-pasted across instruction files — a bloated or duplicated document is the same
defect as a bloated or duplicated function, paid by every session instead of by every call.

### [Large files never enter history, and the ceiling is enforced at commit](git.md)

> Large files live in object storage. Repositories keep information extracted from them, never the
> files themselves.

The sharp half is *where* the ceiling sits. A push-time limit is the obvious design and it is
already too late: by the time a push is refused the blob is in local history, and the branch stays
unpushable until history is rewritten, which costs a force-push to every branch carrying it.
Refusing the commit costs one retry. The guard judges the staged blob for the same reason — the
index is what a commit would record.

### [A document found to disagree with the system is corrected in the change that found it](as-built.md)

> The document that describes a system is part of that system.

Not a report about the work, written afterwards by whoever has time. The second half is the part
people argue with: correct it *on discovery*, because the evidence is never again this good.
Whoever found the discrepancy has the system in front of them and knows which of the two is
right. An hour later that is a question someone has to re-open; a week later it is archaeology,
and the usual outcome is that the document is left alone because nobody can still prove it wrong.

### [A warp runs from approval to deployed, and stops at four things](warp.md)

> "warp" means: take the plan from approval to deployed product with no further check-ins.

Delegation is only useful if its edges are fixed in advance, so the document fixes them:
publishing externally, destroying data, spending money above noise, and losing a credential
irreversibly. The fourth cuts the opposite way from the others — a warp is explicitly authorized
to *read* credentials, and stops only where a later step could not recover the value. The document
states what counts as a publish, and this index does not restate it.

The last section is about what a warp *leaves*: a finding outside the scope, an approved plan
whose later phases were never reached, a lesson meant to outlive the work. Each has to land
somewhere something reads without being asked, because the record is written at completion and
these are the parts that did not complete — so "or nowhere" is a destination with no reader,
phrased as discipline.

### [The four controls are ordered, and the ordering is the finding](tenancy.md)

> The ordering matters more than the list. A great deal of effort is commonly spent on 3 while 1
> is quietly violated, which buys nothing.

The list itself is unremarkable: absence, the commit-time guard, a workspace root per tenant, and
a separate operating-system user or machine. Stating it in order is what makes it useful, because
effort reliably flows to the visible control rather than the load-bearing one. It is also why
enforcement here lives in git: a rule inside an agent stops one command in one tool, while a
pre-commit hook judges the diff and so binds every agent equally, including the ones that do not
exist yet.

The same chapter says where a defect in the protocol gets reported: as an issue in the tenant's own
repository rather than as a pull request here, because the tenant's repository is the only place the
control that protects the tenant is running at the moment the report is written.

### [Generate every surface that can be derived, and author the one that cannot](retrieval.md)

> The cost of an unroutable corpus is not slowness. It is confident wrong answers.

That first sentence is why the rest is a document rather than a convenience. Whoever cannot find a
record says the corpus does not hold it, in the same voice they use for what it does hold, so the
failure arrives as an answer and nothing downstream can tell the two apart. Every other rule here
— the generated index, the declared gap, the refusal carried as data, the reading taken at a ref —
is a way of making that particular failure visible instead of silent.

The authored surface is the part worth arguing about. Everything a route needs can be derived from
the prose it describes except one thing: the mapping from the words a question arrives in onto the
words the records use. Two people name the same object the same way under a fifth of the time, and
the word a question arrives in is by definition absent from the corpus — so nothing reading the
corpus can invent it, and the table is written by hand or not at all. The costs either side of it
are asymmetric, which is the other half: an omission is recovered from by a ranked search, while a
wrong row routes a question somewhere plausible and empty.

---

## What a machine checks, and what it does not

Four of the rules in these documents are enforced at commit time by [`guards/`](../guards/) — the
size ceiling and the credentials rule from *Git*, and the tenancy declaration and the identity
allowlist from *Tenancy*. [`ARCHITECTURE.md`
§4](../ARCHITECTURE.md#4-the-guard-chain-runs-in-order-and-fails-closed) is how that chain works
and why it fails closed. The rest are held by whoever reads them, which is the ordinary
condition of a standard and not a gap to be closed: most of what is written here is not the kind
of thing a script can judge.

These documents are opinionated, and they are one practitioner's. Disagree with one, rewrite it in
your fork, and nothing else in this repository breaks — the mechanism reads whatever files are
here, and never their contents.
