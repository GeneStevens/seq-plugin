# The play guide, followed from the start (2026-12-23)

An agent that knew only `guide/PLAY.md` played it through `seq-mcp` over stdio
against a local `seqd`, built from seq `main` at 52e837c2 and serving seq-world
`main` at 4cb2b2d6 (Thornwick packs), with `-dev-account me -dev-agent claude`.
Two sessions: **A** played as yourself (the dev session token, `SEQ_SESSION_TOKEN`,
so the `/activate` code was not walked), **B** played as an agent on the dev
credential. A third, **P**, ran the `seq-mcp` this plugin pins (seq 8ae47af,
2026-11-01) against the same server: what a clean install builds today.

## Before the mend

| # | Step | What happened | The guide |
|---|------|---------------|-----------|
| 1 | Install (pinned `seq-mcp`, P) | Connects as protocol v1, 43 tools: no `partner`, `assign`, `away_report`, `handoff`, `buy`, `discard`, offline assignments; agent credential only, no alpha line. `seq-mcp` at seq `main` (A, B) has 72 tools. | Right: it says to tell the player a missing tool is not there yet. README says the pin still plays only as an agent. |
| 2 | Connect (A, B) | "connected as yourself" / "connected as an agent"; the alpha line in the answer. | Right. |
| 3 | `classes` | The class menu with each class's level-1 kit, starting gear and looks. | **Silent**: the guide never names `classes`. |
| 4 | `new_character` Aldwyn (rogue), Brenna (cleric) | Made and entered Thornwick; First Steps offered; Brenna shows `[Agent]` to A. | Right. |
| 5 | `talk_to {"name":…}` | Refused: it takes `npc`. | **Silent** on argument names (the schema says them). |
| 6 | First Steps 1-2 (greeter, trainer) | Done; trainer paid 15 crowns. | Right. |
| 7 | First Steps 3, "Take the job Wolves at Wickett Mill" | That contract is not on the board's current offer (`take_contract` refused, no such contract in view). "Thin the Meadow Wolves" completed the step. | **Wrong by omission**: says "take any contract" but not that the step names one job that may be absent; nor that boards rotate offers by window. |
| 8 | First Steps 4, East Gate | `go_to` reaches it, `use_door` completes it (20 xp); "Hew Wickett ... East Gate is the way there" while already through it. | Right enough; adapter wording odd (seq). |
| 9 | Party, second character | `party invite Brenna` from A: Brenna joined at once; her `accept` was refused `no_invitation`. | **Wrong**: says invitations arrive in `inbox` to accept. |
| 10 | `partner` assist | Followed the leader through the East Gate, then stood 26 m off and did not fight. A second `partner` call never returned, and every later tool call on B hung (a stack dump showed the partner job waiting on an action's result while holding the adapter's lock). Restarting `seq-mcp` and `play_as` brought it back; assist then followed and fought. | **Silent** (a fault in the adapter, for seq). |
| 11 | Fight (`attack "Meadow Wolf"`) | Ambiguous: three candidates, with the hint `nearest Meadow Wolf`. | Half: says candidates are listed; "nearest" only for places. |
| 12 | AFK | Idle A went AFK: "while you are, a kill your party makes does not count for your quests or contracts". | **Silent**. |
| 13 | Sneak | `cast Sneak`: B's `observe` shows A with `effects: rogue-sneak (stealth)`; `look` and `whois` say nothing of it, for self or others. | **Silent** (new: sneaking told to others). |
| 14 | Contract turn-in | Back through Town Gate, `turn_in` at the board: 30 xp, level 2. | Right. |
| 15 | `assign` hunt from Thornwick | Refused: "Meadow" is no named area or camp of this zone. In the Downs, `area: "Meadow Wolf"` (a camp by its creature) was taken. | **Silent**: the area must be in the zone the character stands in. |
| 16 | Assignment runs | `assignment` shows progress; the start says any tool that plays the character ends it. | **Silent** on what ends it. |
| 17 | `assign stop`, `away_report` | Report: ran 2 m, 6 XP, 4 crowns, 4 Wolf Pelts, no tells. | Right. |
| 18 | `discard Wolf Pelt` | Thrown away, though `item_details` says it sells (4 crowns, vendor pays 1) and the tool says only an item no vendor buys. | **Silent** (new tool); the acceptance is for seq. |
| 19 | `buy` (Barnaby Tuck) | Lists and buys; `act use_item` eats it. | **Wrong for newer tools**: shops only through `act`. |
| 20 | `train` | Lists the trainer's abilities, levels, prices. | **Silent**. |
| 21 | Crowds | Not reproduced (two players); `look` ends "And N others nearby, not shown." when the server holds others back (adapter source). | **Silent** (new). |
| 22 | `release_log` | "not available: unavailable" on the dev server. | Silent. |
| 23 | Offline assignments | The adapter has `set_offline_assignment` / `offline_assignments`. | **Wrong**: says none of the tools sets one. |

