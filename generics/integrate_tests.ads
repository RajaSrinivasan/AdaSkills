with AUnit ; use AUnit ;
with AUnit.Test_Cases ; use AUnit.Test_Cases ;

package integrate_Tests is
    type integrate_Test is new Test_Cases.Test_Case with null record ;   
    procedure Register_Tests( T : in out integrate_Test );
    function Name( T : integrate_Test ) return Message_String ;
    procedure Test_integrate( T : in out Test_Cases.Test_Case'Class ) ;
end integrate_Tests ;
