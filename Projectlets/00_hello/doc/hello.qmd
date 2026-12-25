# Hello World

This chapter is based on the projectlet:

- 01_hello

In the grand old tradition of [learning programming](https://bit.ly/3V6KjNc), we start with our version of the hello world. Our journey commences with the understanding of the predefined language environment, particularly those features that scientific computation will rely upon. Printouts to the terminal, basic data types and their features, simple numerical functions are the subject of the projectlets in this chapter. 

## Applications

## Hello - Basic environment

The environmetal setup for this simple scientific application is shown in simple example. Constants **pi** and **e** are illustrated in this application. The text output of these values using **Put** shows the conversion to a data type **Float** suggesting that the constants could be converted to other data types as well.

{{< include ../.codemd/helloworld.md >}}

This generates the output:

{{< include ../.codemd/log_hello.md >}}

## Dtypes - Fundamental Data Types

Learning programming in ***Strongly typed*** languages like Ada, requires a good understanding of the fundamental data types supported by the language. In this projectlet **dtypes** some key predefined data types are illustrated with their **characteristics** or **attributes**. The attributes can be directely accessed as illustrated. The execution logs provides the specifics for the data types:

### Integer (signed) types

{{< include ../.codemd/IntTypes.md >}}

and the execution:

{{< include ../.codemd/log_dtypes_int.md >}}

### Unsigned Integer types

{{< include ../.codemd/UnsTypes.md >}}

and the execution:

{{< include ../.codemd/log_dtypes_uns.md >}}

### Floating Point types

{{< include ../.codemd/FloatTypes.md >}}

and the execution:

{{< include ../.codemd/log_dtypes_float.md >}}

### String type

{{< include ../.codemd/StrType.md >}}

and the execution:

{{< include ../.codemd/log_dtypes_str.md >}}

### Enumeration types

{{< include ../.codemd/EnumTypes.md >}}

and the execution:

{{< include ../.codemd/log_dtypes_enum.md >}}
