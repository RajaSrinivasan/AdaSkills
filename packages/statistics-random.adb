with Ada.numerics.Float_Random ; use Ada.Numerics.Float_Random ;
with Ada.Numerics.Elementary_Functions; use Ada.Numerics.Elementary_Functions ;
package body statistics.random is
   gen : Generator ;
   function Weibull( scale : float ;
                       shape : float )
                    return float is
      x : Uniformly_Distributed := Ada.Numerics.Float_Random.Random(gen) ;
   begin
      return ((-1.0/scale)*Log(1.0-x))**(1.0/shape) ;
   end Weibull ;
end statistics.random ;
