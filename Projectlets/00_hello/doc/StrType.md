```{.ada .bg-beige #lst-patterns lst-cap="StrType"}
File : dtypes.adb

0259 |          Annotation ("Candidate String ");
0260 |          Put_Line (str);
0261 |          Annotation ("Length ");
0262 |          Put_Line (Positive'(str'Length)'Image);
0263 |          Annotation ("Size in bits ");
0264 |          Put_Line (Positive'(str'Size)'Image);
0265 |          Annotation ("Truncate to first half ");
0266 |          Put_Line (str (1 .. str'Length / 2));
0267 |          Annotation ("Mid half ");
0268 |          Put_Line (str (1 + str'Length / 4 .. 3 * str'Length / 4));
0269 |          Annotation ("Multiply ");
0270 |          Put_Line (str & str);
0271 |          Annotation ("Occurrences of 'a'");
0272 |          Put_Line (Fixed.Count (str, "a")'Image);
0273 |          Annotation ("Position of 'cal'");
0274 |          Put_Line (Fixed.Index (str, "cal")'Image);
0275 |          Annotation ("Head ");
0276 |          Put (Fixed.Head (str, 48));
0277 |          Put_Line (";");
0278 |          Annotation ("Tail ");
0279 |          Put (Fixed.Tail (str, 48));
0280 |          Put_Line (";");
0281 |          Annotation ("To Upper Case ");
0282 |          Put_Line (Fixed.Translate (str, Maps.Constants.Upper_Case_Map));
```
