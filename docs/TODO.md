# TODO

What is left to do, in what order, and whose turn it is. The order is fixed; there are no dates. What the game is lives in [DESIGN.md](DESIGN.md); what each piece means and how a piece is built live in [ROADMAP.md](ROADMAP.md).

This file changes in the same commit as the piece it describes.

## Now: the door of light

**Milestone 2. Turn: author. Built, waiting for the verdict.**

- **Story:** the New Jerusalem, the map alight (Rev 21).
- **Action:** the player touches the door.
- **Screen:** the darkness lifts from the whole room, there is a moment to look at it, and only then does the gold cover the screen with the message.
- **Question for the author:** did it feel like an ending, or only like a notice that the test is over?

Steps:

- [x] Lift the darkness before the message
- [x] Test the order: light first, message second
- [x] Open `scripts/play_piece.tscn` right before the door
- [ ] Author plays it and gives a verdict

## Next

Each piece starts only when the condition in the last column is met.

| # | Piece | Turn | Starts when |
| --- | --- | --- | --- |
| 1 | Build `playtest-002` | Claude | The door is approved |
| 2 | Publish `playtest-002` | Author says when | The build is checked |
| 3 | Sessions with three testers | Author | The release is public |
| 4 | Milestone 3 | Both | Milestones 1 and 2 pass |

### 1. Build `playtest-002`

- [ ] Bring the robot that plays the Windows build into the repository
- [ ] Name the gamepad button in the gift hint
- [ ] Export for Windows and let the robot play the whole route
- [ ] Update the public guide, which still describes milestone 1

### 2. Publish `playtest-002`

- [ ] Author approves the release
- [ ] Upload it as `yeshua-win.zip`

### 3. Sessions with three testers

- [ ] Run the sessions with the script and the table in [PLAYTEST.md](PLAYTEST.md)
- [ ] Decide whether milestones 1 and 2 pass, by the criteria in that file

### 4. Milestone 3: casting out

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

Mk 9:14-29 is not in the episode table of [DESIGN.md](DESIGN.md). Choosing that spirit means adding it.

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

Milestones 1 and 2 themselves are still open: they pass with testers, not with the author.
