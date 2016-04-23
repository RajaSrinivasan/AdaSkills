with Ada.Text_Io ; use Ada.Text_Io ;
with Ada.Integer_Text_Io; Use Ada.Integer_Text_Io ;

separate ( foods )
procedure Load(filename : string := "food_database.dat") is
   use Ada.Strings.Unbounded ;
   food_db : file_type ;

   item_name : string(1..30) ;
   item_name_length : natural ;

   package carbs_io is new Ada.Text_IO.Fixed_IO( Carb_Content_Type ) ;
   use carbs_io ;

   Char : Character ;
   End_Of_Name : constant Character := ':' ;
   Food_Item : Food_Item_Type ;
   tempint : integer ;
begin
   open( food_db , in_file , filename ) ;
   while not end_of_file(food_db)
   loop
      --
      -- First read the food item name which is terminated
      -- by a special character. Thus can be of a variable length
      Item_Name_Length := 0;
      while not End_Of_File(Food_Db)
      loop
         Get(Food_Db,Char) ;
         if Char = End_Of_Name
         then
            exit ;
         end if ;
         Item_Name_Length := Item_Name_Length + 1 ;
         if Item_Name_Length <= Item_Name'Length
         then
            Item_Name(Item_Name_Length) := Char ;
         end if ;
      end loop ;
      Food_Item.Name := Trim(
			       To_Unbounded_String(Item_Name(1..Item_Name_Length))
			     , Ada.Strings.Right) ;
      -- Now we can read the rest of the items
      -- each just separated by a space
      Get( Food_Db , Food_Item.Carbs ) ;

      Get( Food_Db , tempint ) ;
      food_item.calories := tempint ;

       Get( Food_Db , tempint ) ;
      food_item.glycemic_index := tempint ;

      -- An item has been assembled
      -- Add it to the database
      Foods_Pkg.Append( Foods_Database , Food_Item ) ;
      if verbose
      then
         show( food_item ) ;
      end if ;
   end loop ;
   close( food_db ) ;
end Load ;
