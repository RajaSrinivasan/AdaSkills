```{.ada .bg-beige #lst-patterns lst-cap="Unsigned Integer Types"}
File : dtypes.adb

0091 |       Annotation ("Unsigned_32", "Size");
0092 |       Put (Unsigned_32'(Unsigned_32'Size)'Image);
0093 |       Put_Line (" bits");
0094 |       Annotation ("", "Range");
0095 |       Put (Unsigned_32'(Unsigned_32'First)'Image);
0096 |       Put (" .. ");
0097 |       Put (Unsigned_32'(Unsigned_32'Last)'Image);
0098 |       New_Line;
0099 | 
0100 |       Annotation ("Unsigned_16", "Size");
0101 |       Put (Unsigned_16'(Unsigned_16'Size)'Image);
0102 |       Put_Line (" bits");
0103 |       Annotation ("", "Range");
0104 |       Put (Unsigned_16'(Unsigned_16'First)'Image);
0105 |       Put (" .. ");
0106 |       Put (Unsigned_16'(Unsigned_16'Last)'Image);
0107 |       New_Line;
0108 | 
0109 |       Annotation ("Unsigned_8", "Size");
0110 |       Put (Unsigned_8'(Unsigned_8'Size)'Image);
0111 |       Put_Line (" bits");
0112 |       Annotation ("", "Range");
0113 |       Put (Unsigned_8'(Unsigned_8'First)'Image);
0114 |       Put (" .. ");
0115 |       Put (Unsigned_8'(Unsigned_8'Last)'Image);
0116 |       New_Line;
0117 | 
0118 |       Annotation ("Unsigned_64", "Size");
0119 |       Put (Unsigned_64'(Unsigned_64'Size)'Image);
0120 |       Put_Line (" bits");
0121 |       Annotation ("", "Range");
0122 |       Put (Unsigned_64'(Unsigned_64'First)'Image);
0123 |       Put (" .. ");
0124 |       Put (Unsigned_64'(Unsigned_64'Last)'Image);
0125 |       New_Line;
```
