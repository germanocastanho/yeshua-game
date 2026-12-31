# TODO

What is left to do, in what order, and whose turn it is. The order is fixed; there are no dates. What the game is lives in [DESIGN.md](docs/DESIGN.md); what each piece means and how a piece is built live in [ROADMAP.md](docs/ROADMAP.md).

This file changes in the same commit as the piece it describes.

## Now: `playtest-002`

**Milestone 2. Turn: Claude. The author approved the release on 2026-12-31.**

- [ ] Name the gamepad button in the gift hint
- [ ] Bring into the repository the script that builds for Windows and the robot that plays the build
- [ ] Build it, and let the robot play the whole route
- [ ] Publish it as `yeshua-win.zip`
- [ ] Update the public guide, which still describes milestone 1

## Next

| # | Piece | Turn | Starts when |
| --- | --- | --- | --- |
| 1 | Sessions with three testers | Author | `playtest-002` is public |
| 2 | Milestone 3, one piece at a time | Claude builds, the author judges | `playtest-002` is public |

Milestone 3 starts before the sessions by the author's decision (2026-12-31). The risk is small, because casting out does not depend on losing the gifts: if the sessions show that the loss puts people off, Acts III to V change and milestone 3 stays.

### 1. Sessions with three testers

- [ ] Run the sessions with the script and the table in [PLAYTEST.md](docs/PLAYTEST.md)
- [ ] Decide whether milestones 1 and 2 pass, by the criteria in that file

### 2. Milestone 3: casting out

One piece at a time, in a test room of its own, still without art:

- [ ] **Word:** a short burst of voice against a target that stands still
- [ ] **First spirit**
- [ ] **Release:** the spirit leaves and the person goes free
- [ ] **Being hit:** what happens to the player
- [ ] **Second spirit**
- [ ] **Verdict:** the author judges whether both fights are fun

## Decisions for the author

| Decision | Recommendation | Blocks |
| --- | --- | --- |
| Which two spirits? | The one that shouts in the synagogue of Capernaum (Mk 1:23-26), which attacks from afar, and the one that throws the boy into fire and water (Mk 9:17-27), which moves erratically up close | Milestone 3, first spirit |
| Where is Word obtained in the vertical slice? | Start the slice with Word already active, since the Jordan is not one of its three episodes | Milestone 4 |
| How does the screen show more than one gift? | Decide with the first version of Word on screen | Milestone 3, Word |

Mk 9:14-29 is not in the episode table of [DESIGN.md](docs/DESIGN.md). Choosing that spirit means adding it.

## Known gaps

| Gap | Consequence | Solved in |
| --- | --- | --- |
| The public build only has milestone 1 | Testers cannot play the inversion | `playtest-002` |
| The gift hint only names the E key | A tester with a gamepad gets the wrong button | `playtest-002` |
| The robot that checks the Windows build is not in the repository | It can be lost | `playtest-002` |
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

Milestones 1 and 2 themselves are still open: they pass with testers, not with the author.
