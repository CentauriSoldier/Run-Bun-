# 🃏 Card Types

## 🃏 Card types
| Side | Deck | Set |
| --- | --- | --- |
| **Bun** | **Bun** | **Bun** |
| **Bun** | **Survival** | **Nice** |
| **Bun** |  **Survival** |**Nasty** |
| **Bun** |  **Survival** |**Panic** |
| **Bun** |  **Survival** |**Prep** |
| **Bun** |  **Survival** |**Scavenge** |
| **Bun** |  **Survival** |**Guard** |
| **Dog** |  **Dog** |**Dog** |
| **Dog** | **Havoc** | **Chase** |
| **Dog** | **Havoc** | **Lure** |
| **Dog** | **Havoc** | **Prowl** |
| **Dog** | **Havoc** | **Startle** |


PATH_GAME() + "/Images/myIng.png"
PATH_CARDSET("Alpha") + "/Images/Bun/Aisling.png"


### Bun

Bun cards are the characters controlled by Bun players. Each player starts with two Buns, called a Brace. They begin face down; their owner may look at them. A Bun can escape, be injured, or be eaten. Escaped Buns provide Burrow plays. The same escaped or injured Bun returns at the start of the next interval; an eaten Bun is replaced. Wits contributes to Guard, while the Chase modifier affects escape rolls.

### Nice

Nice cards help another player's Bun. During the other-player response window, each other Bun player may play one Nice card for each Bun being chased, or pass. Follow the card's targeting and effect text.

### Nasty

Nasty cards make trouble for another player's Bun. During the other-player response window, each other Bun player may play one Nasty card for each Bun being chased, or pass. This option is independent of Nice.

### Panic

Panic is a reaction to Startle. Only the chased Bun's owner may play it, and only for that chased Bun. The existing allowance is one Panic. Without Startle, there is no Panic opportunity; Guard failure and Chase rerolls do not reopen it.

### Prep

Each Bun player may place one Prep face down per Dog turn during the preparation window. Keep it in its owner's area without assigning a Bun in advance; there is no limit to the number kept face down. Activation is optional, and the card's named effect defines its timing. Choose the target when activating it and discard it after resolution. During a Chase, only the chased Bun's owner may flip Prep, and only for that chased Bun. The owner may flip any number of applicable Prep. Other players cannot activate Prep in response to that Chase. See Effects and Take a Dog Turn for the full response sequence.

### Scavenge

Scavenge is a Survival card type played during Preparation. Each Roaming Bun provides one Scavenge opportunity per Dog turn and uses its own Scavenge value for its check. Two Roaming Buns provide two independent opportunities; one provides one; none provides none. Burrowed, injured, and eaten Buns do not contribute opportunities or values. Do not average Buns' values or transfer one Bun's opportunity to another.

A Scavenge card requires a successful **Scavenge Check** before its effect can be carried out. Roll a d20 and add the acting Bun's Scavenge value and the Scavenge card's modifier. A modified total of **16 or higher** succeeds. A **natural 20 always succeeds** and a **natural 1 always fails**, regardless of modifiers.

Only Bun cards have a Scavenge value. Initial values are randomly assigned integers from **1 to 10**. Scavenge cards specify their own positive or negative check modifiers; powerful effects can carry negative modifiers.

Scavenge concerns finding and exchanging supplies, not Chase-roll bonuses.
Effects may involve your hand, the Survival deck, the shared Survival discard pile, or your own face-down Prep, as the card specifies. Discarded Prep can come from any player. Other players' hands remain off-limits.
Specific card effects, card count, and what happens to a Scavenge card after a failed check remain to be decided; the cards await implementation.


### Guard

Guard is played directly from hand during the Guard step, after the chased owner's Prep and before Chase rolls. All players make secret commitments for their eligible Buns, then reveal together; there is no clockwise choice order.

Each Guard card commits **one Roaming Bun you control** to protect **one chased Bun**. Choose the guarding Bun and the Bun it will protect.
You may play up to one Guard card per Roaming Bun you control, using a different guarding Bun for each card. You must have a Guard card for each Bun you commit. Burrowed, injured, and eaten Buns cannot be committed as guards. The helper count is not rolled and requires no printed Guard value.

