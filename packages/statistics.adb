-----------------------------------------
--      Package: statistics            --
--      Author: RajaSrinivasan         --
--      Synopsis:                      --
--        Body (implementation) of the --
--        package                      --
-----------------------------------------

with Ada.Numerics.Elementary_Functions ;

package body statistics is
   procedure minmax(samples : samples_type;
                    min_x : out float ;
                    max_x : out float)  is
      first : integer := samples'first ;
      pairs : integer := samples'length / 2 ;
   begin
      min_x := samples( first ) ;
      max_x := samples( first ) ;
      if samples'length rem 2 = 1
      then
         -- odd number of elements
         first := first + 1 ;
      end if ;
      for idx in first .. first + pairs - 1
      loop
         if samples(idx) > samples(idx+pairs)
         then
            if samples(idx) > max_x
            then
               max_x := samples(idx) ;
            end if ;
            if (samples(idx+pairs)) < min_x
            then
               min_x := samples(idx+pairs) ;
            end if ;
         else
            if samples(idx) < min_x
            then
               min_x := samples(idx) ;
            end if ;
            if samples(idx+pairs) > max_x
            then
               max_x := samples(idx+pairs) ;
            end if ;
         end if ;
      end loop ;
   end minmax ;

   function mean(samples : samples_type) return float is
      sum_x : float := 0.0 ;
   begin
      for idx in samples'range
      loop
          sum_x := sum_x + samples(idx) ;
      end loop ;
      return sum_x / float(samples'length) ;
   end mean ;
   function variance(samples : samples_type) return float is
      mean_x : float := mean(samples) ;
      sum_xdsq : float := 0.0 ;
   begin
      for idx in samples'range
      loop
         sum_xdsq := sum_xdsq + (samples(idx) - mean_x) ** 2 ;
      end loop ;
      return sum_xdsq / float(samples'length) ;
   end variance ;
   function standard_deviation(samples : samples_type) return float is
      var_x : float := variance(samples) ;
   begin
      return Ada.Numerics.Elementary_Functions.Sqrt(var_x) ;
   end standard_deviation ;

   function central_moment(samples: samples_type;
                           n : positive ) return float is
      mean_x : float ;
      moment_x : float := 0.0 ;
      n_float : float := float(n) ;
   begin
      if n <= 2
      then
         raise Program_Error ;
      end if ;
      mean_x := mean(samples) ;
      for idx in samples'range
      loop
         moment_x := moment_x + (samples(idx)-mean_x) ** n ;
      end loop ;
      return moment_x/float(samples'length) ;
   end central_moment ;

   function skewness(samples: samples_type) return float is
      skew_x : float ;
      stddev_x : float ;
   begin
      skew_x := central_moment(samples,3) ;
      stddev_x := standard_deviation(samples) ;
      return skew_x / (stddev_x ** 3) ;
   end skewness ;

   function kurtosis(samples: samples_type) return float is
      kurt_x : float ;
      stddev_x : float ;
   begin
      kurt_x := central_moment(samples,4) ;
      stddev_x := standard_deviation(samples) ;
      return kurt_x / (stddev_x ** 4) ;
   end kurtosis ;

end statistics ;
