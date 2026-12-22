---
name: clean-sheet
description: Step back from in-progress work and judge whether its framing, scope and order are what you would choose starting today, knowing what is known now. Review only - produces a recommendation, never edits. Run only when the user invokes it. For reshaping the code itself once the plan is settled, use zero-tech-debt.
disable-model-invocation: true
---

# Clean Sheet

Work in progress is ordered by how it was discovered: each step answered the problem the last step exposed. Judge it against the order it would have if started today. Recommend; do not edit, re-cut branches or close PRs until the user chooses.

## Before judging

Read the real state, not the summary of it: the commits and what each touches, the PR descriptions, the ticket. Check any claim the verdict rests on (what depends on what, what is reversible) against code, config or the deployed system. A re-cut recommended on a wrong assumption costs more than the problem it fixes.

## The questions

Answer each in a sentence or two. Skip one only if it plainly does not apply.

1. **End state.** What is this, with the history removed? One or two sentences a newcomer would recognise.
2. **Framing.** Is the name the work has carried still the right one? The first framing anchors everything after it. If the end state reads differently from the branch name or ticket title, say what it really is and what that changes.
3. **Dependency order.** Lay the pieces out by what needs what. Compare with the order they were built. Name each piece that sits where it does only because of when it was found.
4. **Independence.** What could ship alone, straight off the main branch, and still be worth having? Those are separate changes, not layers of a stack.
5. **One-way doors.** What is hard to undo once released (data migrations, anything installed on a device, public contracts, deletions)? Each should land last, alone, on top of pieces already proven, with its way back written down.
6. **What survives.** Which existing commits, tests and decisions carry over unchanged? The existing work holds the knowledge; a clean sheet is for shape and order, not for throwing that away. If little survives, distrust the verdict.
7. **What is missing.** Does the end state need something nobody has started, because it only shows from this height (a deploy change, a migration path, a design decision)?

## Verdict

Give one of three, first, in a sentence:

- **Carry on** - the order is sound, or wrong in ways that cost less than changing it.
- **Adjust** - keep the structure; move, split or drop named pieces.
- **Re-cut** - rebuild the sequence from the end state, reusing what survives.

Then, briefly: the proposed order as a numbered list with what each step depends on; what is kept, rewritten and dropped; what the recommendation costs and what staying the course costs. Weigh the user's situation - a solo, unhurried change can afford a re-cut that a shared branch mid-review cannot.

Say plainly when the current path is fine. This review is only useful if "carry on" is a real outcome.
