tableextension 50002 "G/L Entry Ext" extends "G/L Entry"
{
    fields
    {
        field(50000; "Vendor Name"; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Vendor.Name where("No." = field("Source No.")));
        }
        field(70000; "Procurement Plan"; Code[10])
        {
            TableRelation = "Procurement Header".No;
            DataClassification = ToBeClassified;
        }
        field(70001; "Procurement Plan Item"; Code[10])
        {
            TableRelation = "Procurement Plan 1"."Plan Item No" where("Plan Year" = field("Procurement Plan"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin

                  /* ProcurementPlan.RESET;
                  ProcurementPlan.SETRANGE(ProcurementPlan."Plan Item No","Procurement Plan Item");
                 IF ProcurementPlan.FIND('-') THEN BEGIN
                 IF ProcurementPlan."Procurement Type"=ProcurementPlan."Procurement Type"::Goods THEN BEGIN
                   Type:=Type::Item;
                   No:=ProcurementPlan."No.";
                 END;
                 IF ProcurementPlan."Procurement Type"<>ProcurementPlan."Procurement Type"::Service THEN BEGIN
                  Type:=Type::"Non Stock";
                  No:=ProcurementPlan."Source of Funds";
                 END;
                   "Budget Line":=ProcurementPlan."Source of Funds";
                    Description:=ProcurementPlan."Item Description";
                   "Unit of Measure":=ProcurementPlan."Unit of Measure";
                   "Unit Price":=ProcurementPlan."Unit Price";
                 END;
                */
            end;
        }
        field(70002; "Employee No."; Code[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Imprest Voucher Lines"."Account No." where(No = field("External Document No.")));
        }
        field(70003; "Employee Name."; Text[200])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Imprest Voucher Lines"."Account Name" where(No = field("External Document No.")));
        }
    }
}