Each Bun has one reusable choice card, separate from the Survival deck.
Guard and Pass are printed at opposite ends of the same face. Secretly orient the chosen end toward the Dog and place the card face down beside that Bun. Every eligible Bun must commit to Guard or Pass before any choice is revealed. You may choose Guard only if you have a separate Guard card in hand for each Bun you commit.

Once all choices are placed, they are locked. Reveal together by flipping each choice card sideways, keeping the same end toward the Dog. Do not flip end over end or rotate it on the table. Sideways arrows on the back show the flip direction; the back must look identical when rotated 180 degrees, with no top or bottom marker that could reveal the choice.
Play one Guard card from hand for each Guard choice; Pass spends none.
Choices cannot be changed after reveal. Keep the choice cards for reuse.

**Nasty prevents Guard:** If you played a Nasty card against a Bun during this Dog turn, you cannot play a Guard card to protect that Bun for the rest of the turn. This restriction applies to that player and that Bun, including any additional Chases during the same turn.

The chased Bun's owner rolls the shared defense d20 and adds the participating Buns' Wits values, against the Dog's d20 plus Wits. Success cancels the Chase without killing the Dog. Failure exposes all participating Buns, including helpers, to the Chase without reopening earlier response steps. Detailed ties, combining defended groups, and eligibility of already-chased helpers remain open; see Take a Dog Turn and Still to Decide.


### Dog

The Dog character is controlled by the Dog player. Draw one Dog at setup and place it face up. Its traits can be referenced by card effects, and its Wits is used in Guard contests. The Dog uses Havoc cards to pursue Buns. When it catches a Bun, it chooses whether to eat or injure it under the Chase rules.

### Chase

A Chase card starts a pursuit against one eligible Bun and specifies any card-specific effects. The default limit is one Chase per Dog turn; a card may grant more. After declaring Chase and targets, resolve Startle, its Panic response, other players' Nice and Nasty, the chased owner's Prep, and Guard before Chase rolls. A Chase canceled by an effect stops without Chase rolls. The existing limit is one Chase against a Bun per Dog turn, with Divert and Guard interactions still open.

Some cards allow the Dog to make a second or additional Chase during the same turn. **Finish the current Chase completely before starting the next.**
Treat each additional Chase as a brand-new Chase, following the same rules and full sequence: choose an eligible target, optionally play Startle, resolve its Panic response, Nice and Nasty, the chased owner's Prep, Guard, Chase rolls, ties, outcomes, and scoring. Each Chase has its own Startle and response opportunities. Additional Chases do not restart Refresh, Prowl, or Preparation, and do not bypass the existing limit of one Chase against a Bun per Dog turn. Proceed to Cleanup after all Chases are finished. Additional Chases replace simultaneous multi-target Chase cards; helpers exposed by a failed Guard are still handled under Guard.

### Lure

Lure is a Havoc card played in the Dog's Prowl-and-Lure window before Bun preparation. It can bait Buns or affect subsequent Prep and Scavenge plays as its text specifies.

### Prowl

Prowl is a Havoc card that reveals Buns without catching them. The Dog may play Prowl in the Prowl-and-Lure window, and it resolves immediately. Catching still requires a Chase. Cozy checks whether the Dog has used Prowl on that particular Bun; its Prowl lookback period remains undecided.

### Startle

The Dog may play one Startle after declaring the Chase and its targets. Startle opens a Panic response only for the chased Bun's owner, for that Bun. Startle is a Havoc card; individual effects remain to be defined.

## Traits

Traits are named attributes on Bun and Dog cards. Card effects can use them to identify eligible targets or specify bonuses, penalties, or other conditions. A trait does not grant an effect by itself; follow the text of the card that refers to it.

A trait without a minus sign is positive: **Brave** means the character is brave. A minus sign before the trait name makes it negative: **-Brave** means the character is the opposite of brave. If neither is listed, the character has neither trait; absence is not a strength of zero. A character cannot have both the positive and negative version of the same trait.

Each Bun has four different traits: two positive and two negative.

