with Ada.Text_Io; use Ada.Text_Io ;
with Ada.Float_Text_Io; use Ada.Float_Text_Io ;
with GNAT.Regpat ; use GNAT.Regpat ;

package body Constants is
   
   function Create( Filename : String ) return Constants_Table_Type is
      Table : Constants_Table_Type ;
   begin
      return Table ;
   end Create ;
   
   procedure Save( File : Ada.Text_Io.File_Type ;
		   Const : access Constant_Type ) is
   begin
      Put( File , To_String(Const.Name) ) ;
      Put( File , ":" ) ;
      Put( File , To_String(Const.Description) ) ;
      Put( File , ":" ) ;
      Put( File , To_String(Const.Units) ) ;
      Put( File , ":" ) ;
      Put( File , Const.Value ) ;
      New_Line( File ) ;
   end Save ;
   
   SavingFile : File_Type ;
   procedure Save( Position : Constants_Table_Pkg.Cursor ) is
      Const : aliased Constant_Type ;
   begin
      Const := Constants_Table_Pkg.Element( Position ) ;
      Save( SavingFile , Const'Access ) ;
   end Save ;
   
   procedure Save( Table : Constants_Table_TYpe ;
		   Filename : String ) is
   begin
      Create(SavingFile,Out_File,Filename) ;
      Constants_Table_Pkg.Iterate( Constants_Table_Pkg.Map( Table ) , Save'Access ) ;
      Close(SavingFile) ;
   end Save ;
   
   Commentlinepat : Pattern_Matcher := Compile ("\w*\#.*");
   Constantpat    : Pattern_Matcher := Compile( "(\w+)\s*\:\s*(.*)\s*\:\s*(.+)\s*\:\s*(.+)\s*\;" ) ;
   procedure Load( Table : in out Constants_Table_Type ;
		   Filename : String ) is
      Constfile : File_Type ;
      Line : String (1..132) ;
      Linelen : Natural ;
      procedure ProcessLine( Inpline : String ) is
	 Matched : Match_Array (0 .. 4 );
	 Const : Constant_Type ;
      begin
	 if Match( Commentlinepat , Inpline )
	 then
	    Put("Found Comment : ");
	    Put_Line( Inpline ) ;
	    return ;
	 end if ;	 
	 Match( Constantpat , Inpline , matched) ;
	 if Matched(1) /= No_match
	 then
	    Put("Name : "); Put_Line( Inpline( Matched(1).First .. Matched(1).Last ) ) ;
	    Put("Desc : "); Put_Line( Inpline( Matched(2).First .. Matched(2).Last ) ) ;
	    Put("Units: "); Put_Line( Inpline( Matched(3).First .. Matched(3).Last ) ) ;	    
	    Put("Value: "); Put_Line( Inpline( Matched(4).First .. Matched(4).Last ) ) ;
	    Const.Name := To_Unbounded_String(Inpline( Matched(1).First .. Matched(1).Last ) );
	    Const.Description := To_Unbounded_String(Inpline( Matched(2).First .. Matched(2).Last ) );	    
	    Const.Units := To_Unbounded_String(Inpline( Matched(3).First .. Matched(3).Last )) ;
	    Const.Value := Float'Value(Inpline( Matched(4).First .. Matched(4).Last )) ;
	    Constants_Table_Pkg.Insert( Constants_Table_Pkg.Map(Table) , Key => Const.Name , New_Item => Const ) ;
	 end if ;
      end ProcessLine ;
   begin
      Put("Loading constants from "); Put_Line(Filename) ;
      Open(Constfile,In_File,Filename) ;
      while not End_Of_File(Constfile)
      loop
	 Get_Line(Constfile, Line , Linelen) ;
	 ProcessLine( Line(1..Linelen) ) ;
      end loop ;
      Close(Constfile) ;
   end Load ;
   
   function Get( Table : Constants_Table_Type ;
		 Name : String )
	       return Constant_Type is
      Const : Constant_Type ;
   begin
      Const := Constants_Table_Pkg.Element( Constants_Table_Pkg.Map(Table) , To_Unbounded_String(Name) ) ;
      return Const ;
   end Get ;

   procedure Add( Table : in out Constants_Table_Type ;
		  Const : Constant_Type ) is
   begin
      Constants_Table_Pkg.Insert( Constants_Table_Pkg.Map(Table) ,
				  Key => Const.Name ,
				  New_Item => Const ) ;
   end Add ;
   
   procedure Update( Table : in out Constants_Table_Type ;
		     Const : Constant_Type ) is
   begin
      null ;
   end Update ;
   
   procedure Show( Const : Constant_Type ) is
   begin
      Put( To_String(Const.Name) ) ;
      Set_Col( 10 ) ;
      Put( To_String(Const.Description) ) ;
      Set_Col( 40 );
      Put( To_String(Const.Units) ) ;
      Set_Col( 60 ) ;
      Put( Const.Value ) ;
      New_Line ;
   end Show ;
   
   procedure Show( Position : Constants_Table_Pkg.Cursor ) is
      Const : Constant_Type ;
   begin
      Const := Constants_Table_Pkg.Element( Position ) ;
      Show( Const ) ;
   end Show ;
   
   
   procedure Show( Table : Constants_Table_Type ) is
   begin
      Constants_Table_Pkg.Iterate( Constants_Table_Pkg.Map(Table) , Show'Access ) ;
   end Show ;
   
   
   function Equal( Left, Right : Constant_Type ) return Boolean is
   begin
      return Ada.Strings.Unbounded."="( Left.Name , Right.Name ) ;
   end Equal ;
   
   function LessThan( Left, Right : Constant_Type ) return Boolean is
   begin
      return Ada.Strings.Unbounded."<"( Left.Name , Right.Name ) ;
   end LessThan ;
   
end Constants ;
