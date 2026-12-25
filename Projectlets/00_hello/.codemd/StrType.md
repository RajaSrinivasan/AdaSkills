```{.ada .bg-beige #lst-patterns lst-cap="StrType"}
File : dtypes.adb

0262 |          Annotation ("Candidate String ");
0263 |          Put_Line (str);
0264 |          Annotation ("Length ");
0265 |          Put_Line (Positive'(str'Length)'Image);
0266 |          Annotation ("Size in bits ");
0267 |          Put_Line (Positive'(str'Size)'Image);
0268 |          Annotation ("Truncate to first half ");
0269 |          Put_Line (str (1 .. str'Length / 2));
0270 |          Annotation ("Mid half ");
0271 |          Put_Line (str (1 + str'Length / 4 .. 3 * str'Length / 4));
0272 |          Annotation ("Multiply ");
0273 |          Put_Line (str & str);
0274 |          Annotation ("Occurrences of 'a'");
0275 |          Put_Line (Fixed.Count (str, "a")'Image);
0276 |          Annotation ("Position of 'cal'");
0277 |          Put_Line (Fixed.Index (str, "cal")'Image);
0278 |          Annotation ("Head ");
0279 |          Put (Fixed.Head (str, 48));
0280 |          Put_Line (";");
0281 |          Annotation ("Tail ");
0282 |          Put (Fixed.Tail (str, 48));
0283 |          Put_Line (";");
0284 |          Annotation ("To Upper Case ");
0285 |          Put_Line (Fixed.Translate (str, Maps.Constants.Upper_Case_Map));
```
