```{.ada .bg-beige #lst-patterns lst-cap="Floating Point Types"}
File : dtypes.adb

0149 |    procedure Float_Types is
0150 |       myname : constant String := Enclosing_Entity;
0151 |    begin

...skipped...

0169 |       Annotation ("Long_Float", "Size");
0170 |       Put (Integer'(Long_Float'Size)'Image);
0171 |       Put_Line (" bits");
0172 |       Annotation ("Long_Float", "Range");
0173 |       Put (Long_Float'(Long_Float'First)'Image);
0174 |       Put (" .. ");
0175 |       Put (Long_Float'(Long_Float'Last)'Image);
0176 |       New_Line;
0177 |       Annotation ("Long_Float", "Model_Small");
0178 |       Put (Long_Float'(Long_Float'Model_Small)'Image);
0179 |       New_Line;

...skipped...

0193 |    end Float_Types;
```
