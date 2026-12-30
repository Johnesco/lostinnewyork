// Lost in New York - Interactive Story
// Trying to find your friends somewhere in downtown Manhattan

VAR phone_battery = 12
VAR checked_texts = false
VAR asked_stranger = false

-> downtown

=== downtown ===
You're standing on the corner of Broadway and Canal, drowning in a river of people who all seem to know exactly where they're going. You do not.

Your phone buzzes — {phone_battery}% battery. The group chat has been firing off messages all afternoon, but the last useful ones were:

    "meet us at the place near the thing"
    "you know, by the subway? the good one"
    "just ask for Danny"

That was forty minutes ago. Since then: silence.

The March wind cuts between the buildings and straight through your jacket. Somewhere in this city, your friends are having a great time without you.

+ [Scroll back through the group chat] -> check_texts
+ [Look around for landmarks] -> look_around
+ [Ask a stranger for help] -> ask_stranger
+ [Just pick a direction and walk] -> pick_direction

=== check_texts ===
~ checked_texts = true
~ drain(3)
You shield the screen from the glare and scroll up through the chat. Battery drops to {phone_battery}%.

Between a string of memes and someone's hot take about pizza, you find a few more clues:

    "the place with the red awning"
    "no wait it's more like maroon"
    "it's on a street that starts with M maybe?? or W"
    "lol Danny says hi"

Who is Danny? You've never heard of a Danny in your life.

Still — red (or maroon) awning. Street starting with M or W. That's... something.

+ [Look around for a red awning] -> look_around
+ [Search the map app before your phone dies] -> search_map
+ [Call someone in the group] -> call_friend

=== look_around ===
You scan the streetscape. In every direction: awnings. Green ones, blue ones, black ones. A faded orange one that might have been red in 2003.

