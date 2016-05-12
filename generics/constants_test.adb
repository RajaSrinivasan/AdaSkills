with Constants ;

procedure Constants_Test is
    Physicalconstants : Constants.Constants_Table_Type ;   
begin
   Constants.Load(Physicalconstants,"physicalconstants.txt");
   Constants.Show(Physicalconstants) ;
end Constants_Test ;
