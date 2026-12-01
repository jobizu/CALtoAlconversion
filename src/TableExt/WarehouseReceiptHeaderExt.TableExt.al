tableextension 50083 "Warehouse Receipt Header Ext" extends "Warehouse Receipt Header"
{
    fields
    {
        field(51000; "Inspection Completed?"; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = -exist("Goods & Services Inspection" where("No." = field("No."), Decision = filter(" " | Rejected), "Vendor Shipment No." = field("Vendor Shipment No.")));
            Editable = false;
        }
        field(51001; "Source No."; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Warehouse Receipt Line"."Source No." where("No." = field("No.")));
            Caption = 'Source No.';
            Editable = false;
        }
        field(51002; "Source Document"; Option)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Warehouse Receipt Line"."Source Document" where("No." = field("No.")));
            Caption = 'Source Document';
            OptionCaption = ',Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,Inbound Transfer';
            OptionMembers = " ","Sales Order","  ","   ","Sales Return Order","Purchase Order","    ","     ","Purchase Return Order","Inbound Transfer";
            Editable = false;
        }
        field(51003; "Inspection Team Setup?"; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = exist("Goods & Services Inspection" where("No." = field("No."), "Vendor Shipment No." = field("Vendor Shipment No.")));
            Editable = false;
        }
    }
}
