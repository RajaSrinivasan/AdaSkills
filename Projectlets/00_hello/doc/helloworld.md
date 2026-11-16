```{.ada .bg-beige #lst-patterns lst-cap="Hello World"}
File : hello.adb

0010 | with Ada.Text_IO;       use Ada.Text_IO;
0011 | with Ada.Float_Text_IO; use Ada.Float_Text_IO;
0012 | with Ada.Numerics;
0013 | procedure hello is
0014 | begin
0015 |    Put ("Value of pi is =");
0016 |    Put (Float (Ada.Numerics.Pi));
0017 |    New_Line;
0018 |    Put ("And e is =");
0019 |    Put (Float (Ada.Numerics.e));
0020 |    New_Line;
0021 | end hello;
```
