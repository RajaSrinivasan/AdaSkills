```{.ada .bg-beige #lst-patterns lst-cap="EnumTypes"}
File : dtypes.adb

0203 |       Annotation ("Character", "Size");
0204 |       Put (Integer'(Character'Size)'Image);
0205 |       Put_Line (" bits");
0206 | 
0207 |       Annotation ("", "Range");
0208 |       Put (Character (Character'First)'Image);
0209 |       Put (" .. ");
0210 |       Put (Character'(Character'Last)'Image);
0211 |       New_Line;
0212 | 
0213 |       Annotation ("Character <CR>", "Internal");
0214 |       Put (Integer'(Character'Pos (ASCII.CR))'Image);
0215 |       New_Line;
0216 | 
0217 |       Annotation ("Character <CR>", "Image");
0218 |       Put (Character'Image (ASCII.CR));
0219 |       New_Line;
0220 | 
0221 |       Annotation ("Character $ ", "Internal");
0222 |       Put (Integer'(Character'Pos ('$'))'Image);
0223 |       New_Line;
0224 | 
0225 |       Annotation ("Character $", "Succ, Pred");
0226 |       Put (Character'Succ ('$'));
0227 |       Put (" ; ");
0228 |       Put (Character'Pred ('$'));
0229 |       New_Line;
0230 | 
```
