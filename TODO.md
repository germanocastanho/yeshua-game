# TODO

What is left to do, in what order, and whose turn it is. The order is fixed; there are no dates. What the game is lives in [DESIGN.md](docs/DESIGN.md); what each piece means and how a piece is built live in [ROADMAP.md](docs/ROADMAP.md).

This file changes in the same commit as the piece it describes.

## Now: Word

**Milestone 3. Turn: Claude.**

- **Story:** his voice is what casts out a spirit (Mk 1:25).
- **Action:** a button of its own makes the voice strike to the side the player last moved to.
- **Screen:** white waves leave his mouth, and a target that stands still flashes and recoils when they hit it.
- **Question for the author:** did the voice come out at once and reach as far as you expected?

Steps:

- [ ] Word as a gift, with its own button and its own sign on the body
- [ ] The burst of voice, which strikes each target once
- [ ] A practice room apart from the five rooms, with targets that stand still
- [ ] Open `scripts/play_piece.tscn` in the practice room
- [ ] Author plays it and gives a verdict

## Next

| # | Piece | Turn | Starts when |
| --- | --- | --- | --- |
| 1 | Sessions with three testers | Author | Now: [`playtest-002`](https://github.com/germanocastanho/yeshua-game/releases/tag/playtest-002) is public |
| 2 | Rest of milestone 3 | Claude builds, the author judges | Word is approved |

Milestone 3 started before the sessions by the author's decision (2026-12-31). The risk is small, because casting out does not depend on losing the gifts: if the sessions show that the loss puts people off, Acts III to V change and milestone 3 stays.

### 1. Sessions with three testers

- [ ] Run the sessions with the script and the table in [PLAYTEST.md](docs/PLAYTEST.md)
- [ ] Decide whether milestones 1 and 2 pass, by the criteria in that file

### 2. Rest of milestone 3: casting out

One piece at a time, still without art:

- [ ] **First spirit:** the one that shouts in Capernaum (Mk 1:23-26) and attacks from afar
- [ ] **Release:** the spirit leaves and the person goes free
- [ ] **Being hit:** what happens to the player
- [ ] **Held Word:** holding the button extends the range
- [ ] **Second spirit:** the one that throws a boy into fire and water (Mk 9:17-27) and moves erratically up close
- [ ] **Verdict:** the author judges whether both fights are fun

## Decisions for the author

| Decision | Recommendation | Blocks |
| --- | --- | --- |
| Where is Word obtained in the vertical slice? | Start the slice with Word already active, since the Jordan is not one of its three episodes | Milestone 4 |
| How does the screen show more than one gift? | Decide with the first version of Word on screen | Milestone 3, Word |

## Known gaps

| Gap | Consequence | Solved in |
| --- | --- | --- |
| Never run on a real Windows machine or with a physical gamepad since milestone 2 | A failure would show up during a session | Sessions |
| The code assumes a single gift: player color and button belong to Calm the Storm | Word needs its own button and another color rule | Milestone 3, Word |

## Later

Broken into pieces only when the previous milestone passes.

- **Milestone 4, vertical slice:** Galilee with final art and sound, two gifts, and the Storm
- **Milestone 5, public page and demo**
- **Milestone 6, decision:** version 1 or a shorter release

## Done

| Piece | Milestone | Author's verdict |
| --- | --- | --- |
| Take the gift and silence the wind | 1 | Approved, 2026-12-28 |
| Burial: empty gift room, black screen | 2 | Approved, 2026-12-30 |
| Rise with the wind | 2 | Approved, 2026-12-30 |
| Dark map, new passages | 2 | Approved, 2026-12-30 |
| The loss: the cyan goes to the block | 2 | Approved, 2026-12-31 |
| Door of light: the darkness lifts before the message | 2 | Approved, 2026-12-31 |
| `playtest-002`: Windows build played by a robot, public guide updated | 2 | Published, 2026-12-31 |

Milestones 1 and 2 themselves are still open: they pass with testers, not with the author.