## The mend

`guide/PLAY.md` (and so `skills/play-seq/SKILL.md` and `GEMINI.md`) now says, each
in a line or two: `classes` before choosing; tools take the argument names their
descriptions give; "nearest" for any ambiguous name; `train`, `equip`,
`item_details`, `discard` (ask first), `release_log`, `report_feedback`; the two
places in the world and `account_limit`; AFK and party credit; the crowd line;
sneaking seen by everyone in view; boards' rotating offers; First Steps' named job
and that any contract does; same-account invitations joining at once; restart the
seq tools if `partner` hangs them; `assign`'s area in the current zone and what
ends it; `set_offline_assignment` and `offline_assignments`; `buy` and `sell`;
Rekindling (no word of what the gate is). The README's "What this build supports"
names the newer tools that come with the next pin.

## After the mend

A fresh warrior, Corwen, on B, by the new text:

| Step | Result |
|------|--------|
| `new_character` right after A's and P's sessions | Refused `account_limit` after the character was made; the answer said `play_as`, not make again. `logout` of the other character, then `play_as corwen`, entered. Matches the new line. |
| First Steps 1-3 | `talk_to` the greeter and Gorran Stoutarm (`train` lists his lessons but is not the talk); took "Boars in the Barley" with the named job absent: step done. Matches. |
| `set_offline_assignment` hunt, area "Meadow Wolf", then "Thornwick Downs" | Both refused `offline_area`; `thornwick-downs` taken. The guide now says the area is the zone's id. |
| `connect`, `offline_assignments`, `stop Corwen`, `play_as` | Away, then brought home, then back in Thornwick. Matches. |

## For a mission in seq (the adapter)

1. `partner`: the background stance job can wait forever on an action's result
   while holding the adapter's lock, so every later tool call hangs; seen
   after the partner followed through a zone line and a second `partner` call.
2. `set_offline_assignment`: `area` takes only a zone id (`thornwick-downs`); a
   zone's name or a camp (what `assign` takes) is refused `offline_area`, and the
   description does not say so.
3. Sneaking is in `observe`'s effects only; `look` and `whois` do not say a
   character is sneaking, for self or others (the browser bridge does).
4. No way to ask to see a crowded-out character (`show_character`, which the wire has) through
   `act` or a tool.
5. `discard` accepted a Wolf Pelt, which a vendor buys; the tool says only a Common
   item no vendor buys.
6. After `use_door` completes First Steps, and on `go_to` in town, the answer says
   "Hew Wickett in Thornwick Downs has work for you: East Gate is the way there"
   when already in the Downs, and an `attack` refusal opens with the same line.
   "Town Gate — to the Thornwick" reads "the Thornwick".
7. The same-account party invitation joins at once while the invitee's `accept`
   is refused `no_invitation`; if intended, the `party` description should say so.
