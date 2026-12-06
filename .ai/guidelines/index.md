# Guidelines index

Every file named below is a Claude Code rule: it is loaded as soon as a file
matching its globs is read or edited.

| Globs | File |
|---|---|
| `**/*.php`, `**/*.js`, `**/*.ts`, `**/*.css` | `code.md` |
| `**/*.php` | `architecture.md`, `php.md`, `laravel.md` |
| `**/Aggregates/**`, `**/Projectors/**`, `**/Events/**` | `event-sourcing.md` |
| `**/Filament/**` | `filament.md` |
| `**/Livewire/**`, `**/js/**` | `livewire.md` |
| `**/views/**` | `html-templating.md`, `livewire.md` |
| `tests/**` | `testing.md` |

## The working agreement

- MUST, MUST NOT, SHOULD, SHOULD NOT and MAY are used as defined in RFC 2119. A
  SHOULD MAY only be deviated from with a reason, which is stated to the user.
- When a line here contradicts a Laravel Boost guideline or any other framework
  or package guideline, the line here MUST be followed. For example, Boost's
  TitleCase enum cases lose to `php.md`'s capitals with underscores.
- When a line in a person's own instructions, such as their `~/.claude/CLAUDE.md`
  or their local project settings, contradicts a guideline in any layer, the
  person's own line MUST be followed. Why: the guidelines set the default, and
  each person may deviate from it for themselves.

## A rule must be able to fail

When you are about to add a rule here: first answer how it fails without a human
noticing.

- When it can fail on its own, such as through a sniff, a PHPStan rule, an arch
  test or a runtime guard, that check MUST be built instead, with at most a
  pointer to it here. Why: a rule that fails mechanically does not need to be
  read to be obeyed.
- When it cannot, it is judgement and belongs here. It MUST be kept short enough
  to be read again, because it will be broken sometimes.
- A rule enforced elsewhere MUST shrink to one line naming where the failure
  comes from.

Why: every addition lowers the odds that any single rule is read.

## Writing a rule

When you are about to write a rule:

- Its section MUST open with the moment it applies in: the sentence you are about
  to write, the tool you are about to call, the word in the user's message. It
  MUST NOT state a desired end state. Why: the reader is an agent mid-task, and
  nothing in the moment announces itself as over-engineering or as a large
  refactor.
- The rule MUST be one sentence that says MUST, MUST NOT, SHOULD, SHOULD NOT or
  MAY.
- Its reason SHOULD be one "Why:" line, after the rule or at the end of its
  section.
- An example MAY be given, marked as one ("such as", "for example"). The rule
  MUST hold without it.
- A line that cannot fail observably MUST be deleted rather than kept as
  encouragement. Why: it dilutes the ones that can.
- It MUST NOT justify what you just did. Why: a rule added minutes after the
  choice it defends is self-defence.
- Settled reasoning MUST go next to the thing it constrains, with the rejected
  alternative, never into a decision log indexed by date.
- It MUST be proposed and approved like code, never written alongside an
  approved change because it seemed to follow.
