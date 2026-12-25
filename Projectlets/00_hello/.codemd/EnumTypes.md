```{.ada .bg-beige #lst-patterns lst-cap="EnumTypes"}
File : dtypes.adb

0206 |       Annotation ("Character", "Size");
0207 |       Put (Integer'(Character'Size)'Image);
0208 |       Put_Line (" bits");
0209 | 
0210 |       Annotation ("", "Range");
0211 |       Put (Character (Character'First)'Image);
0212 |       Put (" .. ");
0213 |       Put (Character'(Character'Last)'Image);
0214 |       New_Line;
0215 | 
0216 |       Annotation ("Character <CR>", "Internal");
0217 |       Put (Integer'(Character'Pos (ASCII.CR))'Image);
0218 |       New_Line;
0219 | 
0220 |       Annotation ("Character <CR>", "Image");
0221 |       Put (Character'Image (ASCII.CR));
0222 |       New_Line;
0223 | 
0224 |       Annotation ("Character $ ", "Internal");
0225 |       Put (Integer'(Character'Pos ('$'))'Image);
0226 |       New_Line;
0227 | 
0228 |       Annotation ("Character $", "Succ, Pred");
0229 |       Put (Character'Succ ('$'));
0230 |       Put (" ; ");
0231 |       Put (Character'Pred ('$'));
0232 |       New_Line;
0233 | 
```
