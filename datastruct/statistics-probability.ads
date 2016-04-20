package statistics.probability is
   type probability_type is new float range 0.0 .. 1.0 ;
   type transition_matrix_type is
     array (natural range <> ,
             natural range <>) of probability_type ;
   function Valid(mat : transition_matrix_type)
                  return boolean ;
   procedure load(filename : string ;
                     mat : out transition_matrix_type ) ;
   procedure show(mat : transition_matrix_type ) ;
end statistics.probability ;
