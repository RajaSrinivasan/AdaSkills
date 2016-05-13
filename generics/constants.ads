with Ada.Strings.Unbounded ; use Ada.Strings.Unbounded ;
with Ada.Containers.Ordered_Maps ;

package Constants is
   
   type Constant_Type is
   record
      Name : Unbounded_String ;
      Description : Unbounded_String := Null_Unbounded_String ;
      Units : Unbounded_String := Null_Unbounded_String ;
      Value : Float ;
   end record ;
   
   function Equal( Left, Right : Constant_Type ) return Boolean ;
   function LessThan( Left, Right : Constant_Type ) return Boolean ;
        
   package Constants_Table_Pkg is new Ada.Containers.Ordered_Maps
     (
      Key_Type => Unbounded_String ,
      Element_Type => Constant_Type ,
      "=" => Equal ,
      "<" => Ada.Strings.Unbounded."<"
     ) ;
   
   type Constants_Table_Type is new Constants_Table_Pkg.Map with null record ;
   
   function Create( Filename : String ) return Constants_Table_Type ;
   procedure Save( Table : Constants_Table_Type ;
		   Filename : String ) ;
   procedure Load( Table : in out Constants_Table_Type ;
		   Filename : String ) ;
   
   function Get( Table : Constants_Table_Type ;
		 Name : String )
	       return Constant_Type ;
   procedure Add( Table : in out Constants_Table_Type ;
		  Const : Constant_Type ) ;
   procedure Update( Table : in out Constants_Table_Type ;
		     Const : Constant_Type ) ;
   procedure Show( Const : Constant_Type ) ;
   procedure Show( Table : Constants_Table_Type ) ;

end Constants ;
