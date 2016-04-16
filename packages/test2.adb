with Ada.Text_Io; use Ada.Text_Io;
with Ada.Float_Text_Io; use Ada.Float_Text_Io ;
with Ada.Numerics.Float_Random ;

with statistics.dependance ;

procedure test2 is
   gen : Ada.Numerics.Float_Random.Generator ;
   -- Heights in centimeters
   heights_father : statistics.samples_type( 1..100 ) ;
   heights_son : statistics.samples_type(1..100) ;
begin
   for idx in 1..100
   loop
      heights_father( idx ) := 200.0 * Ada.Numerics.Float_Random.Random(gen) ;
      heights_son( idx ) := 150.0 * Ada.Numerics.Float_Random.Random(gen) ;
      put( heights_father(idx) ) ; put (" , ") ;
      put( heights_son(idx) ) ;
      new_line ;
   end loop ;
   put("Covariance is =");
   put(statistics.dependance.covariance(heights_father, heights_son)) ;

   put("; Correlation Coefficient is =");
   put(statistics.dependance.correlation_coefficient(heights_father, heights_son)) ;
   new_line ;
end test2 ;
