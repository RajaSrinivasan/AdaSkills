package body statistics.dependance is

   function Covariance( x : samples_type ;
                        y : samples_type )
                       return float is
      mean_x,
      mean_y : float ;
      cov_xy : float := 0.0 ;
      exp_x, exp_y : float := 0.0 ;
   begin
      if x'length /= y'length
      then
         raise Program_Error ;
      end if ;
      mean_x := mean(x) ;
      mean_y := mean(y) ;

      for x_idx in x'range
      loop
         exp_x := (x(x_idx) - mean_x) ;
         exp_y := (y(x_idx) - mean_y) ;
         cov_xy := cov_xy + exp_x * exp_y ;
      end loop ;
      cov_xy := cov_xy / float(x'length) ;
      return cov_xy ;
   end Covariance ;

   function Correlation_Coefficient( x : samples_type ;
                                     y : samples_type )
                                    return float is
      stddev_x,
      stddev_y : float ;
      cov_xy : float ;
   begin
      cov_xy := covariance(x,y) ;
      stddev_x := standard_deviation(x) ;
      stddev_y := standard_deviation(y) ;
      return cov_xy / (stddev_x * stddev_y) ;
   end Correlation_Coefficient ;
end statistics.dependance ;
