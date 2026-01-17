VAR fight_outcome = ""
VAR uber_vibe = 0
VAR driver_trust = 0
VAR driver_name = ""
VAR player_name = ""
VAR player_mood = ""
VAR rider_truth = 0
VAR ep = 0
VAR vermin_line = 0
VAR ember_line = 0
VAR mire_line = 0
VAR echo_line = 0
VAR system_mark = 0
VAR can_speak = 0
VAR bone_cell_loot = 0
VAR saw_sigils = 0

-> start

=== start ===
#STAT health = 100
#STAT energy = 100
#STAT strength = 5
#STAT agility = 5
#STAT charisma = 5
#STAT intelligence = 5
#STAT luck = 5
#MONEY = 0
-> uber_pickup

=== uber_pickup ===
Rain frets at the curb like it can't decide whether to fall or apologize.
Your phone glows in your palm, a smear of blue-white against the night.
The car that's supposed to be yours idles at the edge of a bus lane, hazards ticking like a patient countdown.

The plate matches.
The driver doesn't look like a stranger.
He looks like someone who has watched a lot of strangers.

The back door unlocks with a soft clunk.

-> uber_enter

=== uber_enter ===
You slide into the back seat.
The interior smells faintly of coffee and citrus cleaner and something metallic that's probably just the rain.
The dashboard clock reads 2:17 AM.

The driver glances at you in the rearview mirror.
The mirror isn't friendly. It's honest.

"Hey," he says, voice low, like he doesn't want to wake the city. "You ready?"

He hasn't said your name.
You haven't said his.
But the app already knows both, and tonight feels like the kind of night where systems leak.

He taps his phone mount, then looks back at you. "Before we go—just confirm you're my pickup."

* [Confirm your name.] 
    You give a small nod. "Yeah. That's me."
    ~ uber_vibe += 1
    ~ driver_trust += 1
    -> driver_intro
* [Correct him. Use your real name.] 
    -> set_real_name
* [Correct him. Use a fake name.] 
    -> set_fake_name
* [Say nothing. Just buckle in.] 
    You reach for the seatbelt and click it in.
    The driver watches you a beat longer than necessary.
    ~ uber_vibe -= 1
    -> driver_intro

=== set_real_name ===
You say it. Your real name.
It lands between the seats with the weight of something you don't get to take back.
~ player_name = "You"
~ rider_truth += 1
~ uber_vibe += 1
~ driver_trust += 1
-> driver_intro

=== set_fake_name ===
You pick a name that's almost yours and not yours at all.
You say it like you've said it before.
~ player_name = "You"
~ rider_truth -= 1
~ uber_vibe -= 1
-> driver_intro

=== driver_intro ===
The driver nods. "Got you."
He pulls away from the curb with a practiced smoothness, as if the streets are a script he's memorized.

The wipers keep time.
The radio plays something soft and wordless.
The city outside is a wet quilt of streetlights and red tail-lamps.

"Name's Malik," he says after a moment, like he's offering you a receipt. "People call me Mals."
~ driver_name = "Malik"

He checks the mirror again. "Long night?"

* [Be polite. "Yeah. Long week, really."] 
    "Yeah," you say. "Long week."
    ~ uber_vibe += 1
    ~ driver_trust += 1
    -> smalltalk_1
* [Be blunt. "Just drive."] 
    "Just drive," you say.
    Malik's mouth tightens, not angry—just filed down.
    ~ uber_vibe -= 2
    ~ driver_trust -= 2
    -> smalltalk_1
* [Be curious. "How's your night been?"] 
    "How's yours been?" you ask.
    Malik blinks like he forgot passengers could do that.
    ~ uber_vibe += 2
    ~ driver_trust += 2
    -> smalltalk_1
* [Make a joke. "Short night. It's the hours that are long."] 
    You hear yourself laugh and it sounds like someone else.
    "Short night," you say. "It's the hours that are long."
    Malik snorts. "That's... actually not bad."
    ~ uber_vibe += 1
    -> smalltalk_1

=== smalltalk_1 ===
The car merges onto a wider road, slick with rain.
In the mirror, Malik's eyes flick between you and the lane, like a metronome.

