LIST items = umbrella, jacket, hat, kite, ball, sandwiches
VAR inventory = ()
VAR packed = 0
VAR believe_knee = false
VAR special = false
VAR helped = false

-> kitchen

=== kitchen ===

The Picnic #title
It is Saturday morning.
Mia is at her grandpa's house.
Grandpa Leo is seventy years old, but he has a lot of energy.
He loves cooking, music, and long walks.
His dog, Toby, loves long walks too.
And food. Toby loves food very much.
$collect picnic-kitchen.jpg

@leo Mia! Today is a perfect day for a picnic!
@mia A picnic? Where?
@leo On the hill, of course.
@leo There is a big old tree at the top. You can see the whole town from there.
Mia smiles. She loves the hill.

The radio is on in the kitchen.
@radio Good morning! Here is the weather.
@radio Today it is sunny and warm, with a little wind in the afternoon.
Grandpa touches his knee.
@leo Hmm. The radio says sunny. But my knee says rain.
@mia Your knee?
@leo My knee is never wrong. When my knee hurts, it rains.
Mia looks out of the window.
The sky is blue. There is only one small white cloud.
Who does Mia believe?

* [The radio.]
    @mia Grandpa, the sky is blue. The radio is right!
    @leo We will see...
* [Grandpa's knee.]
    ~ believe_knee = true
    @mia Okay, I believe your knee.
    @leo Thank you! Finally, somebody believes my knee.
-

@leo Now, the most important thing: the sandwiches!
Grandpa pushes his glasses up on his head and opens the fridge.
He takes out bread, cheese, and tomatoes.
Then he takes out a jar of honey and an onion.
@mia Honey and onion?
@leo It is my special sandwich: cheese, honey, and onion. It is delicious, trust me.
What sandwich does Mia want?

* [A cheese and tomato sandwich.]
    @mia Can I have cheese and tomato, please?
    @leo Of course. Simple and good. I make a special one for me.
* [Grandpa's special sandwich.]
    ~ special = true
    @mia Okay... I want to try the special sandwich!
    @leo Wonderful! You are a brave girl.
-

Grandpa makes four sandwiches and puts them in a box.
He puts the box on the kitchen table.
Toby sits next to the table and looks at the box. He doesn't move.
@leo No, Toby. The sandwiches are not for you.
-> packing

=== packing ===

Grandpa gives Mia a small backpack.
@leo I carry the blanket, the juice, and the food.
@leo Your backpack is small, so you can take three things.
On the sofa, there is an umbrella, a warm jacket, a sun hat, a kite, and a ball.

- (pack)
{ packed == 0:
    What does Mia put in her backpack first?
- else:
    What else does Mia take?
}

* [The umbrella.]
    ~ inventory += umbrella
    Mia puts the umbrella in her backpack.
    @leo Good idea. My knee says thank you.
* [The warm jacket.]
    ~ inventory += jacket
    Mia puts the warm jacket in her backpack.
    @mia It can be cold on the hill.
* [The sun hat.]
    ~ inventory += hat
    Mia puts the sun hat in her backpack.
    @leo Yes, the sun is strong on the hill.
* [The kite.]
    ~ inventory += kite
    Mia puts the kite in her backpack.
    @leo Ah, my old kite! It is red and yellow. It flies very well when there is wind.
* [The ball.]
    ~ inventory += ball
    Mia puts the ball in her backpack.
    Toby sees the ball and jumps with joy.
-
~ packed++
{ packed < 3:
    -> pack
}

The backpack is full.
@leo Are we ready? Let's go!

* [Check the kitchen one more time.]
    Mia looks around the kitchen.
    The blanket is in Grandpa's bag. The juice is in the bag. The apples are in the bag.
    But the box with the sandwiches is still on the table!
    @mia Grandpa! The sandwiches!
    @leo Oh no! Thank you, Mia. A picnic without sandwiches is just a walk.
    ~ inventory += sandwiches
* [Everything is ready. Let's go!]
    @mia Everything is ready. Let's go!
    Toby looks at the table and barks. But nobody listens to Toby.
-

At the door, Grandpa stops.
@leo Wait. Where are my glasses?
He looks in his pockets. He looks in the bag. He looks under the sofa.
Where are Grandpa's glasses?

* [In the fridge. #fail]
* [On his head. #ok]
* [In the backpack. #fail]
-

Mia laughs.
@mia Grandpa, your glasses are on your head!
@leo Ha! Every time!
-> paths

=== paths ===

They leave the house. Toby runs in front of them.
At the end of the street, there are two paths to the hill.
The forest path is short, but it is very steep.
The river path is long, but it is flat and pretty.
@leo Which path do we take, Mia? My legs are ready for anything.
@leo Well... almost anything.

* [The forest path. It is short.] -> forest
* [The river path. It is pretty.] -> river

=== forest ===

The forest is cool and quiet.
Tall trees are all around them, and birds sing in the branches.
The path goes up, and up, and up.
After ten minutes, Grandpa stops. His face is red.
@leo Short... but... steep!
There is a wooden bench next to the path.

* [Take a break on the bench.]
    Mia and Grandpa sit on the bench. Grandpa drinks some water.
    @leo I am hungry already. Do you remember my special sandwich?
    What is in Grandpa's special sandwich?
    ** [Cheese, tomato, and onion. #fail]
    ** [Cheese, honey, and onion. #ok]
    ** [Honey, banana, and cheese. #fail]
    --
    @leo Yes! Cheese, honey, and onion. The best sandwich in the world.
    A squirrel comes down from a tree. It looks at Grandpa's bag.
    @leo Sorry, my friend. No sandwiches for squirrels.
    Then Toby sees the squirrel.
    Toby runs! The squirrel runs up the tree.
    Toby sits under the tree and waits. And waits. And waits.
    $collect picnic-squirrel.jpg
    @mia Toby, the squirrel lives there. It is not coming down.
* [Keep walking. Grandpa can do it!]
    @mia Come on, Grandpa! You can do it!
    @leo Of course I can! I am only seventy!
    Grandpa walks slowly, but he doesn't stop. Mia holds his hand.
    Suddenly, Mia stops. Between the trees, there is a deer.
    It looks at them for a moment. Nobody moves. Not even Toby.
    $collect picnic-deer.jpg
    Then the deer turns and runs away into the forest.
    @mia Grandpa, did you see that?
    @leo I did. That is why I love this path.
-

Finally, the trees end. They are at the top of the hill.
-> hill

=== river ===

The river path is long and flat.
The water is clear, and the sun shines on it.
Toby drinks from the river.
On the water, there is a mother duck with her ducklings.
One, two, three, four, five ducklings!
They swim in a line behind their mother.
$collect picnic-ducks.jpg
@mia They are so cute!
@leo Look at the last one. It is always late. Like me!
How many ducklings are there?

* [Three. #fail]
* [Five. #ok]
* [Seven. #fail]
-

Yes, there are five ducklings.

A little further, a girl is crying next to the river. Her dad is with her.
A red ball is in the water, near the grass. Slowly, the river takes it away.
The dad tries to get the ball with a stick, but the stick is too short.
@lina My ball! My ball!

* [Help them.]
    ~ helped = true
    @mia Wait! I can help!
    { inventory ? umbrella:
        Mia takes the umbrella out of her backpack.
        She uses the handle like a hook and pulls the ball out of the water.
        @leo Very clever! An umbrella is useful when it is sunny too.
    - else:
        @mia Toby! Get the ball!
        Toby jumps into the river. Splash!
        He swims to the ball and brings it back in his mouth.
        Then he shakes himself. Now everybody is wet.
    }
    The girl stops crying. She laughs.
    @lina Thank you! My name is Lina.
    @dad Thank you so much! We are going to the hill too. Maybe we see you there!
* [Keep walking. The dad can do it.]
    Mia and Grandpa walk on.
    Behind them, the dad takes off his shoes and walks into the river.
    @dad Ahh! Cold! Cold, cold, cold!
    He gets the ball. The girl laughs and claps.
    @dad Here you are, Lina. Your ball. And my very cold feet.
    @leo Poor man. The river is very cold in spring.
-

The path goes slowly up, and finally they are at the top of the hill.
-> hill

=== hill ===

At the top of the hill, there is the big old tree.
The grass is green and soft.
Mia can see the whole town: the houses, the school, the river, and the forest.
Grandpa puts the blanket under the tree.
@leo Lunch time!
{ inventory ? sandwiches:
    -> lunch
- else:
    -> no_lunch
}

= lunch

Grandpa takes the box out of his bag.
@leo Sandwiches for everybody! Well, not for Toby.
{ special:
    -> special_sandwich
- else:
    -> normal_sandwich
}

= special_sandwich

Mia takes a big bite of her special sandwich.
Cheese, honey, and onion...
She thinks for a moment. Grandpa watches her.
@mia Grandpa... this is really good!
@leo I told you! Nobody believes me. Not about my knee, not about my sandwiches.
-> rain

= normal_sandwich

Mia eats her cheese and tomato sandwich. It is simple and very good.
Grandpa eats his special sandwich with a big smile.
@leo Do you want to try a little bit?

* [Yes, a little bit.]
    Mia takes a small bite.
    @mia Hmm... it is strange. But it is good!
    @leo Next time, you have a special sandwich too.
* [No, thank you!]
    @mia No, thank you!
    @leo More for me!
-
-> rain

= no_lunch

Grandpa looks in his bag. He looks again.
@leo Mia... where are the sandwiches?
They look in the bag together.
There is a bottle of juice and three apples. No sandwiches.
Mia remembers the box on the kitchen table. And Toby, barking next to it.
@mia Toby knew! He wanted to tell us!
@leo Toby, why didn't you say something?
Toby looks at Grandpa and wags his tail.

{ river:
    Then they hear a voice.
    @lina Hello! Hello!
    It is Lina, the girl from the river, with her dad.
    @dad Can we sit with you? The view here is the best.
    @leo Of course! But I am sorry, we only have apples. Our sandwiches are at home.
    @dad No problem! My wife always makes too much food.
    He opens a big bag: bread, cheese, eggs, fruit, and a chocolate cake.
    { helped:
        @dad Please, take some. You helped Lina.
    - else:
        @dad Please, take some. There is a lot.
    }
    Everybody eats together. Even Toby gets a little piece of bread.
- else:
    @leo Well... we have apples and juice.
    Mia, Grandpa, and Toby sit on the blanket and eat the apples.
    It is a small lunch, but the view is big.
    @leo Next time, you check the kitchen before we leave. Or we listen to Toby.
}
-> rain

= rain

After lunch, the sky changes.
Big grey clouds come from behind the hill.
Grandpa touches his knee.
@leo Here it comes!
The first drops of rain fall on the blanket.
{ believe_knee:
    @mia Your knee is right, Grandpa!
    @leo Of course it is. My knee is never wrong.
- else:
    @mia But the radio said sunny!
    @leo The radio doesn't have a knee.
}
{ inventory ? umbrella:
    Mia opens the umbrella. It is big enough for two people. And a dog, almost.
}
{ inventory ? jacket:
    Mia puts on her warm jacket.
}
{ inventory !? umbrella:
    They sit close to the tree trunk. The big branches stop most of the rain.
}
It rains and rains.
@leo We can go home now, or we can wait. Maybe the rain stops soon.

* [Wait under the tree.] -> stay
* [Go home.] -> home

=== stay ===

{ (inventory ? umbrella) || (inventory ? jacket):
    Mia is warm and dry. She listens to the rain. It is a nice sound.
- else:
    Mia is a little wet and a little cold. She sits close to Grandpa.
    Grandpa gives her his scarf.
}
After fifteen minutes, the rain stops.
The clouds go away, and the sun comes back.
Then Mia sees something in the sky.
@mia Grandpa, look! A rainbow!
A big rainbow is over the town, from the river to the forest.
$collect picnic-rainbow.jpg
@leo You see? Rain is not so bad.

Now the sun is hot again, and there is a nice wind.
{ inventory ? hat:
    Mia takes out the sun hat. Grandpa takes it and puts it on his head.
    It is much too small for him. Mia laughs and laughs.
    @leo What? I look very good.
}
{ inventory ? ball:
    Mia throws the ball for Toby. Toby runs, jumps, and rolls in the wet grass.
    Soon Toby is very happy and very dirty.
}
{ inventory ? kite:
    -> fly_kite
- else:
    -> sunset
}

= fly_kite

@leo And now there is wind. Perfect for my old kite!
Mia takes the kite out of her backpack.
Grandpa holds the kite, and Mia runs with the string.
The kite goes up, up, up into the blue sky.
$collect picnic-kite.jpg
{ river:
    { not hill.no_lunch:
        Lina and her dad are on the hill too, under another tree.
    }
    Lina comes and watches with big eyes.
    @lina Can I try?
    @mia Of course! Hold the string like this.
    Lina flies the kite. She laughs all the time.
}
@leo Look at it! It is the most beautiful kite in the sky.
@mia Grandpa, it is the only kite in the sky.
@leo Then it is easy to be the most beautiful!
-> sunset

= sunset

In the evening, the sky is orange and pink.
Mia, Grandpa, and Toby walk home slowly.
Everybody is tired and happy.
@mia Grandpa, this is the best picnic of the year.
@leo The year? This is the best picnic of my life!
{ river:
    @leo Next time, we take the forest path. I want to see if my legs are still young.
- else:
    @leo Next time, we take the river path. There are ducks there!
}
-> END

=== home ===

@leo Quick, Mia! Let's go!
Grandpa takes the blanket, and they walk down the hill as fast as they can.
Toby runs in front of them. He loves the rain.
{ (inventory ? umbrella) || (inventory ? jacket):
    At home, Grandpa is very wet, but Mia is almost dry.
- else:
    At home, everybody is very wet. Toby shakes himself in the kitchen.
    @leo No, Toby! Not in the kitchen!
}
Grandpa makes hot chocolate.
Mia puts the blanket on the living room floor.
@mia Grandpa, we can have the picnic here!
They sit on the blanket with their hot chocolate.
{ inventory ? sandwiches:
    They eat the last two sandwiches.
- else:
    The sandwiches are still on the kitchen table. They eat them on the living room floor.
    @leo You see? The sandwiches didn't want to go out in the rain.
}
Toby sleeps next to them.
$collect picnic-home.jpg
Twenty minutes later, Mia looks out of the window.
The sun is back, and there is a rainbow over the hill.
@leo Of course. Now it is sunny.
@mia Can we go again next Saturday?
@leo Yes! And next Saturday, my knee says sun.
-> END
