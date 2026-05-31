INTRODUCTION
------------
You're probably wondering why this version exists, or what "CE" even stands for. Well, "CE" stands for "Cheat Engine", and this version allows you to use that program to modify all the 1-30 fields in IncrediBots to values outside that range, just like the good 'ol days.

HOW IT WORKS
------------
All non-CE versions automatically limit fields to the 1-30 range when the simulation is started, while creating a new variable that is referenced from then on. What this means is that it's impossible for any values to go outside the 1-30 range, no matter what external tools you use. CE versions remove those limitations, which allows you to use a simple memory editor (i.e. Cheat Engine) to change values before simulation, and have those values stay the same when the simulation starts.

HOW TO REPLICATE
----------------
Anyone who has kept the simulation runtime limitation in their code (at the time of the first CE release, everyone) can simply view the source code changes, where documented in "src\Source Code Changes.txt", and make similar changes to their own code. Then you should be able to successfully use Cheat Engine with IncrediBots!

SPECIAL NOTES
-------------
All variable types are Double except for Cannon Strength, which is a Byte (range of 0 to 255).

TUTORIAL / HOW TO USE
---------------------
See the following link:
http://incredibots.sourceforge.net/cheatenginetutorial.html