"You got a destination with a lot of letters in it," he says. "Some kind of building?"

* [Tell the truth. "Yeah. It's my friend's place."] 
    "Friend's place," you say.
    ~ rider_truth += 1
    ~ driver_trust += 1
    -> smalltalk_2
* [Lie. "Just a hotel."] 
    "Hotel," you say.
    Malik nods like he believes you. Or like he doesn't care.
    ~ rider_truth -= 1
    -> smalltalk_2
* [Deflect. "Does it matter?"] 
    "Does it matter?" you ask.
    Malik exhales through his nose. "Nah. You're right. My bad."
    ~ uber_vibe -= 1
    -> smalltalk_2
* [Ask him if he knows the area.] 
    "You know this area?" you ask.
    Malik's eyes brighten a fraction. "I know all the areas. Comes with the job."
    ~ uber_vibe += 1
    -> smalltalk_2

=== smalltalk_2 ===
The highway entrance yawns ahead like a throat, swallowing cars one by one.
Malik flicks on the indicator.

"You ever get the feeling," he says, "that the city is awake when it shouldn't be?"

It's not a normal question.
It's a question that sounds like the first line of a confession.

* [Agree. "All the time."] 
    "All the time," you say.
    Malik nods slowly. "Yeah. Thought so."
    ~ uber_vibe += 1
    ~ driver_trust += 1
    -> smalltalk_3
* [Disagree. "It's just insomnia and headlights."] 
    "It's just insomnia," you say. "And headlights."
    Malik smiles a little. "Maybe. Or maybe you're lucky."
    ~ uber_vibe += 0
    -> smalltalk_3
* [Probe. "Why? Something happen?"] 
    "Why?" you ask. "Something happen?"
    Malik hesitates, then shakes his head like he's clearing water from his ear.
    "Nothing. Just... you pick up patterns."
    ~ uber_vibe += 2
    ~ driver_trust += 1
    -> smalltalk_3
* [Shut it down. "Can we not do creepy right now?"] 
    "Can we not do creepy right now?" you say.
    Malik raises one hand as if surrendering. "Fair. My fault."
    ~ uber_vibe -= 1
    ~ driver_trust -= 1
    -> smalltalk_3

=== smalltalk_3 ===
The car joins the highway.
The world becomes speed and water and the long ribbon of taillights ahead.

Malik turns the radio down one notch, like he wants the silence to have room to speak.

"I used to think this job was simple," he says. "Drive. Smile. Don't get stabbed. Collect stars."

He glances at you. "You ever driven strangers around?"

* [No. "Never."] 
    "Never," you say.
    "Then let me tell you," Malik says. "Strangers carry whole universes in their pockets."
    ~ driver_trust += 1
    -> smalltalk_4
* [Yes. "I did rideshare for a month."] 
    "A month," you say. "Worst job I ever had."
    Malik laughs, quick and real. "You get it."
    ~ uber_vibe += 2
    ~ driver_trust += 2
    -> smalltalk_4
* [Half-truth. "Kinda. Delivery stuff."] 
    "Delivery," you say.
    Malik nods. "Same idea. Just less talking. Usually."
    ~ driver_trust += 1
    -> smalltalk_4
* [Make it personal. "What was it before this? (Press)"] 
    Malik's mouth twitches. "Before this? Man. A lot."
    "Yeah," you say. "I do."
    ~ uber_vibe += 2
    ~ driver_trust += 2
    -> malik_backstory
* [Make it personal. "What was it before this? (Back off)"] 
    Malik's mouth twitches. "Before this? Man. A lot."
    You lift a hand. "Forget it. My bad."
    Malik nods, relieved. "Yeah. Better."
    -> smalltalk_4

=== malik_backstory ===
Malik keeps his eyes on the road like the words might trip him.
"I was security," he says. "Night shifts. Same hours. Different uniform."

"Then my mom got sick. Hospital bills don't care about uniforms."
He shrugs like he's trying to make it small enough to fit in the glove compartment.

"So I drive."

The wipers sweep.
The city blurs.

* [Be kind. "I'm sorry. That sucks."] 
    "I'm sorry," you say.
    Malik nods once, sharply, like he doesn't trust softness. "Yeah. It did."
    ~ uber_vibe += 2
    ~ driver_trust += 2
    -> smalltalk_4
