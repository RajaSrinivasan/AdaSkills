with Ada.Text_Io; use Ada.Text_Io;

with Ada.Calendar; use Ada.Calendar;
with Ada.Calendar.Formatting; --use Ada.Calendar.Formatting;
with Ada.Calendar.Arithmetic; use Ada.Calendar.Arithmetic ;

procedure Bday is
   dob : constant String := "1986-04-01 10:01:01" ;
   dob_time : Ada.Calendar.Time ;
   now : Ada.Calendar.Time := Ada.Calendar.Clock ;
   days_in_year : constant := 365;

   procedure Show_Birthday( dob : Ada.Calendar.Time ; age : Positive) is
      reqbday : Ada.Calendar.Time ;
   begin
      reqbday := dob + Ada.Calendar.Arithmetic.Day_Count( age * days_in_year + age/4 );
      if age mod 4 /= 0
      then
         reqbday := reqbday + Day_Count (1 ) ;
      end if ;
      Put("Birthday at Age "); Put(Positive'Image(age)); 
                        Set_Col(24) ; Put(Ada.Calendar.Formatting.Image(reqbday)); 
                        Set_Col(44) ; Put(Ada.Calendar.Formatting.Day_of_Week(reqbday)'Image); New_Line;
   end Show_Birthday;

begin
   dob_time := Ada.Calendar.Formatting.Value(dob) ;
   Put("Date of Birth"); Set_Col(24); Put( Ada.Calendar.Formatting.Image(dob_time)); New_Line;
   Put("Day of the Week"); Set_Col(24); Put(Ada.Calendar.Formatting.Day_of_Week(dob_time)'Image); New_Line;
   declare
      d : Ada.Calendar.Arithmetic.Day_Count 
            := now - dob_time ;
   begin
      Put("Age (days) "); Set_Col(24); Put(Integer'Image(Integer(d))); New_Line;
      put("   (years) "); Set_Col(24); Put(Integer'Image(Integer(d)/days_in_year)); New_Line;
   end ;
   Show_Birthday(dob_time,40);
   for age in 0..5
   loop
      Show_Birthday(dob_time,50+age*10);
   end loop ;

end Bday;
