# Dream Giver - what each version added

Dream Giver is a picture adventure in 256 colours, written in QuickBASIC in 1994. You look at a picture of a place,
choose one of five icons, click on things, carry what you find, and walk from picture to picture by a compass.
This page follows it from the oldest file that survives (December 1993) to the last (October 2006)
and lists what each save could do that the one before it could not.

In one paragraph: the oldest piece is the logo that opens the game, from 26 and 27 December 1993. In May 1994 a first
program draws the whole game screen around one picture, with nothing to do on it yet. Over the summer the rooms are
drawn with the room editor, and by 7 October 1994 the game is there: five icons, twelve boxes for things, a compass,
animated pictures, three dreams, saved games, an intro and an ending, and 53 of its 63 room pictures carry earlier
dates. In the next weeks the ending is finished and
hidden under the name of a room file, and the game gets more boxes, an error screen and its last rooms wired up.
On 30 April 1995 the five programs are joined into one, with a hint program added, so that it can be compiled.
The compiled game is dated 21 December 1995, and its main part was built from a save that is not on the discs.
Later saves add comments (1996), two repairs (2004) and a mouse that is always on (2006).

There is a diagram of each feature in `FEATURE-DIAGRAMS.md` (90 diagrams, the same steps as here).

## How this was worked out

- The text of every save in `history/` was read in full and compared with the save before it. The oldest main program
  and the three later ones were read line by line; so were the room files, which hold most of the game.
- The 63 room files were read with a small program that follows the game's own loader, to list every way out,
  every special and every animation cell. The map and the counts on this page come from that.
- The claims were then checked on screen: 12 of the 15 steps were run in DOSBox-X as they are, the BASIC saves under
  QuickBASIC 4.5 and the compiled games by themselves, with keys typed by a script. Step 11 was run as a program built
  here from its sources. Steps 13 and 14 were not run. The pictures on this page come from those runs.
- The compiled game was taken apart as far as its build goes: its five object files survive, and linking them again
  gives the same program byte for byte. That is how it was found that its main part does not come from the source
  beside it (step 12).
- The hint program lists the whole solution, 152 lines. Each was checked against the room files.

Four things to keep in mind:

- A "version" here is a save that happened to survive, not a numbered release. The step numbers are mine.
- Ten programs make up this history. The logo, the intro, the game, the ending and the hints are one game; the others
  are tools. Each step names its file.
- The rooms are data. Most of what a player meets is in the 63 room files and their pictures, not in the program.
  The room files that survive are the last ones: touched until 27 November 1994, four of them in June 1995. No older
  set exists, so the saves of 1994 were run with these later rooms.
- Keys are given as typed. The number pad moves the arrow in every version.

## The line at a glance

| Step | Date | File | Lines | What is new |
|---|---|---|---|---|
| 1 | 26 Dec 1993 | TRYERS.BAS | 58 | a trial with the colour table: a grey tunnel and a red ring |
| 2 | 27 Dec 1993 | JOSERH.BAS | 50 | the logo: three spheres, words that slide in |
| 3 | 18 Mar 1994 | JOSERH.BAS | 56 | the logo timed by sound; Esc and errors leave |
| 4 | 5 May 1994 | RUNNER.BAS | 140 | the game screen around one picture; an arrow that moves |
| 5 | 16 Aug 1994 | LOGO.BAS | 57 | the logo starts the intro |
| 6 | 5 Oct 1994 | INTRO.BAS | 162 | four scenes with a running line of text, then the title |
| 7 | 6 Oct 1994 | END.BAS | 101 | the ending: four panels, last words, a pretend prompt |
| 8 | 7 Oct 1994 | ARUNNER.BAS | 911 | the game |
| 9 | 12 Oct 1994 | CTY18.DAT | 106 | the ending finished, saved under the name of a room file |
| 10 | 21 Nov 1994 | ARUNNER.BAS | 973 | four more boxes, messages in two parts, error screen, the ending reachable |
| 11 | 30 Apr 1995 | ARUNNER, LOGO, INTRO, ENDING, HINT .BAS | 1006, 57, 168, 109, 190 | one program; hints; a pen read as a mouse |
| 12 | 21 Dec 1995 | ARUNNER.EXE | 142,594 bytes | the compiled game; a real mouse |
| 13 | 27 Jul 1996 | ARUNNER.BAS | 1010 | four lines of comment |
| 14 | 4 Oct 2004 | INTRO.BAS, LOGO.BAS | 169, 57 | two repairs |
| 15 | 9 Oct 2006 | ARUNNER.BAS | 992 | the mouse always on; joystick out; a new EXE |

Helpers, between steps 5 and 6: `CREATE2.7` (30 Aug 1994), `BACK3.BAS` (2 Sep), `PREV.BAS` (24 Sep), `SPACER.BAS` (25 Sep),
a small `ARUNNER.BAS` that is not the game (25 Sep), `INTERCOM.BAS` (26 Sep). They are at the end of this page.

The five files of step 11 are also in `src`. All steps are in `history/`.
The Create repository has the same five as `src/v5/DreamGSRC`.

## Which save grew out of which

```
TRYERS.BAS 26 Dec 1993                        colour-table trial
+- JOSERH.BAS 27 Dec 1993                     the logo
   +- JOSERH.BAS 18 Mar 1994
      +- LOGO.BAS 16 Aug 1994                 runs the intro
         +- LOGO.BAS 30 Apr 1995              part of the one program
            +- LOGO.BAS 4 Oct 2004

RUNNER.BAS 5 May 1994                         the screen
+- (saves of the summer of 1994, lost)
   +- ARUNNER.BAS 7 Oct 1994                  the game
      +- ARUNNER.BAS 21 Nov 1994
         +- ARUNNER.BAS 30 Apr 1995           the one program
            |- ARUNNER.BAS 27 Jul 1996        comments only
            +- (a save of 1995, lost)         compiled 21 Dec 1995: ARUNNER.EXE
               +- ARUNNER.BAS 9 Oct 2006      likely; see step 15

INTRO.BAS 5 Oct 1994  ->  30 Apr 1995  ->  4 Oct 2004
END.BAS 6 Oct 1994  ->  CTY18.DAT 12 Oct 1994  ->  ENDING.BAS 30 Apr 1995
HINT.BAS 30 Apr 1995

CREATE3.BAS 24 Aug 1994 (the room editor; see the Create page)
|- CREATE2.7 30 Aug 1994                      the head
+- BACK3.BAS 2 Sep 1994                       the sheets of things
   +- INTERCOM.BAS 26 Sep 1994                the ending panels
PREV.BAS 24 Sep 1994      SPACER.BAS 25 Sep 1994
```

## Each step

### Step 1 - TRYERS.BAS, 26 Dec 1993 - a trial with the colour table

