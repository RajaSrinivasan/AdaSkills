with Interfaces;  use Interfaces;
with Ada.Text_IO; use Ada.Text_IO;

with Ada.Command_Line; use Ada.Command_Line;

with GNAT.Source_Info; use GNAT.Source_Info;


procedure foods is
   verbose : constant Boolean := True;
   myname  : constant String  := Enclosing_Entity;
   marker  : constant String  := "--------- ";

    -- Ref: https://en.wikipedia.org/wiki/Glycemic_index
    type Glycemic_Index is range 0..100 ;
    subtype Low_GI is Glycemic_Index range 0..55 ;
    subtype Medium_GI is Glycemic_Index range 56..69 ;
    subtype High_GI is Glycemic_Index range 70..100 ;

    -- https://www.verywellhealth.com/glycemic-index-chart-for-common-foods-1087476
    Apple_GI : constant Glycemic_Index := 36 ;
    Banana_GI : constant Glycemic_Index := 51 ;
    Chocolate_GI : constant Glycemic_Index := 40 ;
    SoyaBeans_GI : constant Glycemic_Index := 16 ;
    Muesli_GI : constant Glycemic_Index := 57 ;
    WheatRoti_GI  : constant Glycemic_Index := 62 ;
    Watermelon_GI : constant Glycemic_Index := 76 ;
    Cornflakes_GI : constant Glycemic_Index := 81 ;

    type Glycemic_Load is range 0..100 ;
    subtype Low_GL is Glycemic_Load range 0..10 ;
    subtype Medium_GL is Glycemic_Load range 11..19;
    subtype High_GL is Glycemic_Load range 20..100 ;

    Orange_GL : constant Glycemic_Load := 5;
    WhiteBread_GL : constant Glycemic_Load := 10 ;
    Banana_GL : constant Glycemic_Load := 13 ;
    Dates_GL : constant Glycemic_Load := 24 ;
    Spaghetti_GL : constant Glycemic_Load := 20 ;

    subtype Carbohydrate_Serving is float ; -- Grams per serving

    function Load( gi : Glycemic_Index ; cs : Carbohydrate_Serving ) return Glycemic_Load is
    begin
        return Glycemic_Load(Float(gi) * cs / 100.0) ;
    end Load ;

   procedure Annotation (operation : String) is
   begin
      Put (operation);
      Set_Col (24);
      Put (": ");
   end Annotation;

   procedure Annotation (typename : String; attribute : String) is
   begin
      Put (typename);
      Set_Col (24);
      Put (attribute);
      Set_Col (40);
   end Annotation;

    breakfast : Glycemic_Load ;
    lunch : Glycemic_Load ;
    snack : Glycemic_Load ;
    dinner : Glycemic_Load ;

begin
    if verbose
    then
        Put(myname);
    end if ;

    breakfast := Orange_GL + Whitebread_GL ;

    -- codemd: begin segment=Error1 caption=Compile Time Error detection
    -- error: invalid operand types for operator "+"
    -- error: left operand has type "Glycemic_Load" defined at line 30
    -- error: right operand has type "Glycemic_Index" defined at line 15
    --
    -- lunch := Spaghetti_GL + Soyabeans_GI ;
    -- codemd: end


    -- codemd: begin segment=Error2 caption=Compile Time Error detection
    -- error: invalid operand types for operator "*"
    -- error: left operand has type "Glycemic_Load" defined at line 30
    -- error: right operand has type universal real
    -- lunch := breakfast * 2.0 ;
    -- codemd: end
    
    lunch := breakfast + breakfast ;
    snack := Load( Watermelon_GI , 10.0 );
    dinner := Load( soyabeans_GI , 15.0 );

    Annotation("breakfast"); Put_Line(breakfast'Image);
    Annotation("lunch"); Put_Line(lunch'Image);
    Annotation("snack"); Put_Line(snack'Image);
    Annotation("dinner"); Put_Line(dinner'Image);

    -- codemd: begin segment=Attribs caption=Attributes
    Annotation ("Glycemic_Index", "Size");
    Put (Integer'(Glycemic_Index'Size)'Image);
    Put_Line (" bits");

    Annotation ("", "Machine_Size");
    Put (Integer'(Glycemic_Index'Machine_Size)'Image);
    Put_Line (" bits");

    Annotation ("", "Range");
    Put (Glycemic_Index'(Glycemic_Index'First)'Image);
    Put (" .. ");
    Put (Glycemic_Index'(Glycemic_Index'Last)'Image);
    New_Line;
    -- codemd: end
    
end foods; 