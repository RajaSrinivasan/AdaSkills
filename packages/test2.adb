with Ada.Text_Io; use Ada.Text_Io;
with Ada.Integer_Text_Io; use Ada.Integer_Text_Io;
with Ada.Float_Text_Io; use Ada.Float_Text_Io ;
with Ada.Numerics.Float_Random ;

with statistics.dependance ;

procedure test2 is
   gen : Ada.Numerics.Float_Random.Generator ;

   NUMBER_OF_PAIRS : constant := 10000 ;
   
   MIN_HEIGHT : constant Float := 500.0 ;  -- centimeters
   MAX_DIFF : constant Float := 1000.0 ; -- centimeters
   
   heights_father : statistics.samples_type( 1..NUMBER_OF_PAIRS) ;
   heights_son : statistics.samples_type(1..NUMBER_OF_PAIRS) ;
begin
   Put_line("Random sample data");
   Put("Number of Samples =");
   Put(NUMBER_OF_PAIRS) ;
   New_Line ;
   Put(" Min Height = ");
   Put( MIN_HEIGHT ) ;
   Put(" Max difference = ");
   Put( MAX_DIFF ) ;
   New_Line ;

   for idx in 1..NUMBER_OF_PAIRS
   loop
      heights_father( idx ) := MIN_HEIGHT +
	                         MAX_DIFF * 
	                         Ada.Numerics.Float_Random.Random(gen) ;
      heights_son( idx ) := Heights_Father( Idx ) / 2.0 ;
      
   end loop ;
   
   put("Covariance is =");
   put(statistics.dependance.covariance(heights_father, heights_son)) ;
   New_Line ;
   
   put("Correlation Coefficient is =");
   put(statistics.dependance.correlation_coefficient(heights_father, heights_son)) ;
   new_line ;
end test2 ;