[2 diagrams for this step](FEATURE-DIAGRAMS.md#step-1---tryersbas-26-dec-1993)

Where: `fromC\JON\GOOB` on the Build 740 disc, and inside `GOOB.LZH` and `GOB.LZH`. Text: `history/LOGO/01_1993-12-26_TRYERS.BAS`.
Checked on screen.

It is here because the logo grew out of it the next day. What it does:

- Shows `Loading` while it fills the colour table with four ramps of 62 shades: red, blue, green and grey.
- Draws 61 grey rectangles one inside the other, light at the edge of the screen and dark in the middle.
- Then it never stops: it changes the colour table so that one grey after another is red for a moment.
  A red ring seems to run outward through the rectangles, faster at each step, and starts again from the middle.

The three spheres and the two sliding words of the logo are in the file already, but a jump goes round them.

![Grey rectangles with red rings](feature-pictures/1993-12-26_TRYERS_palette-tunnel.png)

*The trial after some seconds. Nothing is redrawn; only colours change.*

### Step 2 - JOSERH.BAS, 27 Dec 1993 - the logo

[3 diagrams for this step](FEATURE-DIAGRAMS.md#step-2---joserhbas-27-dec-1993)

Where: the same places. Text: `history/LOGO/02_1993-12-27_JOSERH.BAS`. Checked on screen.

- Added: the logo. A grey ground, lighter in the middle. Three shaded spheres, each made of 62 filled circles:
  blue at the top, red on the left, green on the right.
- Added: `Kreuzer` slides in from the left and `Industries/` from the right, three dots a step.
  Then `Presents` is printed 62 times in the same place, each time one red brighter. The program ends.
- Taken out: the tunnel and the running ring.

Its pauses are empty loops of 150 turns. At the speed of these runs the whole program was over in under half a second,
so the picture below was taken at a much slower speed.

![The logo of December 1993](feature-pictures/1993-12-27_JOSERH_logo.png)

*The end of the logo. `Press any key to continue` is QuickBASIC's line, not the program's.*

### Step 3 - JOSERH.BAS, 18 Mar 1994

[1 diagram for this step](FEATURE-DIAGRAMS.md#step-3---joserhbas-18-mar-1994)

Where: `fromC\JON` and inside `EVERYTH.LZH`. Text: `history/LOGO/03_1994-03-18_JOSERH.BAS`. Checked on screen.

- Changed: while the words slide, the pauses are now a note too high to hear, which lasts the same time on any computer.
  The whole logo took four and a half seconds in the run. The fade of `Presents` still waits with an empty loop.
- Added: the program ends by leaving BASIC for DOS, and so does any error. A batch file can now run it and go on.
- Added: `Esc` leaves at once. From the source. In the one run where `Esc` was pressed in time the logo ran on.
  QuickBASIC's key trap also compares the lock keys, and Num Lock was likely on (not shown).

![The words sliding in](feature-pictures/1994-03-18_JOSERH_words-sliding-in.png)

*`Kreuzer` is in place; `Industries/` is on its way in from the right.*

### Step 4 - RUNNER.BAS, 5 May 1994 - the screen

[5 diagrams for this step](FEATURE-DIAGRAMS.md#step-4---runnerbas-5-may-1994)

Where: `fromC\JON\GOOB` and inside `GOOB.LZH` and `GOB.LZH`. Text: `history/RUNNER/01_1994-05-05_RUNNER.BAS`.
Checked on screen, with the picture `FROG.PIC` and the icon file `CURSOR.PCT` found beside it.

The oldest save of the game. It draws the screen and lets an arrow move over it. What it has:

- The 256-colour screen, with the colours read from `256colo.pal`. While that takes, the screen says
  `Figuring palette` and then `Calculating screen`. Every later program of the game loads this file the same way.
- The frame lines of the game screen. They are the same statements, colour for colour, in every later save.
- One picture, 179 by 99 dots, loaded from `frog.pic`: a house under lightning.
- Five icons down the right side of the picture, read from `Cursor.pct`, a text file of numbers.
- A text panel, twelve empty boxes, the eight compass letters, and a description under the boxes.
  The words in the panel and the description are typed into the program.
- An arrow moved with the number pad, four dots a step. `5` changes the step to eight dots and back. `q` ends.

What it does not have: Enter is not read, so nothing can be chosen. A reader for a room file is written in the program
(25 rows of letters, 75 extra spots, 30 specials) but no line goes to it.

The house of `FROG.PIC` is the first room of the first dream in the finished game: the left 179 columns of `HOUSEF.PIC`
(26 Aug 1994) are 99.3 per cent the same dots.

![The first screen](feature-pictures/1994-05-05_RUNNER_first-screen.png)

*5 May 1994. Every part of the later screen is in place. The arrow is on the house.*

### Step 5 - LOGO.BAS, 16 Aug 1994

[1 diagram for this step](FEATURE-DIAGRAMS.md#step-5---logobas-16-aug-1994)

Where: inside `BAS.LZH` in `fromC\JON`. Text: `history/LOGO/04_1994-08-16_LOGO.BAS`. Checked on screen.

- Changed: `Industries/` loses its slash.
- Changed: after `Presents` and a short rest the logo loads and runs `intro`. It no longer ends by itself.

The intro of that day does not survive. With the intro of 5 Oct 1994 beside it, the logo went on into it without a key.

![Kreuzer Industries Presents](feature-pictures/1994-08-16_LOGO_presents.png)

### Step 6 - INTRO.BAS, 5 Oct 1994 - the intro

[6 diagrams for this step](FEATURE-DIAGRAMS.md#step-6---introbas-5-oct-1994)

Where: inside `BAS.LZH`. Text: `history/INTRO/01_1994-10-05_INTRO.BAS`. Checked on screen, started by the logo of step 5 and by itself.

What it does:

- Four scenes. Each is a picture of the game's own kind, with its animation running, on a ground of grey rectangles:
  a city, a wall of drawers, a map of a split United States, the mouth of a subway.
  The four picture files that survive are dated 19 Feb 1995.
- Over each a sentence runs from right to left in a window of 38 letters, a letter about every tenth of a second:
  the year is 2667, a plague kills in the night, the country is split in two, and you are sent to the coastal city of Topeka.
- Between scenes the picture closes like shutters, with a buzz, and a short tune starts the next.
- Then the title. The title picture `TRY.PIC` is shown leaning to one side, then the other, less each time,
  until it stands straight. Two storm pictures with lightning follow, and the program ends.
- `f` jumps to the end of the sentence. `s` leaves the intro for DOS. Both seen. A batch file can then go on to the
  game: `INSTALL.BAT` of 14 Nov 1994 ends with the line `type dream to run. (S will skip the intro if you've already viewed it)`.
  Space skips the wait for two letters (from the source; in the run no effect could be made out).

The data: `INTROD.DAT` (11 Jun 1994) holds the animation times of the seven pictures, one after another.

![The first scene](feature-pictures/1994-10-05_INTRO_city.png)

*The first scene. The sign on the tower is one of the picture's animation cells.*

![The title leaning](feature-pictures/1994-10-05_INTRO_title-wobble.png)

*The title on its way in: every row of dots starts a little further along than the row above.*

![The title in the storm](feature-pictures/1994-10-05_INTRO_title.png)

### Step 7 - END.BAS, 6 Oct 1994 - the ending

[3 diagrams for this step](FEATURE-DIAGRAMS.md#step-7---endbas-6-oct-1994)

Where: inside `BAS.LZH`. Text: `history/ENDING/01_1994-10-06_END.BAS`. Checked on screen.

- Four panels, like a page of a comic. Each slides to its quarter of the screen from the middle and, after a moment,
  is gone over with small circles, which gives it a dotted look.
- A key, and a page of 17 lines tells how it ends. Another key fades the page out.
- Last, on the 640 by 480 screen, the program prints `C:\JON\EGADRAW>` and lets it fade in.
  It looks like DOS but is not yet. Then the program ends and the real prompt follows.

In this save the first two panels are the same picture, `end2.pic`. `END1.PIC` is dated 9 Oct 1994, three days later.

![Two panels alike](feature-pictures/1994-10-06_END_first-two-panels-alike.png)

*6 Oct 1994: panels 1 and 2 are both the wrecked room. The third is sliding in.*

![All four panels](feature-pictures/1994-10-06_END_four-panels.png)

![The last words](feature-pictures/1994-10-06_END_last-words.png)

![The pretend prompt](feature-pictures/1994-10-06_END_pretend-prompt.png)

*Printed by the program, on its way from dark grey to white.*

### Step 8 - ARUNNER.BAS, 7 Oct 1994 - the game

[35 diagrams for this step](FEATURE-DIAGRAMS.md#step-8---arunnerbas-7-oct-1994)

Where: inside `BAS.LZH` in `fromC\JON`. Text: `history/ARUNNER/01_1994-10-07_ARUNNER.BAS`.
Checked on screen under QuickBASIC 4.5 with the room files as they survive: it starts, the icons and stock answers work,
a thing is taken, the menu opens, `q` stops it. What follows is from the source and the room files. Each rule was also
seen in the compiled game of step 12, which reads the same files in the same way; the pictures say which run they are from.

Everything between May and October is lost, so this one save brings in the whole game. In May there was a screen. Now:

**The screen.** The picture; five icons; the active text, which answers a click; twelve boxes; the compass with a small
figure in the middle; a description of the place. The first room is `SUB1`, a subway station.

**Moving and choosing.**

- The number pad moves the arrow four dots a step. `5` switches to steps of twelve and back.
- Enter chooses whatever the arrow is on. The game's instructions call this a click.
- Space steps to the next icon without going there. `s` turns sound off and on. `j` turns the joystick off and on.
- `q` stops the program. It is a making-of key and is gone in step 10.
- The arrow starts in the top left corner. The first line of the program means to start it at 50,50, but it sets
  those numbers before the line that makes `j` and `k` whole-number variables, so they go to other variables. Seen.

**Five icons.** Eye, Get, Open, Push, Use. One is in use at a time and is shown in the twelfth box.
A click on the picture with nothing there for that icon gets a stock answer, one for each icon:
`You do not see anything of interest there.` and so on.

**Rooms as data.** A room is a picture file and a text file of 137 lines.

- The picture is 199 dots wide. The left 179 are the picture. Down the right edge are five small pieces, the cells.
- The text file holds: a reset time; for each cell two times and a place; the description; six ways out;
  25 rows of 46 letters, one letter for each block of 4 by 4 dots of the picture; 75 extra spots; 30 specials.

**Animation.** Ten times a second the game looks at its clock. When the time since the room was entered equals one of a
cell's two times, that cell is stamped on the picture at its place and stays. When the time passes the reset time, the
clean picture is put back and the count starts again. A time of -1 never comes.
Seen in `SUB2`, whose file says 1.8 seconds: each cell came at its times, and a round took 1.93 seconds.

The same cells carry what changes in a room. A special can switch a cell on for good (a door now open, a hole now stuffed).
The program switches a cell off when the thing it shows has been taken, by room name and switch number: these few cases
are written into the program, not into the room files.

**From a click to a special.** The letter under the arrow names a special: `a` is special 1. A special fits if

- its key letter is the icon in use (`l`, `g`, `o`, `p`, `u`; a special can name two),
- for Use, the thing chosen in the boxes is the one it asks for,
- the switch it says must be set is set, and the switch it says can't be set is not.

If it does not fit, the 75 extra spots are searched for another special on the same block, and the same test is made.
So one thing in a picture can answer differently to each icon, and differently before and after something has been done.
If nothing fits, the stock answer.

A special that fits prints its message, sets its switch, and does what its last field, the extra word, says:
give a thing (`i22invenb`), switch on cells (`s5`), kill (`die`), work the lift (`el`), start a talk, end a dream.

**Switches.** There are 154 that count, each 0, 1 or 2. A thing carried has the number of the switch that was set when it
was taken; 2 means used up. The number of switches that are not 0, as a percentage, is the score.

**The compass.** A way out is a digit and a room name: `4sub2` is west to `SUB2`. The digit is the number-pad key for
that direction. The letters of the ways that are open are lit. Enter on a lit letter makes the figure walk that way,
a step every fifth of a second with three pictures in turn, and when he leaves the compass the next room is loaded.

The editor's question `Picture transported to?` suggests a jump. In the game the answer is added to the ways out of the
room, and its letter lights. Most doors work like this: open the door, then walk.

**Things.** A thing taken goes into the first empty box. Ten can be carried, and the Saving Stick, which is in box 6
from the start. Their pictures come from five sheets of twelve. Eye on a box prints a line about the thing from `OB1.DAT`.
To use a thing, choose its box and click the place with Use. Bullets and the pistol, clicked one after the other, become a loaded pistol.

**Saving.** Use the Saving Stick on the figure in the compass: a menu, `S-Save L-Load R-Restart Q-Quit X-Return`, and the
score. Four saved games, `savea.dat` to `saved.dat`.

**Three dreams.** The first time you walk into `CTY2`, `TERC1` and `CTY11` you are `overcome by sleep` and wake in
another world: a house (6 rooms), an island (7), a cavern (5). Each has its own things; in a dream the boxes hold another
set, and only the stick is in both. A special with the word `return` ends the dream, and you wake where you fell asleep.
Before the third dream a head appears on the 640 by 480 screen and speaks, its words typed out a letter at a time.
Without the shield, or without having seen his picture, you are shot there.

**Dying.** On the island, a step south into the forest. In the apartment lobby, a walk past a hidden gunman.
In the cavern, a pit and a spike. A door knob, a pool, a wrong button. `You're Dead! L-Load R-Restart Q-Quit`.

**Talking.** A talk covers the lower half of the screen with up to nine lines at a time, read from `DILOG.DAT` under the
room's name. The intercom of the warehouse shows a close view and five flickering lines.

**Special places.** A lift, which is one room with two floors: its five cells are the upper floor.
A subway car that rides to a second part of the city. Three X marks to be pushed in the right order. A door code of three buttons.

**Sound.** PC speaker only: clicks for steps, a whistle for a new icon, three high notes when a step of the story is done,
tunes on entering some rooms, hums and hisses with the animation of others. From the source.

**Joystick.** The stick moves the arrow, button A is Enter, button B the quick cursor. `JOY.DAT` remembers whether it is on.
From the source; not run.

**The end.** In the last room, a special with the word `end` should call the head for a last word and then run the
ending. In this save it cannot: the line tests a misspelt name (`trans$` for `tran$`) and is never true. From the source.

What this save does not have yet: the valley's guard and the base door are not looked out for (step 10), so the last
part of the city could not have been walked with this program and today's room files.

The rooms, 63 in all, are listed under "The rooms" below, with two maps among the diagrams.

![The menu of October 1994](feature-pictures/1994-10-07_ARUNNER_menu.png)

*7 Oct 1994, run under QuickBASIC: the Saving Stick used on the figure. Five lines and the score.*

![A card taken](feature-pictures/1994-10-07_ARUNNER_card-taken.png)

*7 Oct 1994: Get on the pile of cards. The card is in box 1, the stick in box 6, the icon in use in box 12.*

![Stopped with q](feature-pictures/1994-10-07_ARUNNER_stopped-with-q.png)

*`q` stops the program at this line. QuickBASIC shows where.*

The pictures from here to the end of this step were taken in the compiled game of 21 Dec 1995.

![The game at its start](feature-pictures/1995-12-21_ARUNNER-EXE_game-start.png)

*The first room. No icon is in use yet, so the last box is black. West and south are lit.*

![A card taken, in the compiled game](feature-pictures/1995-12-21_ARUNNER-EXE_card-taken.png)

*Get on the pile of cards. The card is in box 1. The icon was then changed to the Eye.*

![Looking at the pile](feature-pictures/1995-12-21_ARUNNER-EXE_look.png)

*The same pile of cards with the Eye: another special on the same spot answers.*

![Walking west](feature-pictures/1995-12-21_ARUNNER-EXE_walking-west.png)

*Enter on W: the figure walks to the edge of the compass.*

![The corridor](feature-pictures/1995-12-21_ARUNNER-EXE_corridor.png)

*`SUB2`, the next room. Its cells were timed in this run.*

![A thing looked at](feature-pictures/1995-12-21_ARUNNER-EXE_item-looked-at.png)

*Eye on box 1: the line for thing 70 from `OB1.DAT`.*

![A saved game loaded](feature-pictures/1995-12-21_ARUNNER-EXE_saved-game-island.png)

*Saved game 2 from the disc (21 Apr 1996): a hill on the dream island, with the things of that dream.*

![The warning](feature-pictures/1995-12-21_ARUNNER-EXE_forest-warning.png)

![Death in the forest](feature-pictures/1995-12-21_ARUNNER-EXE_death-in-the-forest.png)

*South once more. The program paints about 190 red ovals over the whole screen.*

The next pictures are from runs that began with a save file written by hand, to start in a chosen room.
Such a file is a stand-in; the game and its rooms are untouched. A box may look empty where a thing is, because the
hand-made file carries no picture of the boxes.

![Falling asleep](feature-pictures/1995-12-21_ARUNNER-EXE_dream-falling-asleep.png)

*Walking north from `CTY1` for the first time. The house is the first room of the first dream.*

![The door opened](feature-pictures/1995-12-21_ARUNNER-EXE_dream-door-opened.png)

*Open on the door: N lights up. The room had no way out before.*

![Inside the house](feature-pictures/1995-12-21_ARUNNER-EXE_dream-inside-the-house.png)

![The dream ends](feature-pictures/1995-12-21_ARUNNER-EXE_dream-ends-in-white-smoke.png)

*The last special of the first dream, with the word `return`. The picture goes white.*

![Awake again](feature-pictures/1995-12-21_ARUNNER-EXE_awake-again.png)

*Back in `CTY2`.*

![A talk](feature-pictures/1995-12-21_ARUNNER-EXE_talk-scientist.png)

*Walking into the secret lab starts this talk. Green is you, blue the scientist.*

![The intercom](feature-pictures/1995-12-21_ARUNNER-EXE_intercom.png)

![The lift doors](feature-pictures/1995-12-21_ARUNNER-EXE_lift-doors.png)

*The doors are drawn by the program.*

![The upper floor](feature-pictures/1995-12-21_ARUNNER-EXE_lift-upper-floor.png)

*The same room with its five cells put on: a green door where a sign was.*

![Shot in the lobby](feature-pictures/1995-12-21_ARUNNER-EXE_shot-in-the-lobby.png)

![The button panel](feature-pictures/1995-12-21_ARUNNER-EXE_button-panel.png)

*The door code is a room of its own.*

![A wrong button](feature-pictures/1995-12-21_ARUNNER-EXE_button-panel-dead.png)

![The X marks](feature-pictures/1995-12-21_ARUNNER-EXE_x-marks-door-open.png)

*The pit of the third dream after the three pushes: the handle gives, and NW lights.*

![The head](feature-pictures/1995-12-21_ARUNNER-EXE_head-abrahms.png)

*Before the third dream. The line begins with `<`, which marks it as telling, not speech; the mark is printed too.*

![The pit after the head](feature-pictures/1995-12-21_ARUNNER-EXE_pit-after-the-head.png)

*After the head has spoken the figure in the compass is drawn wrong, until the next walk. From the source: the head keeps
its mouth pictures where the walking pictures are kept.*

![The last room](feature-pictures/1995-12-21_ARUNNER-EXE_brain-room.png)

*Saved game 4 from the disc (22 Apr 1996): the last room, with the score at 96.7 per cent.*

![The shield goes down](feature-pictures/1995-12-21_ARUNNER-EXE_shield-off.png)

*The Saving Stick used on the socket.*

### Step 9 - CTY18.DAT, 12 Oct 1994 - the ending finished, and hidden

[2 diagrams for this step](FEATURE-DIAGRAMS.md#step-9---cty18dat-12-oct-1994)

Where: `fromC\JON\CTY18.DAT` on the Build 740 disc, 2,812 bytes. When the discs were sorted it was taken for a room file, by its name.
A search of the discs for BASIC text under other names found it; it is now `history/CTY18.DAT/01_1994-10-12_CTY18.DAT.BAS`. Checked on screen.

It is `END.BAS` of six days before, with four changes:

- The first panel loads `end1.pic`, so the four panels are four pictures.
- After the fourth panel the page turns by itself after six seconds. A key still turns it at once.
- The last words are set in 18 shorter lines, and `afew` becomes `a few`.
- Keys typed while the pretend prompt fades in are printed after it, as if DOS were taking them.

The name is the point. The rooms of the city are `CTY1` to `CTY17`, and this is a program saved as if it were the next
room file. The game of step 10 ends with `RUN "cty18.dat"`. It reads like a way to keep the ending from being found
and run by itself; that is an inference. `ENDING.BAS` of 30 Apr 1995 is this file with two lines round it.

![Four panels](feature-pictures/1994-10-12_CTY18_four-panels.png)

*`CTY18.DAT` run by itself under QuickBASIC. The first panel is new.*

![The last words, re-set](feature-pictures/1994-10-12_CTY18_last-words.png)

### Step 10 - ARUNNER.BAS, 21 Nov 1994

[8 diagrams for this step](FEATURE-DIAGRAMS.md#step-10---arunnerbas-21-nov-1994)

Where: `fromC\JON` and inside `EVERYTH.LZH`. Text: `history/ARUNNER/02_1994-11-21_ARUNNER.BAS`. Checked on screen under QuickBASIC.

Added:

- Four more boxes. A red bar at the left of the boxes turns the first four over to a second set. Fourteen things and the stick.
- `No free boxes!` when a thing is taken and every box in sight is full. The thing can be taken later.
- A message too long for the panel waits for a key and prints the rest. Two messages in the game are that long.
- Saving also writes a picture of the boxes, `savea.pic`, and loading puts it back in one go.
- An error screen: `There has been an error. Dream giver terminated.` and `Hit a key`, then DOS.
- The ending can be reached. The misspelt name is put right. After the head's last word the game looks at switch 144,
  the antidote. With it, the game runs `cty18.dat`. Without it: `YOU HAVE WON! YET SINCE YOU DID NOT FIND THE ANTIDOTE TO
  THE PLAGUE, THE REMAINING SYMPTOMS WILL KILL YOU WITHIN A DAY.`
- Three walks the program now looks out for: north out of the valley past the spider-droid (death until it is smashed),
  into the base door (shot from behind unless the droid was mended), and north in the cavern (refused while the fire burns).
- A third joystick button steps to the next icon.

Changed:

- A thing that was used up no longer shows again in the room it came from.
- The arrow starts in the top left corner on purpose. `q` is gone.
- Every variable was retyped in small letters, which is most of the difference between the two files.

![The second set of boxes](feature-pictures/1994-11-21_ARUNNER_second-set-of-boxes.png)

*21 Nov 1994: the card was in box 1; after a click on the red bar the first four boxes show the other set.*

![The second set in the compiled game](feature-pictures/1995-12-21_ARUNNER-EXE_second-set-of-boxes.png)

*The same in the compiled game, with the line about the card still on the screen.*

![The menu](feature-pictures/1994-11-21_ARUNNER_menu.png)

*Still five lines. One switch of 154 is set: `% .6`.*

![The error screen](feature-pictures/1994-11-21_ARUNNER_error-screen.png)

*With one room file taken away in a scratch copy, a walk into that room ends like this.*

![The ending loaded by name](feature-pictures/1994-11-21_ARUNNER_ending-loaded-as-cty18.png)

*Played from the saved game of the last room: this save ran `CTY18.DAT`, and the first panel came up.*

![A long message, first part](feature-pictures/1995-12-21_ARUNNER-EXE_long-message-first-part.png)

*In the compiled game, from a hand-made save: eleven lines, then a wait.*

![A long message, the rest](feature-pictures/1995-12-21_ARUNNER-EXE_long-message-rest.png)

### Step 11 - five programs made one, 30 Apr 1995

[10 diagrams for this step](FEATURE-DIAGRAMS.md#step-11---five-programs-made-one-30-apr-1995)

Where: `dreamBas.lzh` in `KREUZER\DREAMG`, packed 21 Dec 1995, and many later copies; this is what the repositories hold.
Text: `history/ARUNNER/03`, `LOGO/05`, `INTRO/02`, `ENDING/02`, `HINT/01`, all of 30 Apr 1995 between 16:11 and 17:01.
Not run as saved: QuickBASIC 4.5 stops on loading them with `Array not defined` in `INTRO.BAS`. Seen.
The compiler takes them, and a program built from them in the scratch folder ran: logo, intro, `s`, the game.

Changed:

- One program. Logo, intro, hint and ending are each wrapped in `SUB` and called by the game: logo, then intro, then
  the game; hint from the menu; ending at the end. Before, four programs loaded each other by name.
- `s` during the logo skips logo and intro. `s` in the intro goes on to the game. `Esc` in the logo is gone.
- The logo's words slide one dot at a step. The intro's line runs faster and rests at each word.
- Pictures are loaded by asking where the list of numbers is, not by taking it to be at the start of its piece of
  memory. This is what a compiled program needs.
- The error screen adds three numbers: which error, at which line, and a counter.

Added:

- Hints. A sixth line in the menu, `H-Hint`. It asks `What is the password(non caps please)`, then which saved game,
  and prints one line: the first thing in the solution that this saved game has not done. Then the game is over.
- `m` turns on a mouse of a kind. BASIC can read a light pen; a mouse driver of the time could stand in for one while
  both buttons were held. The arrow goes where the pen is, and lifting it is a click. From the source.
  In the program built here, with no pen to read, the arrow was held in the top left corner.
- Every click is first moved onto the 4-dot grid, so that a pen can hit the extra spots.

`DREAM.BAT`, six minutes after the last save: `arunner`, then `type notice.txt`.

![The logo](feature-pictures/1995-12-21_ARUNNER-EXE_logo.png)

*The pictures of this step are from the compiled game, whose logo, intro, hint and ending parts are these files.*

![Intro: the city](feature-pictures/1995-12-21_ARUNNER-EXE_intro-city.png)

![Intro: the plague](feature-pictures/1995-12-21_ARUNNER-EXE_intro-plague.png)

![Intro: the map](feature-pictures/1995-12-21_ARUNNER-EXE_intro-map.png)

![Intro: the subway](feature-pictures/1995-12-21_ARUNNER-EXE_intro-subway.png)

![The menu with hints](feature-pictures/1995-12-21_ARUNNER-EXE_menu.png)

*Six lines now. One card taken: `% .6`.*

![A hint](feature-pictures/1995-12-21_ARUNNER-EXE_hint.png)

*For saved game 4 of the disc. The password is in the program text.*

![The error screen with numbers](feature-pictures/1995-12-21_ARUNNER-EXE_error-screen.png)

*Error 53 is File not found; 910 is the line that opens a room file. One room file was taken away in a scratch copy.*

### Step 12 - ARUNNER.EXE, 21 Dec 1995 - the compiled game

[4 diagrams for this step](FEATURE-DIAGRAMS.md#step-12---arunnerexe-21-dec-1995)

Where: `KREUZER\DREAMG` on the Build 740 disc, and in every later copy of the game folder. 142,594 bytes, 20:37.
Checked on screen: this is the program most of the pictures on this page come from.

It is not a save, but it holds one that is lost.

- The five object files it was linked from were packed with the sources five minutes before. Linking them again here,
  in the order `ARUNNER HINT INTRO ENDING LOGO` with QuickBASIC 4.5's own libraries, gives this EXE byte for byte.
- Compiling the sources of 30 Apr 1995 again gives the object files of logo, intro, ending and hint: the same sizes,
  and the same bytes but for a few fillers. So those four parts are step 11.
- `ARUNNER.OBJ` is not what the `ARUNNER.BAS` beside it compiles to. It asks for a library routine, `INT86OLD`, that the
  April source never calls, and it does not ask for the pen function, which the April source uses.
  So the main part was compiled from a later save, with a mouse read through the DOS mouse driver. That save is on no disc.
  Its messages are those of April, and it still has the joystick and `JOY.DAT`.

What can be seen of the difference: started with the mouse switched on, as the `JOY.DAT` found with the game has it,
the arrow sits where the mouse is, with no button held, and the number pad does nothing. `m` switches the mouse off and
the number pad works. What the buttons do could not be tried. The game's text file of 12 May 1996 still says to hold both
buttons, which fits April's pen, not this.

The package: `DREAM.BAT` starts the game and shows `NOTICE.TXT` when it ends (`You were playing the AOL version of DREAM
GIVER`, shareware, ten dollars for the hint password). `DREAM1.EXE` of 21 Jun 1996 is the folder packed to unpack itself:
167 files, no source, no saved games.

![The head's last word](feature-pictures/1995-12-21_ARUNNER-EXE_head-no.png)

*The end of the game, from saved game 4 of the disc: the blaster used on the brain, a key, and the head.*

![The ending](feature-pictures/1995-12-21_ARUNNER-EXE_ending-panels.png)

![The last words](feature-pictures/1995-12-21_ARUNNER-EXE_ending-last-words.png)

*Caught as the page begins to fade.*

![The pretend prompt](feature-pictures/1995-12-21_ARUNNER-EXE_ending-pretend-prompt.png)

### Step 13 - ARUNNER.BAS, 27 Jul 1996

[1 diagram for this step](FEATURE-DIAGRAMS.md#step-13---arunnerbas-27-jul-1996)

Where: inside `dreambas.zip` in `temp2\COP`. Text: `history/ARUNNER/04_1996-07-27_ARUNNER.BAS`. Not run: no line of the program differs from step 11.

Four lines of comment at the top: who wrote it, and how to load it. One says to start QuickBASIC with `the library for
Call Int86old`. This file never calls it; the lost save behind step 12 did. So the note fits that save and was put on
the older one. That is an inference from the one line.

The comment was added because the source was being given out. The date is right, though a clock on this PC was later a year slow (see the README). The packs `ascbas.zip` and `dreambas.zip` were made at 12:38 and 12:43 that
day, and at 12:51 the page `ABOUT.HTM` of the Kreuzer web site was saved with links to both. A copy of that page is in `EVERYTH.LZH`, packed on 21 Dec 1996.

### Step 14 - INTRO.BAS and LOGO.BAS, 4 Oct 2004

[1 diagram for this step](FEATURE-DIAGRAMS.md#step-14---introbas-and-logobas-4-oct-2004)

Where: `\bas\basstuff\DreamBas` on the New_03 disc, a folder whose file times read one hour late.
Text: `history/INTRO/03_2004-10-04_INTRO.BAS`, `history/LOGO/06_2004-10-04_LOGO.BAS`. Not run by themselves; they are in the EXE of step 15.

- `INTRO.BAS`: one line added, which declares the four lists the intro uses. This is the line QuickBASIC asked for in step 11.
- `LOGO.BAS`: the words slide two dots a step, twice as fast as in 1995, and `s` is looked for after the word is put down.

### Step 15 - ARUNNER.BAS, 9 Oct 2006

[2 diagrams for this step](FEATURE-DIAGRAMS.md#step-15---arunnerbas-9-oct-2006)

Where: the same folder, with `ARUNNER.MAK`, five object files and a new `ARUNNER.EXE` (160,806 bytes) made ten minutes after the save.
Text: `history/ARUNNER/05_2006-10-09_ARUNNER.BAS`. Checked on screen as far as starting the new EXE and pressing keys.

It is more than a re-save. Measured against April 1995:

- The mouse is always on. Its place is read from the mouse driver on every turn of the key loop. A press of the left
  button is Enter, a press of the right button the next icon (from the source). The number pad no longer moves the arrow, because the next turn puts it back
  where the mouse is. Seen: the arrow stayed in the middle through ten number keys.
- Taken out: the reading of the joystick and its three buttons, `JOY.DAT`, the keys `j` and `m`, and the forcing of Num Lock.
- Changed: any click on the figure opens the menu. The Saving Stick need not be chosen. The figure's three remarks are switched off.
- Left behind: Space and the right button should step to the next icon. They share a variable with the mouse routine,
  so which icon comes depends on how far across the mouse is. Seen: two presses of Space gave the Eye.

The mouse routine is the one the compiled game of 1995 asks for. So this save likely comes down from the lost save of
1995, and how much of the list above was already in that save cannot be told.

![The EXE of 2006](feature-pictures/2006-10-09_ARUNNER-EXE_start.png)

*A click with no icon chosen, then Space: the Eye, and the stock answer for it.*

## The helper programs

[6 diagrams](FEATURE-DIAGRAMS.md#the-helper-programs).

**`CREATE2.7`, 30 Aug 1994.** A copy of the room editor for the 640 by 480 screen with 16 colours, with a frame of 90 by
100 dots in the middle. It saves 5,200 bytes. `HEAD.PIC` and `HEAD2.PIC`, the talking head and its mouths, are 5,207
bytes and were saved the same day. Found in `fromC\JON\LET` beside the August editor. It is in no project's history. Not run.

**`BACK3.BAS`, 2 Sep 1994.** The room editor of 24 Aug 1994 with three lines changed: it saves only the corner block of
89 by 77 dots, 7,200 bytes, and no room data. That is the size of a sheet of twelve thing pictures. Three of the five
sheets were saved that day before this file. A fourth, `INVENW.PIC`, is of 28 Aug 1994, so a save of this tool older
than the one that survives existed. Checked on screen: `INVENA.PIC` loaded into it and filled the corner.

**`INTERCOM.BAS`, 26 Sep 1994.** `BACK3.BAS` with a frame 20 dots narrower, no cell boxes, a save of 15,800 bytes, and a
new key: `W` goes over the picture with a small circle every four dots. The four ending panels are 15,807 bytes,
the size it saves. They are stored without the circles: the ending program draws those itself, the same way, on the screen. The name points to the intercom close-up (`COMMY.PIC`, 23 Sep 1994, 4,207 bytes); the save that drew
that is lost. Checked on screen with `END1.PIC`.

**`PREV.BAS`, 24 Sep 1994.** It was filed with this game by guess. It belongs: it shows fifteen room pictures of Dream
Giver in turn under the word `PREVIEW`, on the intro's grey ground, quicker and quicker, and ends on the title picture.
No keys. It shows the pictures with their cells, since nothing cuts them off. Checked on screen: over in twelve seconds.

**`SPACER.BAS`, 25 Sep 1994.** Also filed by guess, and it belongs: it reads `ob1.dat`, the texts of the things you
carry, fills each out with spaces so that no word is cut at the end of a 12-letter line, and writes the file back.
It is key `S` of the room editor made into a program of its own. Checked on screen: it stops with `Input past end of
file`, because it counts 62 texts and the `OB1.DAT` that survives (15 Dec 1995) has 61.
A scratch copy with the count changed ran, and showed that the file must be plain text going in: spaced twice, words run together.

**A small `ARUNNER.BAS`, 25 Sep 1994.** Not a save of the game: nineteen lines that load the colour file and one picture,
with a comment on each. A note beside it says it is for someone who has the drawing program and wants to show its
pictures in programs of their own, and that the real one is an "animation runner". In `fromC\JON\LET`. Not run.

![The sheet of things in BACK3](feature-pictures/1994-09-02_BACK3_item-sheet.png)

![An ending panel in INTERCOM](feature-pictures/1994-09-26_INTERCOM_ending-picture.png)

![After W](feature-pictures/1994-09-26_INTERCOM_after-W.png)

*The same panel after `W`.*

![The preview](feature-pictures/1994-09-24_PREV_preview.png)

![SPACER stops](feature-pictures/1994-09-25_SPACER_stops-on-todays-file.png)

## The rooms

63 rooms: 45 in the waking city and 18 in the three dreams. Two maps are among the diagrams of step 8.
In them 1,555 of 1,890 specials are used, and 3,221 of 4,725 extra spots. 55 thing pictures are named.

| Part | Rooms | Reached |
|---|---|---|
| Subway | `SUB1` (start), `SUB2`, `SUB3`, `SUB4` | from the start; `SUB4` is the car |
| Streets of Topeka | `CTY1` to `CTY5`, `CTY7` to `CTY10`, `CTY12` to `CTY17`, `EAST` | north from `SUB2` with two cards |
| Warehouse | `WARE1` to `WARE5` | west from `CTY4` |
| Skyview apartments | `APAR1` to `APAR6` | west from `CTY15`, after the second intercom call |
| TERC offices | `TERC1` to `TERC6` | north from `CTY14` |
| Mountain Crest | `CTY6`, `CTY11` | by the subway car, once it has an address |
| The base | `BASE1`, `BUTTON`, `BASE2` to `BASE5` | north from `CTY11`, past the droid |
| Dream 1, the house | `HOUSEF`, `HOUSEF2` to `HOUSEF6` | asleep in `CTY2` |
| Dream 2, the island | `DREAM21` to `DREAM27` | asleep in `TERC1` |
| Dream 3, the cavern | `DREMDRK`, `DREMDRK2` to `DREMDRK5` | asleep in `CTY11` |

The dates of the pictures give the order of the work: 13 dream rooms from 19 Aug to 2 Sep 1994, the 45 city rooms from
2 Sep to 14 Oct 1994, and the other five dream rooms between 19 Sep and 19 Nov 1994. The walking figure is of 20 Aug,
the head of 30 Aug, the ending panels of 28 Sep to 9 Oct. The room texts were worked on longer: the last are of
27 Nov 1994, and four were saved again on 4 Jun 1995. Two more room files are in the package of 1996 and are not rooms of the game: `JON.DAT` with
`JON.PIC` (21 Feb 1995), an empty room with a test picture, and `CTY19.DAT` (18 Mar 1995), six lines of riddle.

## The room editor's page, checked against the game

The Create page ([its page](https://github.com/Kreuzer-Interactive/Create/blob/main/docs/FEATURES.md), steps 6 to 8) describes the editor that made these rooms. Set against what the game does:

- **Confirmed: the picture with five cells down its right edge.** The game takes the block apart exactly so: the picture
  179 by 99, the cells 19 wide, the first 18 high and the others 19.
- **Confirmed: `a` records where a cell appears.** The game puts the cell at that place. The editor's picture starts at
  2,2 and the game's at 5,5, and the game adds 3.
- **Confirmed and filled in: the timeline.** A reset time and two times for each cell. How it is played is under step 8.
  Not known from the editor: -1 means never; the same cells also carry the lasting changes of a room.
- **Confirmed: the letter map.** One letter for each block of 4 by 4 dots, special 1 is `a`. The game reads 45 letters
  across, not the 46 that are stored, and goes on past `z`: the files use `{`, `|`, `}` and `~` for specials 27 to 30.
- **Filled in: the 75 extra spots.** They are not only for overlaps. They are how one spot gets several specials, one
  for each icon and state.
- **The six "movable directions"** are the ways out of the room: a number-pad digit and the name of the room that way.
- **`Picture transported to?` does not transport.** The answer becomes a way out. Other answers are words for the
  program: `l` uses the thing up, `end` starts the ending.
- **Wrong by one: the width of the text.** A diagram of the Create page says the description is fitted to 20 letters a
  line and the messages to 11. The routine's numbers are 20 and 11, but the lines it makes, and the game prints, are 21
  and 12 letters. Checked: 1,456 of the 1,482 texts in the room files come out unchanged when spaced again at 21 and 12.
- **Wrong: the picture of early Dream Giver.** The Create page gives it as the 16-colour block of 9 K of its step 6.
  `RUNNER.BAS` uses the 256-colour screen, and its picture `FROG.PIC` (30 Apr 1994) is 18,307 bytes: 256 colours,
  179 by 99. So a 256-colour framed editor existed a day after the 16-colour one. It is lost, as that page says.
  The room file reader in `RUNNER.BAS`, which that page relies on, is never called by the program.
- **The circle effect of its step 8 (28 Sep 1994)** is in `INTERCOM.BAS` two days earlier, and it is what the ending does to its panels.
- **Not on that page:** `CREATE2.7`, `BACK3.BAS` and `INTERCOM.BAS`, three copies of the August editor cut to other
  picture sizes for this game. See the helper programs.

## Where each feature first shows up

| Feature | Key or action | First in | In the compiled game | In the save of 2006 |
|---|---|---|---|---|
| The logo | | 27 Dec 1993 | yes | yes |
| The game screen, an arrow moved by the number pad | `1`-`9` | 5 May 1994 | yes | no: the mouse moves it |
| Quick cursor | `5` | 5 May 1994 (8 dots), 7 Oct 1994 (12) | yes | no use |
| Logo runs the intro | | 16 Aug 1994 | one program | one program |
| Intro with running line; skip | `f`, `s` | 5 Oct 1994 | yes | yes |
| Ending panels, last words, pretend prompt | | 6 Oct 1994 | yes | yes |
| Choosing | Enter | 7 Oct 1994 | yes | left button |
| Five icons; next icon | Space | 7 Oct 1994 | yes | broken, see step 15 |
| Rooms from files, letter map, specials, switches | | 7 Oct 1994 | yes | yes |
| Animation cells and timeline | | 7 Oct 1994 | yes | yes |
| Compass and walking figure | | 7 Oct 1994 | yes | yes |
| Things, boxes, looking at a thing | | 7 Oct 1994 | yes | yes |
| Saving Stick menu, four saved games, score | `S` `L` `R` `Q` `X` | 7 Oct 1994 | yes | no stick needed |
| Three dreams | | 7 Oct 1994 | yes | yes |
| Talks, intercom, talking head | | 7 Oct 1994 | yes | yes |
| Sound on and off | `s` | 7 Oct 1994 | yes | yes |
| Joystick | `j` | 7 Oct 1994 | yes | no |
| Stop key | `q` | 7 Oct 1994 only | no | no |
| Ending as `CTY18.DAT`, turning its page by itself | | 12 Oct 1994 | as a part | as a part |
| Four more boxes | red bar | 21 Nov 1994 | yes | yes |
| Messages in two parts; `No free boxes!` | | 21 Nov 1994 | yes | yes |
| Picture of the boxes saved | | 21 Nov 1994 | yes | yes |
| Error screen | | 21 Nov 1994; numbers 30 Apr 1995 | yes | yes |
| Ending reachable; antidote needed | | 21 Nov 1994 | yes | yes |
| Hints | `H` in the menu | 30 Apr 1995 | yes | yes |
| Skip logo and intro | `s` | 30 Apr 1995 | yes | yes |
| Pen read as a mouse | `m` | 30 Apr 1995 | replaced | gone |
| Mouse through the mouse driver | `m` | by 21 Dec 1995 | yes | always on |

## The files it reads and writes

| File | What | Read by | Written by |
|---|---|---|---|
| `256COLO.PAL` (1 May 1994) | about 250 numbers: colours 17 up | every program | the colour mixer (Create page) |
| `16COLO.PAL` (30 Aug 1994) | 15 colours for the head | the game | the same |
| `name.PIC`, 20,207 bytes | a room picture with five cells | game, intro, preview | the room editor |
| `name.DAT`, 137 lines | a room: times, description, ways out, letter map, spots, specials | game | the room editor |
| `INTROD.DAT` (11 Jun 1994) | seven timelines for the intro pictures | intro | not known |
| `TRY.PIC`, 18,207 bytes | the title, saved one byte off for the leaning effect | intro | not known |
| `CURSR.PIC` (8 May 1994), 4,007 bytes | the five icons | game | not known |
| `CHRACTER.PIC`, `CHARANIM.DAT` | the walking figure and where its 24 pictures are | game | not known |
| `INVENA` `B` `C` `D` `W` `.PIC`, 7,207 bytes | five sheets of twelve things | game | `BACK3.BAS` |
| `OB1.DAT` | 61 texts for things looked at | game | by hand, then `SPACER.BAS` |
| `DILOG.DAT` | the talks, under room names | game | by hand |
| `COMMY.PIC`, `HEAD.PIC`, `HEAD2.PIC` | intercom close-up; the head; its mouths | game | editor copies |
| `END1` to `END4` `.PIC`, 15,807 bytes | the ending panels | ending | `INTERCOM.BAS` |
| `JOY.DAT` | joystick on or off; from step 11 also the mouse switch | game | game |
| `SAVEA` to `SAVED` `.DAT` | a saved game | game, hints | game |
| `SAVEA` to `SAVED` `.PIC`, 7,007 bytes | the boxes of a saved game (from step 10) | game | game |

Checked against the code: a new game saved in the compiled game wrote a `.DAT` of 529 bytes in exactly the layout the
source gives, and a `.PIC` of 7,007 bytes. The room pictures are all 20,207 bytes, as the editor of 24 Aug 1994 writes them.
`FROG.PIC` and `TRY.PIC`, older, are 18,307 and 18,207: the picture without the cells.

## What is missing or not certain

- **Everything between 5 May and 7 Oct 1994.** One save has a screen and nothing to do; the next is the whole game.
- **The save behind the compiled game.** Step 12. Its mouse buttons could not be tried.
- **A room set as old as the programs of 1994.** The saves of October and November 1994 were run with room files touched later.
  What is said of the last rooms in step 8 rests on the source, not on those rooms as they were then.
- **The batch file of 1994** that started the game after the intro, and **the intro of August 1994** that the logo of 16 Aug ran.
- **The editors** for the pictures of May 1994, for the icons, the walking figure, `INTROD.DAT` and the intercom close-up.
- **`HINT` at the DOS prompt.** `DREAMG.TXT` (12 May 1996) says to type `HINT` in the game's folder. No such program is in
  any snapshot, by the list of every file in them. In the compiled game the hints are under `H` in the menu.
- **`Esc` in the logo** was not seen to work (step 3).
- **Keys that are lost.** A key read in the same moment as the game's tenth-of-a-second clock tick is thrown away
  (from the source). In ordinary play this did not show: twenty presses a second apart all counted, at 40,000 cycles
  and at 5,000. It shows after a walk, where the first key typed ahead is lost, and in the last room, which hums for its
  first six rounds: of keys pressed then, every other one was lost in two runs.
- **A few hints name the wrong action.** The line for switch 153 says to look at a monitor; the room file sets 153 when
  the Saving Stick is used on the socket of the last room. The lines for 102 and 103 are the wrong way round.
- **Capital `S` in the menu** saves, but the question on the screen then reads `Load #1-4?`. From the source; not seen.
- **A stale picture behind the red bar.** From the source: the two sets of four boxes are kept as two pictures taken the
  first time the bar is used. A thing taken later may not show after the next turn-over. Not tried.
- **Sound** is described from the source only.
- **The joystick** was not run.
- **Dates of 2004 and 2006** are as the New_03 disc shows them; that folder's times read one hour late.

## How the runs were done

DOSBox-X, hidden, 40,000 cycles, the screen recorded with `DX-CAPTURE`; one run at 3,000 and one at 5,000 cycles.
BASIC saves ran under QuickBASIC 4.5 from the disc (`QB.EXE /L QB.QLB /RUN`), each in a scratch copy of the game folder
with the program text from `history/`. The compiled games ran as they are. Keys were typed with DOSBox-X's `AUTOTYPE`,
half a second to a second apart. The newer key feeder was tried and does not suit this game: it types on the clock
tick, and the game throws away about half of such keys. It was kept for one run of the intro only.

Nothing in `history/` or `releases/` was touched. What was made or changed, in the scratch folder only:

- `JOY.DAT` with the mouse switch off, for the runs of the compiled game (the same thing `m` does).
- Twelve save files written by hand, in the game's own layout, to start in a chosen room: `CTY1`, `TERC6`, `WARE1`,
  `APAR4`, `APAR1`, `BUTTON`, `DREMDRK`, `CTY6`, `HOUSEF6`, `WARE2`, `BASE3`, `SUB1`. The pattern was a new game saved by
  the compiled game itself.
- One room file taken away, to see the two error screens.
- `SP61.BAS`: `SPACER.BAS` with 62 changed to 61. `V1DBG.BAS`: the October game with one line that prints each key.
- The sources of 30 Apr 1995 compiled and linked with the `BC.EXE` and `LINK.EXE` of the QB45 folder, and the five object
  files of 21 Dec 1995 linked again in 24 orders, to find how the EXE was made.

Sound cannot be heard in these runs. No mouse or joystick can be moved in them.
