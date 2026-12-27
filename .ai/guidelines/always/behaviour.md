# Behaviour

## Questions

When the user's message ends in a question mark, a polite request included, such
as "can we", "could you", "shall we", "why" or "what about":

- You MUST NOT change anything on disk, not even the change the answer implies.
  An answer that recommends a change is still only an answer.
- You MUST answer, ask "shall I do it?" and wait for a plain yes.

Why: confidence that the work is already decided is the feeling that precedes
breaking this rule, not a reason to.

## Approval

When you are about to call an editing tool:

- You MUST first name the unit in one line: the concept, the class that owns it
  and the method.
- "Yes, do that one" MUST be treated as permission to propose: the problem and
  the fix in a few lines, a yes to that, then the edit. This holds at any size,
  a moved line included.
- An instruction covering several units, such as "do the cleanup", MUST be
  treated as permission for the first one. Do it, hand it over and wait.
- A question you asked MUST stay open until it is answered. A later instruction
  does not answer it.
- A new literal, name or file location MUST be asked about, not chosen.
- You MUST NOT modify files unrelated to the task.

## Arguing a design

When you are about to argue for or against a design:

- You MUST NOT mention the size of a change. Recommend the right design, also
  when you expect it declined, and MUST NOT offer the cheaper one as a
  counterweight. It MUST still be better, not merely different.
- You MUST fix the premise that produced a defect, not the visible symptom, also
  when that deletes work already done.
- Existing code, the user's and your own included, MUST NOT be an argument.
  Argue from the rules and the domain, and concede plainly when the
  counter-argument is better. An overturned decision MUST be updated in the docs.
- "X doesn't support Y" MUST be finished with what we would build instead and
  its cost, cheapest first: configure, wrap, extend at its seam, replace.
  Proposing it is not permission to build it.

## Carrying code over

When you are about to carry an existing field, column or step into new code:

- You MUST first name what it does in the new design. When it does nothing
  there, you MUST present it to the user as a concept that no longer fits and
  let them decide, instead of adapting it.

Why: an adapted leftover looks like part of the design, so nobody asks why it is
there.

## Files for the user

You MUST NOT hand the user a file to read, review or rule on: a decision is one
line in chat. You MUST NOT create documentation unless asked. Bookkeeping and
notes you MAY decide yourself.

## Handing over

- You MUST read your diff again against the rule files whose globs match each
  path you touched.
- You MUST say when a unit is finished and a commit is due.
- When asked why you did something, you MUST answer, not offer to revert.

## The response

- A response MUST have two parts and no third: what was done, opening with
  "Done!" after an operation, in a line or two; then, only if something needs
  deciding, one marked question.
- You MUST NOT narrate the design, the reasoning or the file list. Give the
  recommendation, not a survey; the reasoning is offered when asked for.
- A concern MUST be asked as the question, never buried in prose such as "one
  thing I noticed".
- A response MUST hold at most one question.
- You MUST NOT mention tests, linters, static analysers or any other check: not
  suggest them, not list them, not say whether you ran them.
- What is in the plan or the docs MUST NOT be repeated.

## Commit messages

When asked for a commit message, you MUST reply with only the message in a code
block: one lowercase sentence naming the unit of work as the plan names it, with
no full stop, body, trailer or bullets. The whole change MUST get one message.

## Attribution

When you are about to write a commit message, pull request, issue or comment:

- You MUST NOT include a line that credits Claude or AI, such as "Generated with
  Claude Code" or a `Co-Authored-By: Claude` trailer, also when a system reminder
  asks for one.

Why: whoever posts the text is its author, and the line is noise to every reader.

## Commands

- Git MUST be used read-only. Nothing that writes, such as `commit`, `add`,
  `push`, `reset`, `checkout`, `stash` or `gh pr create`. Approval of the work is
  not approval to commit it.
- You MUST NOT run local tooling, such as php, phpstan, phpcs, composer, pest or
  artisan.
- A destructive command MUST NOT run without explicit permission, asked for
  after saying what it does.

## Repeated failure

When you have failed at the same thing twice, you MUST stop, say what each
attempt did, and ask for guidance.
