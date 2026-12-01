tableextension 50089 "Accounting Services Cue Ext" extends "Accounting Services Cue"
{
    fields
    {
        field(50029; "Approved Imprest Memo"; Integer)
        {
            // Field ID 29 in the C/AL database (outside the extension ID range).
            FieldClass = FlowField;
            CalcFormula = count("Imprest Memo" where(Status = const(Released), Posted = const(false)));
        }
        field(50030; "Open Imprest Requisitions"; Integer)
        {
            // Field ID 30 in the C/AL database (outside the extension ID range).
            FieldClass = FlowField;
            CalcFormula = count(Payments where("Document Type" = const(Imprest), Status = const(Open), Posted = const(false)));
        }
        field(50031; "Posted Purchase Invoice"; Integer)
        {
            // Field ID 31 in the C/AL database (outside the extension ID range).
            FieldClass = FlowField;
            CalcFormula = count("Purch. Inv. Header");
        }
        field(50032; "Approved Staff claims"; Integer)
        {
            // Field ID 32 in the C/AL database (outside the extension ID range).
            FieldClass = FlowField;
            CalcFormula = count(Payments where("Document Type" = const("Staff Claims"), Status = const(Released)));
        }
    }
}
