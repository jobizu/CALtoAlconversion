tableextension 50012 "Invoice Post. Buffer Ext" extends "Invoice Post. Buffer"
{
    fields
    {
        field(50000; "Posting Description"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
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
        field(70002; "Responsibility Center"; Code[10])
        {
            TableRelation = "Responsibility Center";
            DataClassification = ToBeClassified;
            Caption = 'Responsibility Center';
        }
    }
}
