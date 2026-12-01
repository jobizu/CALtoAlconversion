tableextension 50030 "Work Type Ext" extends "Work Type"
{
    fields
    {
        field(57000; Rate; Decimal)
        {
        }
        field(57001; Category; Option)
        {
            OptionCaption = ' ,Project Team,Machines,Labour';
            OptionMembers = " ","Project Team",Machines,Labour;
            Description = '//Work Type Category';
        }
        field(57002; "G/L Account"; Code[20])
        {
            TableRelation = "G/L Account";
        }
    }
}
