# Yeshua: O Filho do Homem

Game design document · Germano Castanho · Dec 28, 2026

## Vision

A 2D metroidvania about the whole life of Jesus, told as myth: he is born hunted, gathers power, gives it all up in the Passion, and returns in glory in Revelation.

Yeshua is the Hebrew name of Jesus. *O Filho do Homem* (The Son of Man) is the title he uses for himself in the gospels: announced by Daniel (Dan 7:13), claimed before the Sanhedrin (Mk 14:62), and glorified in Revelation (Rev 1:13).

Set by the author:

- Jesus as a mythic figure, not a doctrinal one
- 2D side view, platforming, backtracking, pixel art
- Complete lore about Jesus: a synthesis of the gospels, with Revelation as the final chapter
- Prophets and Revelation enter only when they reflect the image of the Messiah, including the end-times prophecies
- A single developer, working with Claude Code
- Title and in-game dialogue in Brazilian Portuguese; all development in English

What has been chosen and what is still open is listed in [Decisions](#decisions).

## Canon

The game shows what happens, never what should be believed, and everything that happens revolves around Jesus.

### Messiah filter

A passage from the prophets or Revelation enters only if it shows who the Messiah is, what he suffers, or how he returns.

| Source | Role | In | Out |
| --- | --- | --- | --- |
| Gospels | The story, from birth to ascension | The four canonical gospels, with their divergences | Apocryphal gospels |
| Prophets | The announcement | The suffering servant (Isa 53), the Son of Man (Dan 7:13-14) | Stories about other characters: Jonah and the fish, Daniel in the lions' den |
| Revelation | The return | The Lamb (Rev 5), the Rider (Rev 19), the New Jerusalem (Rev 21) | Creatures and catastrophes with no direct link to him |

When Jesus quotes another story, it appears only as his line, never as a setting or a boss.

### Myth, not doctrine

| Theological question (out) | Mythic equivalent (in) |
| --- | --- |
| Is he God or man? | Nobody knows; each character answers differently (Mk 8:27-29) |
| Why did he have to die? | The realm of the dead only opens from the inside (Rev 1:18) |
| What is evil? | A personal adversary who follows him from the desert to the end |
| Who is saved? | Whoever the player freed reappears alive in the final chapter |

### A single adversary

The Adversary tempts Jesus in the desert and withdraws until an opportune time (Lk 4:13). He returns by entering Judas (Lk 22:3) and is the Dragon defeated in Revelation (Rev 12:9; 20:2, 10).

### Biblical text

Modern Bible translations are usually copyrighted. In-game text will be an original paraphrase or come from an edition confirmed to be in the public domain.

## Seven images of the Messiah

Each image runs through all three sources and forms one of the seven seals, which only the Lamb can open (Rev 5:5-9). The player finds the announcement, lives the episode, and receives the final form in Act V.

| Image | Announcement | Life | Return | In the game |
| --- | --- | --- | --- | --- |
| Light | Isa 9:2 | Jn 8:12 | Rev 21:23 | Lights up dark rooms; in Act V it is the only light left |
| Shepherd | Ezek 34:23 | Jn 10:11 | Rev 7:17 | Leads the freed to Capernaum; in the end, they follow him |
| Word | Isa 11:4 | Jn 1:14 | Rev 19:13-15 | The voice that casts out becomes the sword from his mouth |
| King | Zech 9:9 | Mt 21:5 | Rev 19:11-16 | Enters Jerusalem on a donkey; returns on a white horse |
| Lamb | Isa 53:7 | Jn 1:29 | Rev 5:6 | Goes through the Passion without fighting back; that is why he opens the seals |
| Pierced One | Zech 12:10 | Jn 19:37 | Rev 1:7 | The marks stay on the character and heal those he touches |
| Son of Man | Dan 7:13-14 | Mk 14:62 | Rev 1:13-16 | The title he uses for himself; in the end, his glorified form |

### End-times prophecies

On the Mount of Olives, Jesus describes the end with images from the prophets (Mk 13). That speech is the visual blueprint for Act V: each sign changes the map the player already knows.

| Sign | Prophet | Jesus | Revelation | On the Act V map |
| --- | --- | --- | --- | --- |
| Darkened sun, falling stars | Isa 13:10; Joel 2:31 | Mk 13:24-25 | Rev 6:12-13 | The sky goes out; impacts open new paths |
| Coming on the clouds | Dan 7:13 | Mk 13:26 | Rev 1:7 | Free movement across the top of the map |
| Gathering of the scattered | Isa 11:12 | Mk 13:27 | Rev 7:9 | The freed arrive from the four corners |
| Awakening of the dead | Dan 12:2 | Jn 5:28-29 | Rev 20:12-13 | Every tomb on the map opens |
| Death defeated | Isa 25:8 | Jn 11:25 | Rev 21:4 | The death screen no longer exists |
| New heaven and new earth | Isa 65:17 | Mt 19:28 | Rev 21:1 | Final scene with the map restored |

## Structure

A metroidvania is a power fantasy; this hero wins by giving power away. The game opens with a hunted child who has no power at all, and the Passion takes the hero back to that point.

Active gifts in each stretch:

| Stretch | Active gifts | What happens |
| --- | --- | --- |
| Prologue: Bethlehem and Egypt | 0 | He is born defenseless |
| Act I: Galilee | 1 to 5 | Each miracle adds a gift |
| Act II: Jerusalem | 6, then 5 | Gains the sixth in Bethany; hands over the first at the Last Supper |
| Act III: Passion | 5 to 0 | Each moment silences a gift |
| Act IV: Resurrection | 2, then 7 | Two return in Hades; the rest, plus the seventh, after the resurrection |
| Act V: Revelation | 7 | Same map, under the signs of the end |

Act III crosses Jerusalem without powers, and Act V crosses the whole map transformed by the signs of the end. Both reuse finished environments, which cuts much of the art.

## Life of Jesus, from birth to the New Jerusalem

Thirty-seven episodes cover the whole story. Treatment controls cost: Playable needs a level or a mechanic, Cutscene needs a short animation, Narrated is told by a scribe with no new art.

### Prologue: origin

| Episode | Source | Treatment | In the game |
| --- | --- | --- | --- |
| Annunciation and visit to Elizabeth | Lk 1:26-56 | Narrated | Opening narrated by Luke |
| Birth in Bethlehem | Mt 1:18-25; Lk 2:1-20 | Cutscene | Fulfills Mic 5:2 |
| Magi, Herod, and flight to Egypt | Mt 2:1-15 | Cutscene | Joseph takes the family through the night, under Herod's threat |
| The boy in the Temple | Lk 2:41-52 | Cutscene | First sight of the place that returns in Act II |

### Act I: Galilee

| Episode | Source | Treatment | In the game |
| --- | --- | --- | --- |
| Baptism in the Jordan | Mk 1:9-11 | Playable | First gift: Word |
| Temptation in the desert | Mt 4:1-11 | Playable | Encounter with the Adversary |
| Wedding at Cana | Jn 2:1-11 | Playable | Six stone jars puzzle |
| Rejection at Nazareth | Lk 4:16-30 | Cutscene | He reads Isa 61:1-2; the town stays shut until the resurrection |
| Calling of the Twelve | Mk 1:16-20; 3:13-19 | Playable | Disciples scattered across the map; each one opens a service in Capernaum |
| Sermon on the Mount and parables | Mt 5-7; 13; Lk 15 | Playable | Parables become optional puzzle rooms |
| Healings and deliverances | Mk 1:21-45; 2:1-12; 5:21-43; 9:14-29 | Playable | Short quests; the healed start living on the map |
| Calming of the storm | Mk 4:35-41 | Playable | Encounter on the boat; gift: Calm the Storm |
| Legion | Mk 5:1-20 | Playable | Encounter in the Decapolis |
| Death of John the Baptist | Mk 6:14-29 | Narrated | A warning of what awaits the hero |
| Loaves and walk on the lake | Mk 6:30-52 | Playable | Gifts: Break the Bread, Walk on Water |
| Blind man of Bethsaida | Mk 8:22-26 | Playable | Gift: Open the Eyes |
| Peter's confession and Transfiguration | Mk 8:27-9:8 | Playable | For a moment, the player controls the Act V form |

### Act II: Jerusalem

| Episode | Source | Treatment | In the game |
| --- | --- | --- | --- |
| Samaritan woman at the well | Jn 4:1-42 | Cutscene | A stop on the road to Jerusalem |
| Lazarus in Bethany | Jn 11:1-44 | Playable | Gift: Come Forth |
| Entry into Jerusalem | Mt 21:1-11 | Playable | A ride on a donkey |
| Cleansing of the Temple | Mk 11:15-17; Jn 2:13-17 | Playable | Encounter in the Temple |
| Sermon on the end | Mk 13 | Playable | Brief vision of the Act V map |
| Last Supper | Mk 14:12-26; Jn 13:1-17 | Cutscene | He hands over the first gift |

### Act III: Passion

| Episode | Source | Treatment | In the game |
| --- | --- | --- | --- |
| Gethsemane | Mk 14:32-42 | Playable | Encounter without an enemy |
| Arrest, Peter's denial, and trials | Mk 14:43-15:20 | Playable | The gifts fall silent one by one |
| Crucifixion | Mk 15:21-41; Jn 19:17-37 | Playable | Last gifts; death is mandatory |
| Burial | Mk 15:42-47 | Cutscene | Silent screen |

### Act IV: Resurrection

| Episode | Source | Treatment | In the game |
| --- | --- | --- | --- |
| Descent to the dead | Mt 27:52-53; Rev 1:18 | Playable | Two gifts return; encounter with Death |
| Empty tomb | Jn 20:1-18 | Cutscene | Mary Magdalene is the first witness |
| Road to Emmaus | Lk 24:13-35 | Cutscene | Two travelers do not recognize who walks with them |
| Closed doors and Thomas | Jn 20:19-29 | Playable | Gift: Closed Doors |
| Lakeshore and ascension | Jn 21:1-19; Lk 24:50-53 | Cutscene | Peter is restored; Jesus ascends |

### Act V: Revelation

| Episode | Source | Treatment | In the game |
| --- | --- | --- | --- |
| The glorified Son of Man | Rev 1:9-20 | Playable | New appearance and final form of the gifts |
| The Lamb opens the seals | Rev 5:1-6:17 | Playable | Each seal changes part of the map |
| The Rider, Faithful and True | Rev 19:11-21 | Playable | Encounter with the Beast |
| Fall of the Dragon and of Death | Rev 20:1-15 | Playable | Final encounter |
| New Jerusalem | Rev 21:1-22:5 | Cutscene | The map alight, with everyone who was freed |

## Map and gifts

Each gift is a miracle from the gospels: it opens the way in exploration and has a secondary use in encounters.

```mermaid
flowchart LR
    bethlehem["Bethlehem and Egypt<br/>prologue, night flight"]
    desert["Jordan and Desert<br/>baptism, temptation"]
    galilee["Galilee<br/>Capernaum, lake, mountain"]
    decapolis["Decapolis<br/>tombs, Legion"]
    jerusalem["Jerusalem<br/>Bethany, Temple, cross"]
    hades["Hades<br/>the realm of the dead"]

    bethlehem -->|thirty years later| desert
    desert -->|open| galilee
    galilee -->|Calm the Storm| decapolis
    galilee -->|after the Transfiguration| jerusalem
    jerusalem -->|dying, in Act III| hades
```

| Gift | On screen (pt-BR) | Source | Obtained in | What it opens | In encounters |
| --- | --- | --- | --- | --- | --- |
| Word | Palavra | Mk 1:25 | Jordan | Remote mechanisms | Casts out spirits |
| Calm the Storm | Calar a tempestade | Mk 4:39 | Sea of Galilee | Wind and current corridors; crossing to the Decapolis | Freezes projectiles for an instant |
| Break the Bread | Repartir o pão | Mk 6:41 | Galilee | Duplicates blocks, weights, and steps | Duplicates thrown objects |
| Walk on Water | Andar sobre as águas | Mt 14:25 | Galilee | Far shores, rivers, and wells | Firm footing on water |
| Open the Eyes | Abrir os olhos | Mk 8:22-25 | Bethsaida | Hidden passages and prophet fragments | Reveals the spirit inside a person |
| Come Forth | Vem para fora | Jn 11:43 | Bethany | Tombs in every region | Temporary ally |
| Closed Doors | Portas fechadas | Jn 20:19 | After the resurrection | Doors and thin walls across the map; Nazareth | Dodge that passes through attacks |

### How the gifts fall silent

No gift is stolen. Each one falls silent at a moment of the Passion told by the gospels, in this order:

| Gift | Moment | Source | What the player feels |
| --- | --- | --- | --- |
| Break the Bread | He breaks the bread for the last time | Mk 14:22 | The gift stays with the disciples |
| Open the Eyes | The guards cover his face | Lk 22:64 | The screen goes dark; only sound remains |
| Word | He does not answer Pilate | Mk 15:5; Isa 53:7 | The attack button does nothing |
| Walk on Water | He carries the cross | Jn 19:17 | The jump fails; every step is heavy |
| Come Forth | They mock him: he saved others and cannot save himself | Mk 15:31 | The gift that raised Lazarus does not work on him |
| Calm the Storm | Darkness covers the land | Mk 15:33 | The sky stops obeying |

## Combat and encounters

Nobody is killed. The enemy is a spirit occupying a person or an animal; when the player wins, the spirit is cast out and the host goes free. The freed move to Capernaum and reappear in Act V.

- **Word (Mk 1:25):** main attack, short and fast; holding the button extends its range
- **Whip of cords (Jn 2:15):** a tool that breaks chains, overturns tables, and works as a grappling hook; it never hits people

| Encounter | Region | Source | Core idea |
| --- | --- | --- | --- |
| Adversary | Desert | Mt 4:1-11 | Does not attack, offers; ends when all three offers are answered |
| Storm | Sea of Galilee | Mk 4:35-41 | Keep the boat whole until the order of silence, with the same verb Mark uses against the spirit in 1:25 |
| Legion | Decapolis | Mk 5:1-13 | One body that splits into a swarm; ends with the pigs in the lake |
| Temple trade | Jerusalem | Mk 11:15-17; Jn 2:13-17 | Overturn tables and free the animals; nobody gets hurt |
| Gethsemane | Mount of Olives | Mk 14:32-42 | No enemy: the exit stays open, and winning means staying |
| Death | Hades | Isa 25:8; Rev 1:18 | A chase with two gifts; the prize is the keys |
| Beast and Dragon | Act V | Rev 19:11-21; 20:1-10 | The Rider against the desert Adversary in his true form |

## Narrative systems

Four systems tell the story through mechanics, without relying on long cutscenes.

- **Four scribes.** Matthew, Mark, Luke, and John are the save points: saving means having one of them write down what just happened. Each tells it his own way, and the divergence between the gospels becomes a feature. Example: John places the cleansing of the Temple early in the ministry; the other three, at the end.
- **The Adversary returns.** In the desert he offers real advantages: bread (unlimited healing), the fall (no fall damage), and the kingdoms (full map). Each accepted offer strengthens the Dragon in Act V. The last offer comes at the cross, in other voices: come down (Mk 15:30). The button works, and it ends the game too soon.
- **Seven seals.** The prophet fragments sit in places only later gifts can reach. Together, they open the final encounter. This is the backtracking engine.
- **"Who do you say that I am?"** The question from Mk 8:29 comes back three times. The answers change the title the world calls him by.

## References and risks

The historical retelling and the gothic penance are already taken; a search on Dec 28, 2026 found no metroidvania with Jesus as a mythic hero. In 2D there is already [The You Testament: The 2D Coming](https://store.steampowered.com/app/2266320) (2023), a side-scroller where the player repeats or rewrites the episodes.

| Game | What it already covers | What it teaches |
| --- | --- | --- |
| [I Am Jesus Christ](https://store.steampowered.com/app/1198970/I_Am_Jesus_Christ) (Apr 2, 2026) | From baptism to resurrection in first person, with over 30 miracles | There is an audience: 88% of 1,763 Steam reviews positive in Dec 2026 |
| [Son of Man](https://store.steampowered.com/app/4313690) (no date) | The last three years of Jesus in 2.5D, with puzzles | Closest competitor; its name matches this game's subtitle in English |
| [Blasphemous](https://www.hollywoodreporter.com/heat-vision/blasphemous-designer-purist-approach-games-pixel-art-style-1238370) (2019) | Pixel art, blood, and Spanish Catholic iconography | Keep the distance: light and deliverance instead of gore |
| [Animal Well](https://gamesradar.com/games/platformer/after-his-excellent-debut-metroidvania-took-7-years-animal-wells-solo-dev-says-his-next-game-shouldnt-take-nearly-as-long) (2024) | Puzzle metroidvania by a single author | Took 7 years |
| [Axiom Verge](https://blog.playstation.com/?p=152274) (2015) | Classic metroidvania by a single author | Took about 5 years, with 6 to 12 months on art alone |

### Risks

- **Scope.** The complete life makes the game bigger, and scope is what kills most solo projects. Response: an expensive episode drops from Playable to Cutscene or Narrated, but never leaves the story.
- **Anti-Judaism.** Passion accounts were used for centuries to blame the Jews. Rule: the antagonists are the Adversary, Death, and imperial power, never a people. In the Temple, the target is the trade, not the worship. Pharisees and the crowd have names and divided positions; Jesus and the disciples are first-century Jews.
- **Religious offense.** Solemn tone, no parody, and the mythic reading stated on the store page. Test with both practicing and non-practicing people.
- **Violence of the Passion.** No gore. The loss is felt in the controls, not in the blood.

## Scope and technology

The vertical slice proves the game with one region, two gifts, and one encounter. Nothing from version 1 starts before it.

| Item | Vertical slice | Version 1 | Out of version 1 |
| --- | --- | --- | --- |
| Episodes | 3: Cana, healings, storm | 37, of which 24 playable | None leaves; only the treatment changes |
| Regions | Galilee | 5 plus the prologue | Optional regions |
| Gifts | Word, Calm the Storm | 7 | Upgrade tree |
| Encounters | Storm | 7 | Secret encounters |
| Common spirits | 3 | 10 | Difficulty variations |
| Endings | None | 2: stay on the cross or come down | Combination endings |
| Audio | 2 tracks | 1 track per region | Voice acting |

### Technology

- **Engine: Godot 4.8**, [stable since Dec 10, 2026](https://godotengine.org/news/release). GDScript's syntax is close to Python's, and the 2D editor is ready to use. With Pygame, a map editor, a camera, and animation would have to be built before the game.
- **Map: [MetSys](https://github.com/KoBeWi/Metroidvania-System)**, MIT license, for Godot 4.6 or newer. Provides a grid map, room discovery, and object persistence. Validated with 4.8 in milestone 1; pinned to 1.6.1 (commit `6f84b06`, branch `4.8`) because `master` is being rewritten. Map cells are 320 × 176, since 180 is not a multiple of the 16 px tile.
- **Art:** 320 × 180 screen with integer scaling (6x for 1080p), 16 × 16 tiles, 16 × 32 character, limited palette per region.
- **Two states per room from day one:** `before` and `after`. Act V switches the room state; it does not create a copy. Postponing this decision means redoing the map.
- **Gifts as data:** a single list of active gifts, queried by every scene. The Passion only removes items from it.
- **Pixel font with accents:** check ã, ç, é, and õ before adopting one.
- **Text outside the code:** every line of dialogue lives in a Godot translation file from the first one, with English keys and Brazilian Portuguese text. English dialogue comes later as another column.

## Milestones

Each milestone unlocks the next only when its criterion is met. The riskiest hypothesis, losing the gifts and still wanting to play, is tested before any art.

- [ ] **1. Gray box.** A rectangle, five rooms, jumping, wind, and a gift that silences the wind. Passes when three people get through without instructions. Measured in the milestone 2 sessions, which open with the same route.
- [ ] **2. Gray-box inversion.** The same five rooms without the gift and then in their end-times state: dark and with new passages. Passes when testers notice the change and want to see what it opened.
- [ ] **3. Casting out.** Word and two spirits, still without art. Passes when the fight is fun with rectangles.
- [ ] **4. Vertical slice.** Galilee with final art and sound, two gifts, and the Storm. Passes when 6 out of 10 strangers reach the end.
- [ ] **5. Public page and demo.** Passes when feedback shows interest beyond the circle of friends.
- [ ] **6. Decision.** Produce version 1 or release a shorter version, with more episodes as Cutscene and Narrated.

Milestone 1 limit: two weekends. If it overruns, content is cut; the deadline does not move.

## Decisions

### Made

The first row defines all the others: without the loss of the gifts, Acts III to V need to be rethought.

| Decision | Choice | Discarded |
| --- | --- | --- |
| Central turn | Lose every gift in the Passion | Classic progression, only gaining power |
| Descent to the dead | Playable level; the gospels do not narrate it, only hint at it (Mt 12:40; 27:52-53) | Silence between the cross and the empty tomb, without Hades |
| Childhood | Cutscene and narration; control starts at the Jordan | Playable Joseph during the flight |
| Combat | Cast out, never kill | Lethal combat against soldiers and beasts |
| Hero's name on screen | Yeshua | Never said; each character uses a title |
| Does he know who he is? | No; he finds out along with the player | He knows from the Jordan on |
| Ordinary death in play | Back to the last scribe; only the death on the cross is real to the story | A penalty for dying |
| Title | Yeshua | O Traspassado |
| Subtitle | O Filho do Homem (Dan 7:13; Mk 14:62; Rev 1:13) | O Escolhido, O Rei dos Reis, O Ungido |
| Development language | English for code, file names, commits, and documentation | Portuguese |
| Game language | Brazilian Portuguese dialogue; English translation later | English from the start |
| First two spirits | The one that shouts in Capernaum (Mk 1:23-26), from afar; the one that throws a boy into fire and water (Mk 9:17-27), up close | Legion, kept for the Decapolis |
| Pace | No commitment: an order of pieces, without dates | Hours per week |

### Open

Listed in [TODO.md](../TODO.md#decisions-for-the-author), next to what each one blocks.
