with Ada.Integer_Text_IO ; use Ada.Integer_Text_IO ;
with Ada.Text_IO; use Ada.Text_IO ;

with statistics.probability ;
procedure markov is
   num_states : integer := 3 ;
   transitions : statistics.probability.transition_matrix_type( 1..num_states , 1 .. num_states ) ;
   type Persons_type is  array (1..num_states) of integer ;
   persons : Persons_Type
     := ( 1200 , 1300 , 500 ) ;

   procedure cycle is
      next_cycle : Persons_Type := (others => 0) ;
   begin
      for statefrom in 1..num_states
      loop
         for statenext in 1..num_states
         loop
            next_cycle( statenext ) :=
              integer( float(persons(statefrom)) *
                       float(transitions(statefrom,statenext)) +
                       float(next_cycle(statenext)))  ;
         end loop ;
      end loop ;
      persons := next_cycle ;
   end cycle ;
begin
   statistics.probability.load( "tmatrix.dat" , transitions ) ;
   statistics.probability.show( transitions ) ;
   for cyc in 1..20
   loop
      cycle ;
      if cyc rem 2 = 0
      then
         put("After "); put(cyc) ; put(" cycles : ");
         for p in persons'range
           loop
              put( persons(p) ) ; put (" ") ;
           end loop ;
         new_line ;
      end if ;
   end loop ;
end markov ;
