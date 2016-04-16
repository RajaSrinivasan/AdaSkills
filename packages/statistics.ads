package statistics is
   type samples_type is
     array (natural range <>)
     of float ;
   procedure minmax(samples : samples_type;
                    min_x : out float ;
                    max_x : out float) ;
   function mean(samples : samples_type)
                return float ;
   function variance(samples : samples_type)
                    return float ;
   function standard_deviation(samples : samples_type)
                              return float ;
   function skewness(samples: samples_type)
                    return float ;
   function kurtosis(samples: samples_type)
                    return float ;
private
   function central_moment(samples: samples_type;
                           n : positive )
                          return float ;
end statistics ;
