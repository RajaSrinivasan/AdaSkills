
with Ada.Text_Io ; use Ada.Text_Io ;
with Ada.Complex_Text_Io ;
with Ada.Float_Text_Io ; use Ada.Float_Text_Io ;
with Ada.Numerics.Elementary_Functions ; 
     use Ada.Numerics.Elementary_Functions ;

with AUnit.Assertions ; use AUnit.Assertions ;
with float_integrate ;

package body integrate_tests is  -- [template/$]

   procedure Register_Tests( T : in out integrate_Test ) is
       use AUnit.Test_Cases.Registration ;
    begin
       Register_Routine( T , Test_integrate'access , "integrate Test") ;
    end Register_Tests ;

    function Name( T : integrate_Test ) return Message_String is
    begin
        return Format("integrate Tests") ; 
    end Name ;

    function f1( t : float ) return float is
       f : float ;
    begin
        f := cos(t) +
             sqrt( 1.0 + t**2) *
                sin(t) ** 3 *
                cos(t) ** 3 ;
        return f;
    end f1 ;

    procedure Test_integrate( T : in out Test_Cases.Test_Case'Class ) is
       Y : float ;
       EPSILON : constant float := 0.1e-3 ;
    begin
       Y := float_integrate.Newton_Coates_5(
                                             - Ada.numerics.pi / 4.0 ,
                                               Ada.numerics.pi / 4.0 ,
                                               f1'access ) ;
       -- Put(Y) ;
       -- Put(Ada.Numerics.Elementary_Functions.sqrt(2.0)) ;
       -- new_line ;

       Assert( abs((Y - sqrt(2.0))) < EPSILON ,
                "Integral of function is sqrt(2.0)");

    end test_integrate ;

end integrate_tests ;
