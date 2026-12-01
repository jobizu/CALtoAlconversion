tableextension 50091 "Sales Cue Ext" extends "Sales Cue"
{
    fields
    {
        field(50111; "Registry Files Assigned"; Integer)
        {
            // Field ID 111 in the C/AL database (outside the extension ID range).
            FieldClass = FlowField;
            CalcFormula = count("File Receiving Header" where("Assigned To" = field("User ID Filter"), Status = const(Assigned)));
        }
    }
}
