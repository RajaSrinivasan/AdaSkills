-- codemd: begin segment=Library caption=Predefined Library Support
with Ada.Text_IO; use Ada.Text_IO;

with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Ada.Short_Integer_Text_IO;
with Ada.Short_Short_Integer_Text_IO;

with Ada.Float_Text_IO; use Ada.Float_Text_IO;
with Ada.Long_Float_Text_IO;
with Ada.Long_Long_Float_Text_IO;

with Ada.Command_Line; use Ada.Command_Line;
with Ada.Strings.Fixed;

with GNAT.Source_Info; use GNAT.Source_Info;
-- codemd: end

procedure dtypes is
   verbose : constant Boolean := True;
   myname  : constant String  := Enclosing_Entity;
   marker  : constant String  := "--------- ";

   procedure Annotation (typename : String; attribute : String) is
   begin
      Put (typename);
      Set_Col (24);
      Put (attribute);
      Set_Col (40);
   end Annotation;

   procedure Integer_Types is
      myname : constant String := Enclosing_Entity;
   begin
      if verbose then
         Put (marker);
         Put_Line (myname);
      end if;
      Annotation ("Integer", "Size");
      Put (Integer'(Integer'Size)'Image);
      Put_Line (" bits");
      Annotation ("Integer", "Range");
      Put (Integer'(Integer'First)'Image);
      Put (" .. ");
      Put (Integer'(Integer'Last)'Image);
      New_Line;

      Annotation ("Short_Integer", "Size");
      Put (Integer'(Short_Integer'Size)'Image);
      Put_Line (" bits");
      Annotation ("Short_Integer", "Range");
      Put (Integer (Short_Integer'First)'Image);
      Put (" .. ");
      Put (Integer (Short_Integer'Last)'Image);
      New_Line;

      Annotation ("Short_Short_Integer", "Size");
      Put (Integer'(Short_Short_Integer'Size)'Image);
      Put_Line (" bits");
      Annotation ("Short_Short_Integer", "Range");
      Put (Integer (Short_Short_Integer'First)'Image);
      Put (" .. ");
      Put (Integer (Short_Short_Integer'Last)'Image);
      New_Line;

   end Integer_Types;

   procedure Float_Types is
      myname : constant String := Enclosing_Entity;
   begin
      if verbose then
         Put (marker);
         Put_Line (myname);
      end if;
      Annotation ("Float", "Size");
      Put (Integer'(Float'Size)'Image);
      Put_Line (" bits");
      Annotation ("Float", "Range");
      Put (Float'(Float'First)'Image);
      Put (" .. ");
      Put (Float'(Float'Last)'Image);
      New_Line;
      Annotation ("Float", "Model_Small");
      Put (Float'(Float'Model_Small)'Image);
      New_Line;

      Annotation ("Long_Float", "Size");
      Put (Integer'(Long_Float'Size)'Image);
      Put_Line (" bits");
      Annotation ("Long_Float", "Range");
      Put (Long_Float'(Long_Float'First)'Image);
      Put (" .. ");
      Put (Long_Float'(Long_Float'Last)'Image);
      New_Line;
      Annotation ("Float", "Model_Small");
      Put (Long_Float'(Long_Float'Model_Small)'Image);
      New_Line;

      Annotation ("Long_Long_Float", "Size");
      Put (Integer'(Long_Long_Float'Size)'Image);
      Put_Line (" bits");
      Annotation ("Long_Long_Float", "Range");
      Put (Long_Long_Float'(Long_Long_Float'First)'Image);
      Put (" .. ");
      Put (Long_Long_Float'(Long_Long_Float'Last)'Image);
      New_Line;
      Annotation ("Float", "Model_Small");
      Put (Long_Long_Float'(Long_Long_Float'Model_Small)'Image);
      New_Line;

   end Float_Types;

   procedure Enumeration_Types is
      myname : constant String := Enclosing_Entity;
   begin
      if verbose then
         Put (marker);
         Put_Line (myname);
      end if;
      Annotation ("Character", "Size");
      Put (Integer'(Character'Size)'Image);
      Put_Line (" bits");
      Annotation ("Boolean", "Size");
      Put (Integer'(Boolean'Size)'Image);
      Put_Line (" bits");
      Annotation ("Boolean", "Machine_Size");
      Put (Integer'(Boolean'Machine_Size)'Image);
      Put_Line (" bits");

   end Enumeration_Types;

   procedure Unsigned_Types is
      myname : constant String := Enclosing_Entity;
   begin
      if verbose then
         Put (marker);
         Put_Line (myname);
      end if;
   end Unsigned_Types;

begin
   if verbose then
      Put (myname);
      Put (" ");
      Put (File);
      Put (" ");
      Put ("Compiled ");
      Put (Compilation_Date);
      Put (" ");
      Put (Compilation_Time);
      New_Line;
   end if;
   Integer_Types;
   Float_Types;
   Enumeration_Types;
   Unsigned_Types;
end dtypes;
