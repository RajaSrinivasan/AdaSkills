```{.ada .bg-beige #lst-patterns lst-cap="Integer Types"}
File : dtypes.adb

0043 |       Annotation ("Integer", "Size");
0044 |       Put (Integer'(Integer'Size)'Image);
0045 |       Put_Line (" bits");
0046 |       Annotation ("", "Range");
0047 |       Put (Integer'(Integer'First)'Image);
0048 |       Put (" .. ");
0049 |       Put (Integer'(Integer'Last)'Image);
0050 |       New_Line;
0051 | 
0052 |       Annotation ("Short_Integer", "Size");
0053 |       Put (Integer'(Short_Integer'Size)'Image);
0054 |       Put_Line (" bits");
0055 |       Annotation ("", "Range");
0056 |       Put (Integer (Short_Integer'First)'Image);
0057 |       Put (" .. ");
0058 |       Put (Integer (Short_Integer'Last)'Image);
0059 |       New_Line;
0060 | 
0061 |       Annotation ("Short_Short_Integer", "Size");
0062 |       Put (Integer'(Short_Short_Integer'Size)'Image);
0063 |       Put_Line (" bits");
0064 |       Annotation ("", "Range");
0065 |       Put (Integer (Short_Short_Integer'First)'Image);
0066 |       Put (" .. ");
0067 |       Put (Integer (Short_Short_Integer'Last)'Image);
0068 |       New_Line;
0069 | 
0070 |       Annotation ("Long_Integer", "Size");
0071 |       Put (Long_Integer'(Long_Integer'Size)'Image);
0072 |       Put_Line (" bits");
0073 |       Annotation ("", "Range");
0074 |       Put (Long_Integer (Long_Integer'First)'Image);
0075 |       Put (" .. ");
0076 |       Put (Long_Integer (Long_Integer'Last)'Image);
0077 |       New_Line;
0078 | 
```
