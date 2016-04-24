with Ada.Text_Io ; use Ada.Text_Io ;
with Ada.Integer_Text_Io; Use Ada.Integer_Text_Io ;
package body foods is

   function Create_Meal( max_items : integer := 4 )
                        return foods_pkg.Vector is
   begin
      return foods_pkg.To_Vector ( Ada.Containers.Count_Type(max_items) ) ;
   end Create_Meal ;

   function "="(Left, Right : food_item_type) return boolean is
   begin
      return Left.name = Right.name ;
   end "=" ;

   procedure AddItem( meal : in out foods_pkg.Vector ;
                          item_name : string ;
                     servings : float := 1.0 ) is
      use foods_pkg ;
      ptr : foods_pkg.Cursor ;
      item : food_item_type ;
   begin
      item.name := Trim(To_Unbounded_String(item_name),Ada.Strings.Right) ;
      ptr := foods_pkg.find(foods_database , item) ;
      if ptr = No_Element
      then
         raise Program_Error ;
      end if ;
      item := foods_pkg.Element(ptr) ;
      item.calories := calories_type(servings) * item.calories ;
      item.carbs := carb_content_type(servings) * item.carbs ;
      foods_pkg.append( meal , item ) ;
   end AddItem ;

   function Calories( meal : foods_pkg.Vector ) return calories_type is
      cals : calories_type := Calories_Type(0.0) ;
      procedure Update_Calories( position : foods_pkg.Cursor ) is
      begin
         cals := cals + foods_pkg.Element( position ).calories ;
      end Update_Calories ;
   begin
      foods_pkg.Iterate( meal , Update_Calories'Access ) ;
      return cals ;
   end Calories ;

   function Carbs( meal : foods_pkg.Vector ) return Carb_Content_Type is
      carbs : Carb_Content_type := Carb_Content_Type(0.0) ;
      procedure Update_Carbs( position : foods_pkg.Cursor ) is
      begin
         carbs := carbs + foods_pkg.Element( position ).carbs ;
      end Update_Carbs;
   begin
      foods_pkg.Iterate( meal , Update_Carbs'Access ) ;
      return carbs ;
   end Carbs ;

   procedure Load(filename : string := "food_database.dat") is separate ;

   package carbs_io is new Ada.Text_IO.Fixed_IO( Carb_Content_Type ) ;
   use carbs_io ;

   procedure show(item : food_item_type) is
   begin
      put( to_string(item.name) ) ;
      Set_Col( 35 ) ;
      put( item.carbs ) ;
      Set_Col(45) ;
      put(item.calories) ;
      new_line ;
   end show ;

   procedure show is
   begin
      Put("No of Items in the foods database");
      Put( Integer(Foods_Pkg.Length( Foods_database )) ) ;
      New_Line ;
      show( foods_database ) ;
   end show ;
   procedure show( meal : foods_pkg.Vector )  is
      procedure show( position : foods_pkg.Cursor ) is
      begin
         show(foods_pkg.element( position )) ;
      end show ;
   begin
      Put("Food Item");
      Set_Col(37);
      Put("Carbs");
      Set_Col(50);
      Put("Calories");
      New_Line ;
      foods_pkg.Iterate( meal , show'Access ) ;
   end show ;
begin
   Load ;
end foods ;