* [Change subject. "Do you like driving at least?"] 
    "You like it at least?" you ask.
    Malik thinks. "I like the motion. I like when it ends."
    ~ uber_vibe += 1
    -> smalltalk_4
* [Make it awkward. "So you make good money?"] 
    Malik's laugh is tired. "Depends how much you value sleep."
    ~ uber_vibe -= 1
    -> smalltalk_4

=== smalltalk_4 ===
Ahead, a green sign flashes by.
You catch half the words before the rain eats them.

Your phone buzzes: a notification you don't remember subscribing to.
It doesn't show an app.
It just says:

Your route has been optimized.

You blink.
The message is gone.

* [Ask Malik. "Did you just change the route?"] 
    "Did you change the route?" you ask.
    Malik frowns. "No. It's the same. Why?"
    The mirror catches your eyes and for a moment it feels like a camera.
    ~ uber_vibe -= 1
    -> smalltalk_5
* [Say nothing. Pretend you didn't see it.] 
    You tuck the phone face-down.
    The buzzing in your palm feels like a heartbeat that isn't yours.
    ~ uber_vibe += 0
    -> smalltalk_5
* [Make a joke. "Your app sent me a cryptic prophecy."] 
    "Your app sent me a cryptic prophecy," you say.
    Malik chuckles. "If it starts asking for five stars, ignore it."
    ~ uber_vibe += 1
    -> smalltalk_5

=== smalltalk_5 ===
Malik clears his throat.
"So," he says, like he's stepping onto a tightrope, "you believe in... anything?"

He doesn't say religion.
He doesn't say ghosts.
He doesn't say fate.

He just leaves a hole in the air and watches to see what you put in it.

* [Yes. "I believe in patterns."] 
    "Patterns," you say. "Cause and effect. Things repeating until you notice."
    Malik nods like you passed a test you didn't study for.
    ~ driver_trust += 2
    ~ uber_vibe += 1
    -> smalltalk_6
* [No. "Not really."] 
    "Not really," you say. "I believe in rent."
    Malik laughs, louder than before. "Yeah. Rent is real."
    ~ uber_vibe += 1
    -> smalltalk_6
* [Maybe. "Depends what you mean."] 
    "Depends what you mean," you say.
    Malik glances at the rearview again. "Smart answer."
    ~ driver_trust += 1
    -> smalltalk_6
* [Turn it back. "What do you believe in?"] 
    "What do you believe in?" you ask.
    Malik pauses. "I believe... the city takes what it wants."
    ~ uber_vibe += 2
    ~ driver_trust += 1
    -> smalltalk_6

=== smalltalk_6 ===
The highway bends.
Your stomach does that thing it does when the road isn't straight and your mind is too awake.

Malik's phone mount flickers.
For a split second, the map isn't a map.

It's a diagram.
A circle.
Symbols like bone.

Then it's a map again.

* [Point it out. "Your GPS just glitched."] 
    "Your GPS just glitched," you say.
    Malik's knuckles whiten on the wheel. "Yeah," he says too quickly. "Happens."
    ~ uber_vibe -= 1
    -> tension_1
* [Ask directly. "What was that?"] 
    "What was that?" you ask.
    Malik doesn't answer right away.
    The wipers scrape across the windshield like a warning.
    "Probably nothing," he says.
    ~ uber_vibe += 1
    ~ driver_trust -= 1
    -> tension_1
* [Stay quiet.] 
    You watch the road and decide not to name what you saw.
    Naming things makes them real.
    -> tension_1

=== tension_1 ===
The rain thickens.
The cars ahead thin out.
The world turns into a tunnel of wet light.

Malik clears his throat again.
"There's a detour," he says. "Construction. Gotta take the service road for a bit."

Your phone buzzes.

Service road accepted.

Again, no app.
Again, no trace.

* [Trust him. "Okay."] 
    "Okay," you say.
    ~ driver_trust += 1
    -> tension_2
* [Question him. "That doesn't match the route."] 
    "That doesn't match the route," you say.
    Malik exhales. "You want to drive?"
    ~ uber_vibe -= 1
    -> tension_2
* [Get uneasy. "Pull over. Let me out."] 
    "Pull over," you say. "Let me out."
    Malik's eyes widen. "What? No. It's—"
    The car keeps moving.
    Your seatbelt feels suddenly like a decision you didn't make.
    ~ uber_vibe -= 2
    ~ driver_trust -= 3
    -> tension_2

=== tension_2 ===
The service road is narrower.
The streetlights are farther apart, and each one leaves a patch of darkness wide enough to hide a story.

Malik's voice is quiet now. "I don't like this road."

* [Try to calm him. "Just focus. We'll be fine."] 
    "Just focus," you say. "We'll be fine."
    ~ uber_vibe += 1
    ~ driver_trust += 1
    -> tension_3
* [Tease him. "Scared of the dark, Mals?"] 
    "Scared of the dark?" you ask.
    Malik doesn't laugh.
    "I'm scared of what watches from it," he says.
    ~ uber_vibe += 0
    -> tension_3
* [Ask the real question. "Have you been here before?"] 
    "You been here before?" you ask.
    Malik swallows. "Once."
    ~ driver_trust += 1
    -> tension_3

=== tension_3 ===
Your phone buzzes again.

Destination updated.

You twist the screen toward you.
For a heartbeat, the destination isn't an address.
It's a word.

Ossuary.

Then the screen goes black.

The radio crackles.
Not static.
Whispering, too fast to understand.

Malik's hands tighten.

* [Demand answers. "What is happening?"] 
    "What is happening?" you say.
    Malik's voice breaks the first time tonight. "I don't know."
    -> crash_approach
* [Say his name. "Malik. Look at me."] 
    "Malik," you say. "Look at me."
    He glances in the mirror, and his eyes are glassy, terrified, human.
    "I'm trying," he says.
    ~ driver_trust += 1
    -> crash_approach
* [Grab your door handle.] 
    Your fingers close on the handle.
    The lock is engaged.
    Your pulse rises.
    -> crash_approach

=== crash_approach ===
The service road curves under an overpass.
Water streams down the concrete like veins.

Up ahead, a truck is jackknifed across two lanes.
Hazard lights blink, weak and tired in the rain.

Malik swears. "No—no, no, no."
He hits the brakes.
The tires lose their argument with the road.

Time does something strange.
It stretches.

You see everything:
the gleam of wet asphalt,
the truck's metal ribs,
the halo of streetlight on rain,
the split-second where physics decides who gets to keep breathing.

* [Brace yourself.] 
    You push your feet against the floor, palms flat on the seat.
    -> crash
* [Try to help. "Turn left!"] 
    "Turn left!" you shout.
    Malik jerks the wheel.
    The world tilts.
    -> crash
* [Close your eyes.] 
    You close your eyes, like darkness can be negotiated with.
    -> crash

=== crash ===
There is a sound like a door being ripped off reality.

Impact.

Glass becomes glitter.
Metal screams.
Your body forgets it's supposed to hold together.

For a fraction of a second you see Malik's face in the mirror, wide and apologetic, and then the mirror shatters and there is no face and there is no you.

The last thing you feel is weight.
Then the weight lets go.

-> recreation_space

=== recreation_space ===
You expect darkness.
You get brightness with no source.

Not a room.
Not a tunnel.
Not clouds and harps and dead relatives waiting with drinks.

Just a white, depthless place that hurts to look at because your eyes are still trying to be biological.

You try to inhale.
Nothing enters.
No pain.
No relief.

You try to move.
You do.
Except you don't have a body to do it with.

Your thoughts arrive first and sit down like they're early for a meeting.

Then a voice arrives.

It doesn't come from above.
It doesn't come from anywhere.
It comes from the assumption that you're allowed to exist here at all.

"Huh," the voice says. "It actually stuck."

* [“Who are you?”]
    "Who—"
    The question forms in your mind like a reflex.
    You realize you didn't speak it aloud.
    You realize there is no aloud.
    -> recreation_who
* [“Am I dead?”]
    The words arrive with a ridiculousness that makes you angry.
    Like you need to check.
    -> recreation_dead
* [“This is a dream.”]
    Your brain tries the oldest trick it has.
    Denial with a straight face.
    -> recreation_dream
* [Stay quiet. Listen.]
    You say nothing.
    The silence answers anyway.
    -> recreation_listen

=== recreation_who ===
"Oh, that's cute," the voice says. "Still doing introductions."
"No. You're not doing that."
"You don't get names yet."

Something watches you without eyes.
You feel judged the way a ledger judges a number.

* [“Then what do I call you?”]
    "You can call me nothing," the voice says. "Practice."
    ~ uber_vibe -= 1
    -> recreation_rules
* [“Fine. What do you want?”]
    "Efficiency. Finally."
    ~ uber_vibe += 1
    -> recreation_rules
* [“Go to hell.”]
    There's a pause.
    It feels like an amused blink.
    "Already there, sweetheart. You're just in the lobby."
    ~ uber_vibe += 0
    -> recreation_rules

=== recreation_dead ===
"Yes," the voice says, instantly bored. "Obviously."
"Your body is in several opinions right now, all of them negative."
"Try not to be sentimental about it. It never improves outcomes."

You want to retch.
You don't have a stomach.

* [“What about Malik?”]
    The voice sighs. "The driver. Yes. Tragic. Contextually irrelevant."
    ~ driver_trust += 1
    -> recreation_rules
* [“So what happens now?”]
    "Now we find out whether you're recyclable."
    ~ uber_vibe += 1
    -> recreation_rules
* [“You sound like you hate your job.”]
    "I don't have a job," the voice says. "I have a function."
    "Your species invented jobs. I invented endings."
    ~ uber_vibe += 0
    -> recreation_rules

=== recreation_dream ===
"If this is a dream," the voice says, "you're doing it wrong."
"Dreams have symbolism. This is paperwork."

You feel something shift.
A presence folding itself into shape, not because it needs shape, but because your mind is too small to understand anything else.

* [“Paperwork?”]
    "Assessment," the voice corrects. "Filtering. Sorting. A little entertainment."
    ~ uber_vibe += 1
    -> recreation_rules
* [“Entertainment?”]
    "Don't flatter yourself. You're the boredom, not the show."
    ~ uber_vibe -= 1
    -> recreation_rules

=== recreation_listen ===
The white space vibrates with quiet contempt.
"Silent type," the voice says. "That'll be useful later."
"Or it won't."

You feel a fingertip tap your existence, gentle as a mockery.

* [Endure it.]
    You do nothing.
    The nothing is noted.
    ~ driver_trust += 0
    -> recreation_rules
* [Push back.]
    You try to push with your will.
    The space pushes back harder.
    Not cruelly.
    Casually.
    ~ uber_vibe += 1
    -> recreation_rules

=== recreation_rules ===
The voice continues without asking whether you're ready.

"You died."
"You were ordinary."
"Ordinary doesn't go anywhere interesting."

The white space ripples.
In the ripple you see glimpses:
people becoming fog,
people becoming echoes,
people becoming nothing with the efficiency of a closed file.

"But sometimes," the voice says, "ordinary things refuse to disappear correctly."

You feel a cursor hover over you.

"That makes you my problem."

* [“I didn't ask to be your problem.”]
    "No," the voice says. "You asked for a ride."
    "Be grateful the universe still honors requests."
    ~ uber_vibe -= 1
    -> recreation_offer
* [“So what's the test?”]
    "Ah. Someone who finally understands context."
    ~ uber_vibe += 1
    ~ driver_trust += 1
    -> recreation_offer
* [“If you can erase people, erase me.”]
    The voice laughs.
    It is the sound of a lock clicking shut.
    "Denied."
    "You don't get to choose your end when someone else has already invested in your suffering."
    ~ uber_vibe += 0
    -> recreation_offer

=== recreation_offer ===
The white space thins, and underneath it something darker shows through.
Not darkness like night.
Darkness like depth.

"I'm going to reincarnate you," the voice says, like it's telling you the weather.
"Not as a hero."
"Not as a chosen one."
"Not as anything with the dignity of skin."

You feel a shape offered: bone.
Hollow.
Cheap.
Durable.

"Skeleton," the voice says. "Baseline."

You want to argue.
Your mind fumbles for leverage.
For negotiation.
For any human trick that ever worked on another human.

None of them apply.

* [Beg. “Please. Anything else.”]
    "No."
    The voice doesn't even slow down.
    ~ uber_vibe -= 2
    -> recreation_ep
* [Bargain. “Make me useful. Give me something.”]
    "I already did," the voice says. "I gave you a chance to fail slowly."
    ~ uber_vibe += 0
    -> recreation_ep
* [Spit. “Fine. I'll survive anyway.”]
    The voice pauses again.
    This time it feels like interest.
    "Good."
    "That's the spirit."
    "Not yours. You don't get one of those yet."
    ~ uber_vibe += 2
    ~ driver_trust += 1
    -> recreation_ep
* [Ask the only thing that matters. “Where?”]
    "Where."
    The voice approves of the word like it's a well-filed form.
    -> recreation_ep

=== recreation_ep ===
"You will awaken in a sealed dungeon that eats purpose and excretes monsters."
"It is called The Ossuary Crucible."
"It is not a prison."
"It's a filter."

The phrase lands hard, like a stamp.

"You will have one advantage."
"You can evolve."

The voice says it like it's generous.

"You will earn Evolution Points by killing, surviving, learning, adapting."
"Ten points in a single line triggers a full evolution."
"Mix them and you remain a skeleton with borrowed tricks."

You feel the concept of yourself become flexible.
Like a blueprint given permission to be ruined.

* [“So I can become… anything?”]
    "No," the voice says. "Don't be dramatic."
    "You can become what the dungeon allows."
    "And what you can afford."
    -> recreation_consent
* [“And if I refuse?”]
    "You'll still go."
    "You'll just be angry while you do it."
    -> recreation_consent
* [“Why are you doing this?”]
    The voice hesitates.
    Not out of empathy.
    Out of calculation.
    "Because the Crucible needs new data."
    "And you look like you'll provide it."
    -> recreation_consent

=== recreation_consent ===
The white space cracks.
Through the cracks you see bone architecture: arches and ribs and carved sigils that look like someone tried to write a prayer using anatomy.

"One more thing," the voice says.
"At the start, you can't speak."

You flinch.

"Not as punishment," the voice adds, like it cares about fairness.
"As accuracy."
"You're a skeleton."
"You have no lungs."
"You'll learn other ways to communicate."
"Eventually."
"If you last."

* [“You’re enjoying this.”]
    "I enjoy results," the voice says.
    "Your suffering is just how you get to them."
    -> recreation_drop
* [“Will I remember my life?”]
    "Bits."
    "Enough to be haunted."
    "Not enough to be comforted."
    -> recreation_drop
* [“What happens to Malik?”]
    "The driver?" the voice says. "He'll live."
    "Or he won't."
    "That's not your story anymore."
    -> recreation_drop

=== recreation_drop ===
The white space peels away like paper in water.
Gravity returns as a concept before it returns as a sensation.

You fall.

The voice follows you down like a notification you can't dismiss.

"Do not expect mercy."
"Do not expect friends."
"Do not expect the dungeon to notice you."

There is a pause.
Then, softly:

"Prove me wrong."

The darkness rises to meet you.

-> bone_cell_wake

=== bone_cell_wake ===
Pain returns in pieces.
Not because you have nerves.
Because memory refuses to accept that it lost them.

Your first thought is a reflex: breathe.
Your second thought is the answer: you can't.

The third thought is worse.

You can hear.

Drip.
Drip.
Drip.

Stone. Moist. Old.
A smell like wet chalk and spoiled pennies.

You open your eyes—
and the world is wrong in a way your mind understands immediately.

Everything is too sharp.
Edges have opinions.
Darkness has texture.

You sit up with a brittle rattle.

Bone.

White.
Clean in places. Stained in others.
You are assembled like a bad joke.

And yet you move.

The room around you is small and mean: a cell carved into rock, with a door of fused iron and bone, and the faintest blue glow seeping through cracks like the dungeon is breathing somewhere behind it.

A line of text appears in your vision, cold as a hospital monitor:

SYSTEM: SUBJECT CONFIRMED. ORGANIC FUNCTIONS: REVOKED. VERBAL OUTPUT: DISABLED.

Another line:

SYSTEM: OSSUARY CRUCIBLE. INTAKE: SUCCESSFUL.

You try to speak anyway.
Your jaw clacks.
No air.
No voice.

* [Examine yourself.]
    You run your fingertips over your ribcage.
    Smooth bone. Hairline fractures. Old repairs.
    Your hands are too light. Too strong for their weight.
    ~ system_mark += 1
    -> bone_cell_focus
* [Scan the cell.]
    You look for threats. Exits. Anything that makes sense.
    The cell offers you: stone, refuse, and the door.
    -> bone_cell_focus
* [Test the door.]
    You rise and press your palms to the fused iron.
    It does not budge.
    It does not even pretend.
    -> bone_cell_focus

=== bone_cell_focus ===
There are three things in the cell that might become a future:

1) A pile of refuse in the corner. Old cloth. Rot. Dried bone fragments.
2) Scratches on the wall—marks in repeating patterns, almost like tally marks but wrong.
3) The door, sealed like it was built to keep something in.

The blue glow behind the door pulses in slow intervals.
Not light.
Breathing.

* [Dig through the refuse.]
    -> bone_cell_refuse
* [Study the wall scratches.]
    -> bone_cell_sigils
* [Wait. Stay still.]
    -> bone_cell_wait

=== bone_cell_refuse ===
You kneel.
The refuse is wet with age.
Your fingers come away dark.

You find cloth first: rags that might have been a shirt, a bandage, a flag—anything, once.
You tug them free.

They don't smell good.
But they can be worn.

#ITEM add a_rags 1
#EQUIP wearable a_rags

Under the cloth, something hard clicks against your knuckles.

A shard of bone, sharpened along one edge as if someone spent hours carving desperation into a weapon.

#ITEM add w_bone_shiv 1

You feel the absurdity of it.
A skeleton arming itself with bone.

Still—
your fingers close around the shiv like it was always meant to be there.

* [Equip the shiv.]
    #EQUIP weapon w_bone_shiv
    -> bone_cell_after_loot
* [Keep it hidden for now.]
    You tuck it into the rags at your waist.
    -> bone_cell_after_loot

=== bone_cell_sigils ===
You lean close to the wall.
The scratches aren't random.
They're layered, overwritten, corrected.

Some are simple:
slashes and dots, like someone counting days.

Some are deliberate:
curves that resemble ribs.
loops that resemble a jaw.
spirals that resemble a coiled intestine.

This isn't art.
It's instruction.

You trace one symbol with a fingertip.
The stone is warmer there.

For a moment you see an afterimage in your vision:
a circular seal.
a bone keyhole.
a line of text:

SYSTEM: PATTERN RECOGNITION NOTED.

~ saw_sigils = 1
~ system_mark += 1

* [Keep studying.]
    You memorize what you can.
    Your brain tries to file it under "important later" and fails because everything feels like later might not exist.
    #STAT intelligence + 1
    -> bone_cell_after_loot
* [Stop. It's making your skull ache.]
    You pull back.
    If you had temples they'd be pounding.
    -> bone_cell_after_loot

=== bone_cell_wait ===
You sit with your back against the wall and do nothing.
Nothing is safer than movement.

Minutes pass—or something like minutes.

The blue glow behind the door brightens.
The air changes.

You hear a scuttle in the cracks.
Something small.
Hungry.

The dungeon is awake.
And it knows you're new.

-> bone_cell_after_loot

=== bone_cell_after_loot ===
Your cell is no longer empty.
You have rags.
Maybe a weapon.
Maybe a pattern in your mind.

The door remains.
Sealed.
Waiting.

Then you hear it:
a scrape on metal, slow and deliberate, like a blade being tested.

Someone is outside.

The blue glow flickers.
The cracks in the door widen by a hair.

SYSTEM: INTAKE TRIAL INITIATED.

* [Brace yourself by the door.]
    -> bone_cell_trial
* [Hide in the shadows.]
    You press into the corner, rags damp against bone.
    -> bone_cell_trial
* [Try the door again, harder.]
    You slam your shoulder into it.
    The impact rattles your bones.
    The door does not open.
    -> bone_cell_trial

=== bone_cell_trial ===
The door unseals with a sound like wet stone grinding teeth.

It opens only a handspan.
Just enough for the dungeon to look at you.

Something squeezes into the gap.

A goblin—if that word still means anything.
This one is thin and slick, skin like old bruises, eyes too bright.
It wears a collar of bone chips that clatter softly when it breathes.

In one hand: a hook.
In the other: nothing.
Because it doesn't need more.

It sees you.
Its grin widens.

The goblin speaks in a language you don't know, but you understand the meaning anyway:
fresh.

SYSTEM: HOSTILE ENTITY DETECTED. RECOMMENDATION: SURVIVE.

* [Fight.]
    #FIGHT goblin
    -> bone_cell_fight_result
* [Attempt to flee past it.]
    You throw yourself at the gap.
    -> bone_cell_flee_attempt
* [Pretend to be dead.]
    You go limp, bones slack, skull angled like a discarded mask.
    -> bone_cell_play_dead

=== bone_cell_flee_attempt ===
You lunge for the door.
The goblin snaps its hook toward you.

If you have a weapon, you might deflect it.
If you don't, you will learn what pain means without nerves.

* [Push through anyway.]
    #STAT agility + 1
    You force your way into the hall.
    The goblin screeches behind you.
    You don't look back.
    -> ossuary_hall_first_steps
* [Abort. Fight instead.]
    You pull back, bones clacking.
    #FIGHT goblin
    -> bone_cell_fight_result

=== bone_cell_play_dead ===
You still yourself.
You let your skull tilt.
You become a prop.

The goblin creeps closer.
It clicks its tongue.
It pokes you with the hook.

No reaction.

It mutters, annoyed, and reaches for your rags.

* [Spring the trap.]
    You move at the last second.
    #STAT agility + 1
    #FIGHT goblin
    -> bone_cell_fight_result
* [Let it take something. Survive.]
    It steals whatever it can grab.
    Its fingers brush bone and recoil like it doesn't like the texture.
    It backs away, unconvinced but not interested enough.
    You remain still until the sound of its footsteps fades.
    ~ ep += 1
    -> ossuary_hall_first_steps

=== bone_cell_fight_result ===
{ fight_outcome:
- "win":
    The goblin collapses with a hiss, like air escaping a bad idea.
    Its collar spills bone chips across the floor.

    You don't feel triumphant.
    You feel hungry in a way you can't name.

    SYSTEM: SURVIVAL EVENT RECORDED.
    SYSTEM: EVOLUTION POINTS +1.

    ~ ep += 1
    ~ vermin_line += 1

    You rummage its body with quick, shaking hands.
    You find a chipped vial with a red smear inside.

    #ITEM add c_potion 1

    -> ossuary_hall_first_steps
- "lose":
    The goblin's hook finds purchase.
    The world becomes fragments.

    Darkness.
    Reset.

    SYSTEM: SUBJECT FAILED INTAKE TRIAL.
    SYSTEM: RECYCLE? (PENDING)

    -> END
- "flee":
    You slip past the goblin with a desperate lunge.
    It shrieks, but the hall swallows the sound.

    SYSTEM: AVOIDANCE RECORDED.
    SYSTEM: EVOLUTION POINTS +1.

    ~ ep += 1
    -> ossuary_hall_first_steps
- else:
    The encounter ends without conclusion.
    The dungeon does not like ambiguity.
    -> ossuary_hall_first_steps
}

=== ossuary_hall_first_steps ===
You stand outside the Bone Cell.

The corridor is narrow and ribbed, stone carved into arches that look like someone tried to build a cathedral using anatomy.
Blue fire burns in sconces that have no fuel.
The air tastes like dust and old prayers.

Far down the corridor, something moves.
Not toward you.
Across your path.
Listening.

SYSTEM: ZONE UNLOCKED. OSSUARY HALLS.

You look back at your cell.
The door has already begun to seal again.

Whatever you were before is behind it.

* [Step into the halls.]
    The dungeon breathes in.
    You breathe nothing back.
    -> END
