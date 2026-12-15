Lost & Found #title

VAR found_pages = 0
VAR janitor_clue = false

-> START

=== START ===
You arrive at school with your backpack on your shoulder.
The morning bell will ring soon.

You reach into your bag.
Then you stop.
Your red notebook with a banana sticker is gone!

Your homework is in that notebook.
The teacher asked everyone to bring homework today.

Anna, your best friend, sees your wide eyes.
@anna Whoa! You look like you saw a ghost.

@you My notebook is gone. All my homework is in there!

Anna raises one eyebrow.
@anna Stay calm, detective. Every mystery begins with something missing.

She walks in a small circle.
@anna Step one: look at the scene.
@anna Step two: ask questions.
@anna Step three: follow the clues.

You are nervous, but you smile. Anna always makes you laugh.

@anna We can solve this together. Where should we start?

+ [Go to the library.] -> LIBRARY
+ [Go to the hallway.] -> HALLWAY
+ [Search around the classroom.] -> CLASSROOM_SEARCH

=== CLASSROOM_SEARCH ===
You look around the classroom. The teacher has not arrived yet.
Students are talking, throwing paper planes, and eating snacks.

@anna Good idea, detective. Always start where it happened.

+ [Peek inside the teacher's desk.] -> TEACHER_DESK
+ [Check the lost-and-found box.] -> LOST_FOUND_BOX
+ [Ask a classmate nearby.] -> CLASSROOM_CLASSMATE

=== TEACHER_DESK ===
You pull the teacher's desk drawer.
It opens with a squeak. Papers, chalk, and... a notebook!

Your heart jumps. But it is orange, not red.

@anna Detective note: wrong color.

You put the orange notebook back. At least you tried.
-> HALLWAY

=== LOST_FOUND_BOX ===
At the back of the room, there is a dusty lost-and-found box.
You dig through scarves, socks, a broken calculator, and an old lunchbox.
At the bottom, you find a page with your handwriting!

@anna Nice! One clue found.
@anna You are getting good at this.
~ found_pages += 1
$collect lost-classroom-page.jpg

You put the page in your pocket and head out.
-> HALLWAY

=== CLASSROOM_CLASSMATE ===
You lean toward a classmate who is drawing in his notebook.
@you Hey, have you seen a red notebook with a banana sticker?

@student2 Sure. Here it is.

You open it. Inside are silly banana drawings, some with sunglasses, others with mustaches.

Anna laughs so hard she nearly falls over.
@anna It is the Banana Gang! Case closed!

@student2 Gotcha! That is my art project.

A prank, but at least it makes you smile.
-> HALLWAY

=== LIBRARY ===
You push open the library doors.
The room smells of paper and dust.

The librarian looks at you over her glasses and puts a finger on her lips.
@librarian Shh! This is a quiet place.

Anna whispers.
@anna Detectives must work in silence... unless they find something big.

+ [Ask the librarian.] -> LIB_LIBRARIAN
+ [Search between the shelves.] -> LIB_SHELVES
+ [Check the reading tables.] -> LIB_TABLES
+ [Talk to the classmate in the corner.] -> LIB_CLASSMATE

=== LIB_LIBRARIAN ===
You explain about your missing notebook.
The librarian leans closer.

@librarian Hmm... I saw a red notebook with a banana sticker.
@librarian Pages were falling out everywhere.

She opens a drawer and gives you a loose page.
@librarian This fell on the floor when the janitor walked by.

Anna gasps.
@anna The janitor! He is everywhere.
~ found_pages += 1
~ janitor_clue = true
$collect lost-library-page.jpg

@librarian He is always putting papers on the notice boards.

You put the page away and nod.
-> LIBRARY_EXIT

=== LIB_SHELVES ===
The shelves are tall, and the books are packed tightly together.
As you search, a heavy dictionary falls to the floor.

Something flutters out. It is a page with your handwriting!

@anna Detective success! Even the dictionary was hiding your homework!
~ found_pages += 1

You put it away.
+ [Keep searching around the shelves.] -> LIB_EXPLORE
+ [Show it to the librarian.] -> LIB_LIBRARIAN

=== LIB_EXPLORE ===
You walk deeper between the shelves. It is very quiet.
On one shelf there is a big book: "The World of Fruit Stickers".
A note inside says: "Please return to the janitor."

Anna whispers.
@anna The janitor collects stickers? And your notebook has a banana sticker...
@anna Our suspect is the Banana Sticker Thief!
~ janitor_clue = true

You grin and shake your head.
+ [Check the reading tables.] -> LIB_TABLES
+ [Leave the library.] -> LIBRARY_EXIT

=== LIB_TABLES ===
The reading tables are covered with notebooks, pens, and homework.
You look under a chair and find a page from your notebook.

@anna Your pages are all over the school!
~ found_pages += 1

You fold the page and look toward the exit.
-> LIBRARY_EXIT

=== LIB_CLASSMATE ===
In the far corner, a classmate pretends to read, but he watches everyone.
@you Hey, did you see a red notebook with a banana sticker?
@student3 Maybe. I see a lot of things.

Anna crosses her arms.
@anna Come on. Just tell us.

@student3 Fine. I saw the janitor carrying something like that.
@student3 He was going to the cafeteria.

@anna The janitor! Interesting...
~ janitor_clue = true

You thank them and leave.
-> LIBRARY_EXIT

=== LIBRARY_EXIT ===
+ {not CAFETERIA} [Leave for the cafeteria.] -> CAFETERIA
+ [Go back to the hallway.] -> HALLWAY

=== CAFETERIA ===
The cafeteria is full of noise.
Trays clatter, students laugh, and the smell of soup mixes with warm bread.

Anna takes a deep breath.
@anna Detective rule number one: never work on an empty stomach.
@anna But fine, we can eat later!

You look around. A notebook could be hiding anywhere.

+ [Search between the tables.] -> CAF_TABLES
+ [Peek into the kitchen.] -> CAF_COOK
+ [Check the notice board on the wall.] -> NOTICE_BOARD
+ [Listen to the students by the wall.] -> CAF_GOSSIP

=== CAF_TABLES ===
You move between the tables, careful not to trip over bags.
Suddenly, orange juice spills across the floor!

A student bumps into you, his tray shaking.
@student1 Oh no! Sorry!

Anna helps you up.
@anna Detective down! But wait, what is that on your shoe?

You peel it off. It is a juice-stained page from your notebook.

@anna Gross, but useful! Evidence found!
~ found_pages += 1
$collect lost-cafeteria-page.jpg

+ [Keep searching around the tables.] -> CAF_PRANK
+ [Go to the kitchen.] -> CAF_COOK

=== CAF_PRANK ===
As you clean your shoe, another student waves you over.
@student2 Looking for a red notebook? I have it.

He hands you a notebook. You open it. It is full of banana superheroes!

Anna laughs out loud.
@anna Banana superheroes? This school really loves bananas!

You sigh and hand it back.
@student2 Sorry, I could not resist a joke.
-> CAF_EXPLORE

=== CAF_EXPLORE ===
Anna looks at you.
@anna Okay, detective. We found a page, we got tricked, and I am still hungry. What now?

+ [Go to the kitchen.] -> CAF_COOK
+ [Listen to the students by the wall.] -> CAF_GOSSIP
+ [Leave for the hallway.] -> HALLWAY

=== CAF_COOK ===
You peek through the swinging doors into the kitchen.
A cook stirs a big pot of soup.

@cook Students again? This is a kitchen, not a playground!
* @you Sorry! We are looking for a red notebook.
* @you Sorry, we will leave!
    -> HALLWAY
-

The cook sighs.
@cook Red cover, banana sticker?
@cook Yes, the janitor dropped it here earlier. Pages everywhere!
~ janitor_clue = true

He points to a corner, where a page lies under a box.
You grab it.
~ found_pages += 1

Anna waves it like a trophy.
@anna Case progress! We are getting close.

@cook Tell that janitor to keep his things out of my kitchen, or next time it goes in the soup!

You smile awkwardly and step back.
-> HALLWAY

=== CAF_GOSSIP ===
Near the wall, three students whisper together.
@student1 I heard the janitor collects stickers. He even puts them on notebooks!
@student2 Yes, I saw him with a red one. He went toward the hallway.
@student3 Weird guy. He is always reading to himself.

Anna leans close.
@anna Then it is clear. The janitor is our Banana Sticker Thief!
~ janitor_clue = true

-> HALLWAY

=== NOTICE_BOARD ===
You stop at the notice board in the cafeteria.
Posters cover the wall: sports tryouts, art club, and a "Lost Sock" sign.

Anna squints.
@anna Wait, what is that behind the paper?

You lift a flyer. Behind it is another page from your notebook.
It has a note on it: "Found in the cafeteria. The janitor."

@anna The janitor puts everything he finds on the notice boards!
~ found_pages += 1
~ janitor_clue = true

-> HALLWAY

=== HALLWAY ===
{
- HALLWAY == 1:
    The hallway is loud. Lockers close, shoes squeak, and students hurry past.
    Anna nudges you.
    @anna Remember, detective, hallways hide secrets too.
- else:
    You are back in the hallway.
}
{janitor_clue:
    @anna The janitor's room is at the end of the hall.
}
@anna Where do we go now?

* [Speak with a teacher passing by.] -> HALLWAY_TEACHER
* [Check the notice board.] -> NOTICE_BOARD2
+ {not LIBRARY} [Go to the library.] -> LIBRARY
+ {not CAFETERIA} [Go to the cafeteria.] -> CAFETERIA
+ {janitor_clue} [Go to the janitor's room.] -> JANITOR_ROOM

=== HALLWAY_TEACHER ===
As you walk down the hall, a teacher stops you.
@teacher Where are you two going in such a hurry?

@you We are on a detective mission.
Anna jumps in.
@anna A very important one. A missing notebook and a sticker mystery!

The teacher raises an eyebrow.
@teacher The janitor gave me this page this morning. Maybe it is yours.

He hands you a page.
~ found_pages += 1
~ janitor_clue = true

Anna bows like she is in a play.
@anna Thank you! Justice will be done!

The teacher sighs and walks away.
-> HALLWAY

=== NOTICE_BOARD2 ===
You stop by the hallway notice board.
Posters for the school play move in the breeze.

Anna points at a page under a flyer.
@anna Look! Is that yours?

You lift the flyer. It is a page from your notebook.
It has a note on it: "Found in the hallway. The janitor."

@anna The janitor again!
~ found_pages += 1
~ janitor_clue = true

-> HALLWAY

=== JANITOR_ROOM ===
You reach the janitor's room. The door is half open.
The room smells like soap. The wall is covered with fruit stickers.

Your red notebook is on the desk. Its banana sticker shines under a light.

The janitor sees you.
@janitor What are you kids doing here? This is no place for students.

Anna points at the notebook.
@anna That notebook is ours! Why do you have it?

The janitor frowns and leans back in his chair.
@janitor Calm down. I was keeping it safe. That is all.

+ [Accuse him directly.] -> JANITOR_DIRECT
+ [Ask politely for the notebook.] -> JANITOR_POLITE
+ [Offer a trade.] -> JANITOR_BRIBE

=== JANITOR_DIRECT ===
You cross your arms.
@you You took my notebook!

The janitor closes the notebook and stands up.
@janitor Took it? No. It was falling apart. Pages were dropping everywhere.
@janitor I was only trying to protect it.

Anna narrows her eyes.
@anna And what about all these stickers?

The janitor sighs.
@janitor They are part of my collection. I like things simple, bright, and cheerful.
@janitor They help me when my work is hard.

Anna's frown softens a little, but she whispers:
@anna Still weird.

-> JANITOR_CONFESSION

=== JANITOR_POLITE ===
You step forward carefully.
@you Please, sir. That notebook belongs to me. Could we have it back?

The janitor taps the cover.
@janitor It has been lying around the school all day. I just wanted to keep it safe.

He slowly slides it toward you.
@janitor But do not laugh at my stickers. They matter to me.

Anna nods.
@anna We will not laugh. But we searched the whole school for it!

The janitor sighs.
-> JANITOR_CONFESSION

=== JANITOR_BRIBE ===
You take a shiny pen out of your pocket.
@you What if we trade? This pen for the notebook.

The janitor chuckles.
@janitor Kids these days... always trading things.
@janitor Fine. Take the notebook. But the stickers stay with me.

Anna smirks.
@anna One pen for one notebook. Good deal, detective!

-> JANITOR_CONFESSION

=== JANITOR_CONFESSION ===
The janitor rubs his forehead and sits down.

@janitor I was not trying to steal it.
@janitor I found it this morning. I wanted to read it a little.
@janitor I practice my reading with the sentences in your notebook.
@janitor I do not have time for classes. But reading helps.

Anna tilts her head. She looks softer now.
@anna So you are like a secret student?

The janitor nods, embarrassed.
@janitor Maybe. But I should not have kept it.
@janitor I just did not want anyone to laugh at me.

You look at Anna, then at him.
@you We are not laughing. But this notebook is important.
@you I need it.

The janitor pushes a page toward you.
@janitor Take it. It is the last page I have. Others are still out there.

Anna grins.
@anna One more page! Time to count the evidence.
~ found_pages += 1

The janitor chuckles quietly.
@janitor You two are sharper than I thought.

* [Go back to class.] -> ENDINGS
* {found_pages < 4} [Check the schoolyard first.] -> SCHOOLYARD_OPTION

=== SCHOOLYARD_OPTION ===
On the way back from the janitor's room, Anna pulls your sleeve.
@anna Wait, detective! What if the trail continues outside?
@anna A true investigator checks everywhere.

You hesitate, but curiosity wins. You go outside.

The fresh air smells of grass. A soccer ball rolls past.
Near the fence, something moves in the wind.

@anna Could it be... another page?

You pull a page off the fence. The wind carried it all the way out here!
@anna The last clue!
~ found_pages += 1

The bell rings. You and Anna go back inside.
-> ENDINGS

=== ENDINGS ===
You finally have your notebook. The bell rings.

Anna leans close, eyes sparkling.
@anna Well, detective... how did we do?

{
- found_pages <= 1:
    You flip through the notebook. Many pages are still missing.
    Your homework is not there.
    @anna Oh no! At least we are on time for class.
    @you Next time, I will keep my notebook in my bag!
- found_pages <= 3:
    Some pages are still missing, but your homework is there.
    @you Good work today. Maybe we can find the rest tomorrow.
- else:
    You put all the pages back into the notebook. It is complete!
    Anna grins and raises the notebook high.
    @anna Case closed! Detective agency officially open!
    You both laugh. Some students look at you.
    $collect lost-good-ending.jpg
}
-> EPILOGUE

=== EPILOGUE ===
You hurry to class with Anna at your side.
The case is over for now.
But you cannot help wondering what the next mystery will be.
-> END
