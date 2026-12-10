## What I learned and what blocked me

**What I learned:** I learned the basics of Dart: named parameters, null safety
with `?` and `??`, and collections with `where`, `map` and `fold`. In Flutter, I
learned that everything is a widget and that screens are built by nesting them:
`Row`, `Column`, `Card`, `ListView.builder`. I also learned to separate data
(classes like `Farmer` and `Crop`) from the interface built from that data, and
to use `Expanded` to fix an overflow.

**What blocked me:** My app first ran as a Linux desktop window instead of the
Android emulator, so the overflow error did not appear because the window was
too wide. I fixed it by choosing the emulator as the device. The Flutter
inspector in my version of DevTools had no constraints field, so I deduced the
constraints from the rule "constraints go down, sizes go up". DartPad also did
not work for me, so I ran the Dart exercises in VS Code instead.

**Screenshots:** the overflow error and its message, and the inspector
(Card: size 379.4 x 80.0; constraints: width fixed at 379.4, height 0 to
infinity), are in the `docs/` folder.