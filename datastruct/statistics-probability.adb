with Ada.Text_IO ; use Ada.Text_IO ;

package body statistics.probability is
   package Probability_Text_Io is new 
     Ada.Text_IO.Float_IO( probability_type ) ;
   use Probability_Text_Io ;
   tolerance : constant probability_type := 1.0e-3 ;
   function Valid(mat : transition_matrix_type) return boolean is
      prob : probability_type ;
   begin
      if mat'length(1) /= mat'length(2)
      then
         raise Program_Error ;
      end if ;

      for row in mat'range(1)
      loop
         prob := probability_type'first ;
         for col in mat'range(2)
         loop
            prob := prob + mat(row,col) ;
         end loop ;
         if abs(prob - probability_type'last) > tolerance
         then
            return false ;
         end if ;
      end loop ;
      return true ;
   exception
         when others => return false ;
   end Valid ;
   procedure load(filename : string ;
                  mat : out transition_matrix_type ) is
      input_file : file_type ;
      row,col : natural ;
   begin
      open(input_file , in_file , filename ) ;
      row := mat'first(1) ;
      col := mat'first(2) ;
      while not end_of_file(input_file)
      loop
         get( item => mat(row,col) , file => input_file ) ;
         col := col + 1 ;
         if col > mat'last(2)
         then
            row := row + 1 ;
            col := mat'first(2) ;
         end if ;
      end loop ;
      close(input_file) ;
   end load ;
   procedure show(mat : transition_matrix_type ) is
   begin
      for r in mat'range(1)
      loop
         for c in mat'range(2)
         loop
            put( mat(r,c) ) ;
            put ( " " ) ;
         end loop ;
         new_line ;
      end loop ;
   end show ;
end statistics.probability ;
