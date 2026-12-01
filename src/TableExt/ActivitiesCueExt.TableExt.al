tableextension 50090 "Activities Cue Ext" extends "Activities Cue"
{
    fields
    {
        field(50015; "User ID Filter"; Code[50])
        {
            // Field ID 15 in the C/AL database (outside the extension ID range).
            FieldClass = FlowFilter;
            Caption = 'User ID Filter';
        }
        field(50111; "Registry Files Assigned"; Integer)
        {
            // Field ID 111 in the C/AL database (outside the extension ID range).
            FieldClass = FlowField;
            CalcFormula = count("File Receiving Header" where("Assigned To" = field("User ID Filter"), Status = const(Assigned)));
        }
    }
}
