with Ada.Text_Io; use Ada.Text_Io;
with Ada.Integer_Text_Io; use Ada.Integer_Text_Io ;
with Ada.Float_Text_Io; use Ada.Float_Text_Io ;

with Ada.Numerics.Float_Random ;

with statistics ;

procedure test1 is
   gen : Ada.Numerics.Float_Random.Generator ;
   NUMBER_OF_SAMPLES : constant := 10000 ;
   MAX_HEIGHT : constant Float := 200.0 ;
   heights : statistics.samples_type( 1..NUMBER_OF_SAMPLES ) ;
   min_x, max_x : float ;
begin
   
   Put_line("Random sample data");
   Put("Number of Samples =");
   Put(NUMBER_OF_SAMPLES) ;
   Put(" Max Height = ");
   Put( MAX_HEIGHT ) ;
   New_Line ;
   
   for idx in 1..NUMBER_OF_SAMPLES
   loop
      heights( idx ) := MAX_HEIGHT * 
	                Ada.Numerics.Float_Random.Random(gen) ;
   end loop ;

   
   statistics.minmax( heights , min_x , max_x ) ;
   put("Min ="); put(min_x) ;
   put("; Max ="); put(max_x) ;
   new_line ;
   
   put("Mean = ");
   put(statistics.mean(heights)) ;
   new_line ;
   
   put("Variance = ") ;
   put(statistics.variance(heights)) ;
   new_line ;
   
   put("Std Deviation = ");
   put(statistics.standard_deviation(heights)) ;
   new_line ;
   
   put("Skewness = ");
   put(statistics.skewness(heights)) ;
   new_line ;
   
   put("Kurtosis = ");
   put(statistics.kurtosis(heights)) ;
   new_line ;
   
end test1 ;
