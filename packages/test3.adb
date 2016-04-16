with Ada.Text_Io; use Ada.Text_Io;
with Ada.Float_Text_Io; use Ada.Float_Text_Io ;
with Ada.Command_Line ;
with statistics.random ;
procedure test3 is
   -- This program prints out a list of random numbers with a Weibull distribution
   -- The number of random numbers, scale and shape parameters are obtained
   -- from the command line
begin
   if Ada.Command_Line.Argument_Count /= 3
   then
      Put_Line("usage:");
      Put_Line("        test3 no_of_numbers scale shape");
      return ;
   end if ;
   declare
      n : integer := integer'value( ada.command_line.argument(1) ) ;
      scale : float := float'value( ada.command_line.argument(2) ) ;
      shape : float := float'value( ada.command_line.argument(3) ) ;
   begin
      for i in 1..n
      loop
         put(statistics.random.Weibull( scale , shape ) );
         new_line ;
      end loop;
   end ;
end test3 ;
