-----------------------------------------
--      Package: statistics            --
--      Author: RajaSrinivasan         --
--      Synopsis:                      --
--        Specification of the package --
-----------------------------------------

package statistics is
   
   type samples_type is
     array (natural range <>)
     of float ;
   
   -- minmax computes the minimum and maximum of
   -- the samples
   procedure minmax(samples : samples_type;
                    min_x : out float ;
                    max_x : out float) ;
   function mean(samples : samples_type)
                return float ;
   function variance(samples : samples_type)
                    return float ;
   function standard_deviation(samples : samples_type)
                              return float ;
   
   -- Skewness is the 3rd standardized moment
   -- Ref: https://En.Wikipedia.Org/Wiki/Skewness
   function skewness(samples: samples_type)
                    return float ;
   
   -- kurtosis is the 4th standardized moment
   -- Ref: https://en.wikipedia.org/wiki/Kurtosis
   function kurtosis(samples: samples_type)
                    return float ;
private
   -- central_moment computes the central moment
   -- which can be used by the implementations of the
   -- functions skewness and kurtosis.
   -- Since this is private, the function is not
   -- directly accessible by the clients of this package
   function central_moment(samples: samples_type;
                           n : positive )
                          return float ;
end statistics ;