Every listed trait on a Bun or Dog has a strength from 1 to 20, shown in parentheses after its name. **Brave (12)** and **-Brave (12)** have the same strength but opposite trait identities. The minus sign belongs to the trait name, never its strength. A card requiring **Brave** does not match **-Brave**, or a character with neither trait. Card effects can refer to both the trait and its strength; follow the card text to determine how that strength affects the result.

### Dog traits

The current Dog traits are:

1. **Brutal** — Crushes bones with one bite. The delicate part is remembering to chew.
2. **Cruel** — Lets you finish your little speech. It likes the hopeful bit.
3. **Cunning** — The emergency exit was its idea. So was the arrow pointing toward it.
4. **Keen** — Can smell a Bun through three locked doors. Fear apparently travels well.
5. **Merciless** — Accepts apologies. Does not accept them as payment.
6. **Patient** — Your hiding place has an excellent view of you eventually needing a piss.
7. **Ravenous** — Calls it a food chain because calling it a queue upsets the Buns.
8. **Reckless** — The fence says KEEP OUT. It reads that as a serving suggestion.
9. **Relentless** — Still chasing the Bun whose missing poster has faded.
10. **Stealthy** — Makes no sound approaching. The screaming tends to give it away afterward.

Each is a label that card effects may refer to, rather than a separate ability. The **Cunning** trait is distinct from the numeric Wits stat.

A Dog can have more than one trait. For example, Gallows is **Ravenous** and **Relentless**. Just Wide Enough gives +3 to an escape roll against a **Reckless** Dog, so Gallows does not qualify based on its printed traits.

### Bun traits

Bun traits serve the same purpose: card effects can refer to them to identify eligible Buns or specify conditions. The defined Bun traits are:

### Bun traits

1. **Adaptable** — Takes every change in stride. Being the main course will require a bigger stride.
2. **Brave** — Stands up to monsters. The memorial portrait captures this beautifully.
3. **Charming** — Can talk anyone into dinner. Still working on the distinction between guest and ingredient.
4. **Clever** — Knows seventeen ways out. Explaining them has used up sixteen.
5. **Content** — Wants for nothing. The Dog admires a Bun with no last requests.
6. **Curious** — Found out what the screaming was about. Now contributing.
7. **Determined** — Refuses to accept defeat. The Dog has agreed to call it lunch.
8. **Dutiful** — Always sees a job through. Should have asked why the vegetables needed company.
9. **Empathic** — Understands the Dog is hungry. Wishes empathy came with a fucking off switch.
10. **Fast** — Leaves everyone else in the dust. Tries not to recognize the screaming.
11. **Fastidious** — Removed a hair from the stew. Found its own fucking foot.
12. **Foodie** — Can identify every herb in the marinade. This is becoming uncomfortably relevant.
13. **Happy** — Finds a bright side to everything. Those teeth, for instance, are gleaming.
14. **Loyal** — Would never leave a friend behind. This makes the catering wonderfully predictable.
15. **Nimble** — Can turn on a sixpence. The Dog is hoping for change.
16. **Observant** — Spotted the trap, the teeth, and the suspicious absence of previous winners.
17. **Playful** — Thinks the chase is a game. Has some concerns about the scoring.
18. **Resourceful** — Built an escape ladder from scraps. Nobody asks whose belt that was.
19. **Selfless** — Always puts friends first. Insists on being eaten last so nobody has to watch.
20. **Sneaky** — Leaves no footprints, no witnesses, and a friend holding the blame.

These traits are defined but are not yet assigned to individual Buns.

## Four decks
### Shuffled Before First Draw and Kept Face Down.

| Deck | Contents |
| --- | --- |
| **Bun** | Bun characters only;  |
| **Dog** | Dog characters only; shuffled and kept face down. |
| **Havoc** | The Dog’s action deck: Chase, Lure, Prowl, and Startle. |
| **Survival** | The Buns’ shared action deck: Nice, Nasty, Panic, Prep, Scavenge, and Guard. Scavenge and Guard are agreed types awaiting card implementation. |



## Wits value

Wits is the agreed name for a comparative numeric card stat. In Guard, the participating Buns combine their values against the Dog's value.
Individual values and other uses remain to be designed. The existing Dog trait named Cunning is distinct from the numeric Wits stat.