{checked_texts:
    A street starting with M or W. You drift east along Canal, reading the signs at each corner: Lafayette. Centre. Baxter. Mulberry.

    M. And there, half a block south: a deep maroon awning over a narrow doorway. No name you can make out from here. Just a maroon awning and a faint thump of bass from inside.
    + [Head for the maroon awning] -> maroon_awning
    + [That's too sketchy — search the map instead] -> search_map
- else:
    None of them mean anything to you. This is Manhattan — every block has forty awnings and none of them are labeled "your friends are in here."

    A taxi honks. A man carrying an improbable number of shopping bags clips your shoulder without slowing down.

    + [Check the group chat for more clues] -> check_texts
    + [Just pick a direction and walk] -> pick_direction
    + [Ask a stranger for help] -> ask_stranger
}

=== ask_stranger ===
~ asked_stranger = true
You stop a woman in a long coat who looks like she might be a local.

"Excuse me, do you know a place around here with a red awning? Someone named Danny?"

She barely breaks stride. "Danny? Danny's? Yeah — Mulberry. Few blocks east, then half a block south. The maroon door." She's already gone.

{phone_battery > 2:
    + [Head to Mulberry Street] -> maroon_awning
    + [Text the group that you're coming] -> text_group
- else:
    Your phone is dead, so there's no texting ahead. Just go.
    + [Head to Mulberry Street] -> maroon_awning
}

=== search_map ===
~ drain(4)
You open Maps. The little blue dot spins, trying to find you among the canyon of buildings. Battery: {phone_battery}%.

{phone_battery > 0:
    The GPS locks in just long enough to show Mulberry Street a few blocks east along Canal. There's a cluster of restaurants and bars, but nothing called "Danny's" or "The Place Near The Thing."

    Your screen dims — low power mode kicks in.

    + [Head toward Mulberry Street] -> maroon_awning
    + [Call someone before your phone dies] -> call_friend
- else:
    The screen flickers and goes black. Your phone is dead.

    You're alone in downtown Manhattan with no map, no contacts, and Jess's voice in your head saying "east" and "Mulberry."

    + [Head east and hope for the best] -> maroon_awning
    + [Ask a stranger where Mulberry is] -> ask_stranger
    + [Give up and find food on your own] -> give_up
}

=== call_friend ===
~ drain(5)
{phone_battery > 0:
    You call Jess. It rings four times, then she picks up — you can hear laughter and music behind her.

    "WHERE ARE YOU? We're at Danny's!"
    "I don't know what Danny's is!"
    "It's on Mulberry! The maroon — wait, are you on Canal? Go east till you hit Mulberry, then south, you'll see it. Hurry up, Marcos is doing karaoke."

    She hangs up. Battery: {phone_battery}%. At least now you know. East. Which way is east, exactly?

    + [Trust your gut and head for Mulberry Street] -> maroon_awning
    + [Check the map to be sure] -> search_map
- else:
    You hear half a ring, then silence. The screen goes black. Dead.

    But you caught Jess's voice for half a second — and behind it, the unmistakable sound of very bad karaoke. They're close. The map said Mulberry, a few blocks east. Has to be.

    + [Head east toward Mulberry Street] -> maroon_awning
}

=== text_group ===
~ drain(2)
You fire off a text: "omw - mulberry right?"

Three dots appear. Then: "YES HURRY danny says he's saving you a seat"

Who IS Danny??

Battery: {phone_battery}%.

+ [Head to Mulberry Street] -> maroon_awning

=== pick_direction ===
You pick east, because east feels right. Or maybe because the wind is coming from the west and you're freezing.

A few blocks later, on a whim, you turn south onto a quieter street. The sign on the corner says Mulberry. The chaos of Canal fades behind you. Here the buildings are shorter, the storefronts smaller. Old Italian bakeries next to new bubble tea shops.

Half a block down, a small hand-lettered card in a window reads: "Danny's — No Sign Needed." Above it, a maroon awning.

You stop. This can't be that easy. Can it?

+ [Go inside] -> maroon_awning

=== maroon_awning ===
You push through the heavy wooden door under the maroon awning.

Inside: warm light, exposed brick, a long bar, and a sound system playing something between jazz and hip-hop. The place is packed but not suffocating. It smells like garlic and old wood.

And there — in the back corner, crammed around a table that's too small for them — are your friends. Jess waves frantically. Marcos is holding a karaoke mic like a weapon. Someone you don't recognize is pouring drinks.

"FINALLY!" Jess shouts over the music.

{
- asked_stranger:
    "A woman on the street told me about this place," you say, dropping into the empty chair. "How does everyone know Danny's except me?"
- checked_texts:
    "Your directions were terrible," you say, dropping into the empty chair. "A street that starts with M or W?"
- else:
    "I literally just walked in a random direction and ended up here," you say, dropping into the empty chair.
}

The stranger pouring drinks leans over and extends a hand. "I'm Danny. Welcome. First drink's on me — you look like you've earned it."

So that's Danny.

+ [Sit down and order something warm] -> the_end
+ ["How does everyone know you except me?"] -> ask_danny

=== ask_danny ===
Danny grins. "Everyone knows me. I'm the bartender. And the owner. And the guy who fixes the radiator. You're the last of the group — Jess wouldn't shut up about you."

"She said you'd get lost."

"She was right."

Danny slides a drink across the table. Something amber and warm. "On the house. Anyone who can find this place without a sign deserves a free one."

+ [Take the drink and settle in] -> the_end

=== give_up ===
You find a small dumpling shop on the corner and slide into a window seat alone. The dumplings are perfect — crispy on the bottom, soup inside.

Your phone is dead. Your friends are somewhere. But honestly? This is fine. The city hums around you, warm broth steams up the window, and for the first time all day, you stop rushing.

Maybe they'll find you instead.

-> END

=== the_end ===
The evening unfolds the way good evenings do — slowly and then all at once. Marcos butchers three songs. Jess tells the story of how you once got lost in a mall parking lot for forty-five minutes. Danny keeps the drinks coming and laughs at everything.

Outside, the city roars on without you. But in here, under the maroon awning on Mulberry Street, you've finally arrived.

-> END

=== function drain(amount) ===
~ phone_battery = phone_battery - amount
{ phone_battery < 0:
    ~ phone_battery = 0
}
