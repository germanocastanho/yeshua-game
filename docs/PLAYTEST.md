# Playtest: Milestone 1

The milestone passes when three people get through without instructions. Automated tests prove that the route can be finished, not that it is clear or feels good.

## Run

```bash
godot
```

| Action | Keyboard | Gamepad |
| --- | --- | --- |
| Move | A/D or arrows | D-pad or left stick |
| Jump | Space, W, Up, or Z | A |
| Use the gift | E | B |

Do not show this table to testers.

## Route

```text
[Start] - [Hub] - wind - [End]
            |
         [Climb] - [Gift]
```

1. Start: two obstacles that require jumping.
2. Hub: strong wind blocks the way east; a hole leads down.
3. Climb: stairs with weak wind; the exit is at the bottom right.
4. Gift: wind pushes the player in and blocks the way out until the gift is used. A hint names the key once the gift is taken.
5. Back up the stairs, through the wind, to End: the gray block turns yellow.

Silence lasts until the player leaves the room.

## Session

Say only: "Play until you think it is over." Do not answer questions about the game.

| Question | Tester 1 | Tester 2 | Tester 3 |
| --- | --- | --- | --- |
| Finished without help? | | | |
| Total time | | | |
| Time from taking the gift to using it | | | |
| Linked the gift to the wind? | | | |
| Where did they get stuck? | | | |
| Knew it was over? | | | |

## Tuning

| Value | Default | Where |
| --- | --- | --- |
| `run_speed` | 110 | `scenes/player/player.tscn` |
| `acceleration` | 900 | `scenes/player/player.tscn` |
| `jump_speed` | 400 | `scenes/player/player.tscn` |
| `gravity` | 1000 | `scenes/player/player.tscn` |
| `push` in Hub | -220 | `scenes/rooms/hub.tscn` |
| `push` in Climb | -50 | `scenes/rooms/climb.tscn` |
| `push` in Gift | 220 | `scenes/rooms/gift.tscn` |

Limits:

- A blocking wind needs a `push` stronger than `run_speed`.
- The climb needs jumps higher than 48 px; the default reaches about 76 px.

If testers complain about missed jumps, try coyote time, jump buffering, and variable jump height, in that order. None of them is implemented.
