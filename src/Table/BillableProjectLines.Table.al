table 65046 "Billable Project Lines"
{

    fields
    {
        field(1; "Project Billable ID"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Job No."; Code[20])
        {
            TableRelation = Job;
            DataClassification = ToBeClassified;
            Caption = 'Job No.';
            NotBlank = true;
        }
        field(3; "Job Task No."; Code[20])
        {
            TableRelation = "Job Planning Line"."Job Task No." where("Job No." = field("Job No."));
            DataClassification = ToBeClassified;
            Caption = 'Job Task No.';
            NotBlank = true;

            trigger OnValidate()
            begin
                JobPlanningLines.RESET;
                JobPlanningLines.SETRANGE("Job No.","Job No.");
                JobPlanningLines.SETRANGE("Job Task No.","Job Task No.");
                IF JobPlanningLines.FIND('-') THEN BEGIN
                  INIT;
                    "Line Number":=JobPlanningLines."Line No.";
                    "Original Line Type":="Original Line Type"::Budget;
                    "Original Type":="Original Type"::Resource;
                    "Billing Line Type":="Billing Line Type"::Billable;
                    "Billing Type":="Billing Type"::"G/L Account";
                    Qty:=JobPlanningLines.Quantity;
                    "Unit Price":=JobPlanningLines."Unit Cost";
                    "Unit Price (LCY)":=JobPlanningLines."Unit Cost (LCY)";
                    "Billing Price":=JobPlanningLines."Unit Cost";
                    "Billing Price(LCY)":=JobPlanningLines."Unit Cost (LCY)";
                    "Original Description":=JobPlanningLines.Description;
                  INSERT(TRUE);
                  END;
            end;
        }
        field(4; "Original Line Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Budget,Billable,Both Budget and Billable';
            OptionMembers = Budget,Billable,"Both Budget and Billable";
        }
        field(5; "Billing Line Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Budget,Billable,Both Budget and Billable';
            OptionMembers = Budget,Billable,"Both Budget and Billable";
        }
        field(6; "Original Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Resource,Item,G/L Account,Text';
            OptionMembers = Resource,Item,"G/L Account",Text;
        }
        field(7; "Billing Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Resource,Item,G/L Account,Text';
            OptionMembers = Resource,Item,"G/L Account",Text;
        }
        field(8; "Original Description"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Billing Description"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(10; Qty; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Unit Price"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Billing Price"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Project Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Fixed Price Billing,Time & Material';
            OptionMembers = "Fixed Price Billing","Time & Material";
        }
        field(21; "Line Number"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Document No.';

            trigger OnValidate()
            begin
                //ValidateModification(xRec."Document No." <> "Document No.");
            end;
        }
        field(23; "Unit Price (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Unit Price (LCY)';
            Editable = false;
            AutoFormatType = 2;

            trigger OnValidate()
            begin
                /*ValidateModification(xRec."Unit Price (LCY)" <> "Unit Price (LCY)");

                InitRoundingPrecisions;
                "Unit Price" := ROUND(
                    CurrExchRate.ExchangeAmtLCYToFCY(
                      "Currency Date","Currency Code",
                      "Unit Price (LCY)","Currency Factor"),
                    UnitAmountRoundingPrecisionFCY);
                UpdateAllAmounts;
                */
            end;
        }
        field(24; "Budget Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Original,Revised,Suplementary';
            OptionMembers = Original,Revised,Suplementary;
            Description = 'Added for Project Procurement Plan';
        }
        field(25; "Job Budget Templates"; Code[100])
        {
            TableRelation = "Job Budget Templates";
            DataClassification = ToBeClassified;
            Description = 'Added for Project Procurement Plan';
        }
        field(26; "Billing Price(LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(27; "No."; Code[20])
        {
            TableRelation = if ("Billing Type" = const("G/L Account")) "G/L Account"."No." where(Blocked = const(false), "Direct Posting" = const(true));
            DataClassification = ToBeClassified;
            Caption = 'No.';
        }
    }
    keys
    {
        key(Key1; "Project Billable ID", "Job No.", "Job Task No.", "Project Type", "Line Number")
        {
            Clustered = true;
        }
    }

    var
        JobPlanningLines: Record "Job Planning Line";
}
