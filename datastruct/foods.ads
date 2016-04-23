with Ada.Strings.Unbounded ; use Ada.Strings.Unbounded ;
with Ada.Containers.Vectors ;
with Ada.Text_IO ;

package foods is
   verbose : boolean := false ;
   type carb_content_type is delta 0.1         -- gms
        range 0.0 .. 250.0 ;
   subtype glycemic_index_type is integer range 1..100 ;  -- Just a number
   subtype calories_type is integer range 0..5000 ;       -- Calories or kJ                                               --
   -- Each item's measurements are specified per serving
   type food_item_type is
      record
         name : Unbounded_String ;             -- Name is not case sensitive
         carbs : carb_content_type ;
         calories : calories_type ;
         glycemic_index : glycemic_index_type := glycemic_index_type'last ;
      end record ;
   type items_in_database_type is range 1..256 ;
   function "="(Left, Right : food_item_type) return boolean ;

   package foods_pkg is new Ada.Containers.Vectors( items_in_database_type , food_item_type , "=" ) ;

   -- Create a meal container. It is just an array of food items
   -- except multiplied by the serving count/size
   function Create_Meal( max_items : integer := 4 )
                        return foods_pkg.Vector ;
   procedure AddItem( meal : in out foods_pkg.Vector ;
                      item_name : string ;
                      servings : float := 1.0 ) ;
   function Calories( meal : foods_pkg.Vector ) return calories_type ;
   function Carbs( meal : foods_pkg.Vector ) return carb_content_type ;

   procedure show ;
   procedure show( meal : foods_pkg.Vector ) ;

private
   foods_database : foods_pkg.Vector ;
   procedure Load (filename : string := "food_database.dat") ;
   procedure show( item : food_item_type ) ;
end foods ;
