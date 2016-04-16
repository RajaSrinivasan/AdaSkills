with Ada.Text_Io; use Ada.Text_Io;
with Ada.Float_Text_Io; use Ada.Float_Text_Io ;
with Ada.Numerics.Float_Random ;

with statistics ;
procedure test1 is
   gen : Ada.Numerics.Float_Random.Generator ;
   -- Heights in centimeters
   heights : statistics.samples_type( 1..100 ) ;
   min_x, max_x : float ;
begin
   for idx in 1..100
   loop
      heights( idx ) := 200.0 * Ada.Numerics.Float_Random.Random(gen) ;
   end loop ;
   statistics.minmax( heights , min_x , max_x ) ;
   put_line("For the random sample data");
   put("Min ="); put(min_x) ;
   put("; Max ="); put(max_x) ;
   put("; Mean = ");
   put(statistics.mean(heights)) ;
   put(" ; Variance = ") ;
   put(statistics.variance(heights)) ;
   put(" ; Std Deviation = ");
   put(statistics.standard_deviation(heights)) ;
   new_line ;
   put("Skewness = ");
   put(statistics.skewness(heights)) ;
   put("; Kurtosis = ");
   put(statistics.kurtosis(heights)) ;
   new_line ;
end test1 ;
