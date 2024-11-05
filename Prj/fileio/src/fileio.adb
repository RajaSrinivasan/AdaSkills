with Ada.Text_IO;      use Ada.Text_IO;
with Ada.Command_Line; use Ada.Command_Line;
with GNAT.Source_Info; use GNAT.Source_Info;

procedure fileio is

   verbose         : constant Boolean := True;
   myname          : constant String  := Enclosing_Entity;
   MAX_LINE_LENGTH : constant         := 256;
   procedure linecount is
      use Ada;
      myname : constant String := Enclosing_Entity;
      procedure linecount (fn : String) is
         txtfile    : Text_IO.File_Type;
         line       : String (1 .. MAX_LINE_LENGTH);
         linelength : Natural;
         num_lines  : Integer := 0;
      begin
         Text_IO.Open (txtfile, Text_IO.In_File, fn);
         while not Text_IO.End_Of_File (txtfile) loop
            Get_Line (txtfile, line, linelength);
            num_lines := num_lines + 1;
         end loop;
         Close (txtfile);
         Put ("File ");
         Put (fn);
         Put (" has ");
         Put (num_lines'Image);
         Put_Line (" lines");
      end linecount;
   begin
      if verbose then
         Put_Line (myname);
      end if;
      for f in 2 .. Argument_Count loop
         linecount (Argument (f));
      end loop;
   end linecount;

   procedure list is
      myname : constant String := Enclosing_Entity;
   begin
      if verbose then
         Put_Line (myname);
      end if;
   end list;

   procedure search is
      myname : constant String := Enclosing_Entity;
   begin
      if verbose then
         Put_Line (myname);
      end if;
   end search;

begin
   if verbose then
      Put_Line (myname);
   end if;
   if Argument_Count >= 1 then
      declare
         operation : constant String := Argument (1);
      begin
         if operation = "lc" or operation = "linecount" then
            linecount;
         elsif operation = "ls" or operation = "list" then
            list;
         elsif operation = "find" or operation = "search" then
            search;
         else
            Put (operation);
            Put_Line (" is not a supported command");
         end if;
      end;
   else
      Put_Line ("usage: fileio <operation> file1 file2 ...");
   end if;
end fileio;
