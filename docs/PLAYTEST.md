# Playtest: Milestones 1 and 2

One session measures both milestones: the build opens with the milestone 1 route, and the turn comes right after it. Automated tests prove that the route can be finished, not that it is clear, feels good, or makes anyone curious.

| Milestone | Passes when |
| --- | --- |
| 1 | Three people who had never finished it reach the block at End without help |
| 2 | Three people play past the block, and at least two of them remark on the changed map unprompted and enter a passage they did not need |

Someone who quits before the block says nothing about milestone 2. If it happens twice, shorten the opening before inviting anyone else.

## Run

```bash
godot
```

| Action | Keyboard | Gamepad |
| --- | --- | --- |
| Move | A/D or arrows | D-pad or left stick |
| Jump | Space, W, Up, or Z | A |
| Use the gift | E | B |
| Speak (practice room only) | J | X |

Do not show this table to testers.

Build for Windows, with the Godot 4.8 export template installed. A robot plays the exported file from start to end before it is zipped:

```bash
scripts/build_windows.sh /path/to/folder
```

## Route

### Before

```text
[Start] - [Hub] - wind - [End]
            |
         [Climb] - [Gift]
```

1. Start: two obstacles that require jumping.
2. Hub: strong wind blocks the way east; a hole leads down.
3. Climb: stairs with weak wind; the exit is at the bottom right.
4. Gift: wind pushes the player in and blocks the way out until the gift is used. A hint names the key once the gift is taken.
5. Back up the stairs, through the wind, to End, where a second wind guards the gray block.
6. Touching the block holds the player for a second while the cyan leaves them and fills the block. Then the wind returns, and the button does nothing.
7. The only way on is back down to Gift. Without the gift nobody leaves it, and stepping where the gift was brings about four seconds of black screen.

Silence lasts until the player leaves the room or loses the gift.

### After

```text
[Start] - [Hub, west] <- wind - [Hub, east] - [End] - chamber
               |                     ^
            [Climb] --- tunnel ----> |
               |                     |
               +------- [Gift] -- updraft
```

The map is dark, and the dark slab that each room showed before is gone.

| Room | Slab | Opens | Needed to finish? |
| --- | --- | --- | --- |
| Gift | Ceiling, above the gift | Shaft; jump, and the wind lifts the player to the Hub | Yes |
| Hub | Floor, next to End | Top of the shaft | Yes |
| End | Wall behind the block | Chamber that returns the gift | No |
| Climb | East wall, at the top | Tunnel to the shaft | No |
| Start | Wall behind the starting point | Door of light: the darkness lifts from the room, then the test ends | Yes |

Every room can be reached without the gift.

## Session

Watch over a shared screen. Say only: "It is a sketch without art, about five minutes long. Play until you think it is over, and stop whenever you want." Do not answer questions about the game.

| Watch for | Tester 1 | Tester 2 | Tester 3 |
| --- | --- | --- | --- |
| Had finished milestone 1 before? | | | |
| Reached the block without help? | | | |
| Time to the block | | | |
| Linked the gift to the wind? | | | |
| Where did they get stuck? | | | |
| Lost the gift: kept playing, or thought it was over or broken? | | | |
| First words when the map came back dark | | | |
| Entered the chamber? The tunnel? | | | |
| Color at the end (cyan means they found the gift again) | | | |

Ask at the end: "When did you feel like stopping?"

## Tuning

| Value | Default | Where |
| --- | --- | --- |
| `run_speed` | 110 | `scenes/player/player.tscn` |
| `acceleration` | 900 | `scenes/player/player.tscn` |
| `jump_speed` | 400 | `scenes/player/player.tscn` |
| `gravity` | 1000 | `scenes/player/player.tscn` |
| `push` of Wind in Hub and End | (-220, 0) | `scenes/rooms/hub.tscn`, `scenes/rooms/end.tscn` |
| `push` of Wind in Climb | (-50, 0) | `scenes/rooms/climb.tscn` |
| `push` of Wind in Gift | (220, 0) | `scenes/rooms/gift.tscn` |
| `push` of Updraft in Gift and Hub | (0, -160) | `scenes/rooms/gift.tscn`, `scenes/rooms/hub.tscn` |
| `reach` and `duration` of Word | 40 px from his middle, and 0.15 s | `scenes/word/word.tscn` |
| `breath_time` and `hold_time` of the spirit | 1.5 s and 0.5 s | `scenes/spirit/shouting_spirit.tscn` |
| `convulsion_time`, `exit_time`, and `last_cry_scale` of the release | 0.5 s, 0.35 s, and 1.5 | `scenes/spirit/shouting_spirit.tscn` |
| `free_color` and `calm_breath_time` of whoever goes free | (0.75, 0.75, 0.78) and 1.2 s | `scenes/target/target.tscn` |
| `speed` of the shout | 160 | `scenes/spirit/shout.tscn` |
| `transfer_time` of the loss | 1 s | `scenes/gift/gift_loss.tscn` |
| `lift_time`, `look_time`, and `fade_time` of the door | 2 s, 1.5 s, and 2 s | `scenes/finish/finish.tscn` |
| `burial_time` and `fade_time` | 3 s and 0.5 s | `scenes/game/game.tscn` |
| `color` of Darkness | (0.3, 0.3, 0.38) | `scenes/game/game.tscn` |
| `energy` of the lights | 3 in passages, 1 on the player | `scenes/light/light.tscn`, `scenes/player/player.tscn` |

Limits:

- A blocking wind needs a `push` stronger than `run_speed`.
- Leave a few tiles without wind next to every door. Otherwise the wind throws the player back and forth between two rooms.
- The climb needs jumps higher than 48 px; the default reaches about 76 px.
- Full darkness turns into a blur on a shared screen.
- `hold_time` is the only chance to drive the spirit out. People take about 0.25 s to react, so keep it above 0.4 s.
- A shout needs a `speed` above 150. A slower one stays under someone who runs away for longer than a jump lasts.

If testers complain about missed jumps, try coyote time, jump buffering, and variable jump height, in that order. None of them is implemented.
