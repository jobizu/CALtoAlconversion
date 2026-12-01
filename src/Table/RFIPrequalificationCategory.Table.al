table 70085 "RFI Prequalification Category"
{
    LookupPageId = "RFI Prequalification Category";
    DrillDownPageId = "RFI Prequalification Category";

    fields
    {
        field(1; "Document No"; Code[20])
        {
            TableRelation = "Request For Information";
            NotBlank = true;
            Description = 'Linked to Invitation For Prequalification Table';
        }
        field(2; "Prequalification Category ID"; Code[80])
        {
            TableRelation = "Procurement Category".Code;
            DataClassification = ToBeClassified;
            Description = 'Linked to Prequalification Category Table';

            trigger OnValidate()
            begin
                ProcCategories.RESET;
                ProcCategories.SETRANGE(Code,"Prequalification Category ID");
                IF ProcCategories.FINDSET THEN BEGIN
                  Description:=ProcCategories.Description;
                  "Procurement Type":=ProcCategories."Procurement Type";
                  END;
            end;
        }
        field(3; Description; Text[250])
        {
        }
        field(4; Amount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Period Start Date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'Indicate the Prequalification Start Date (To define period of prequalification of the vendor)';
        }
        field(6; "Period End Date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'Indicate the Prequalification End Date (To define period of prequalification of the vendor)';
        }
        field(7; "Submission Start Date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'To determine earliest Date when potential bidders can submit their prequalification proposals';
        }
        field(8; "Submission Start Time"; Time)
        {
            DataClassification = ToBeClassified;
            Description = 'To determine earliest Time when potential bidders can submit their prequalification proposals';
        }
        field(9; "Submission End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Submission End Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Applicable Location"; Code[20])
        {
            DataClassification = ToBeClassified;
            Description = 'This shall be populated automatically based on selected prequalification categories (This guides the vendor on the drop off locations)';
        }
        field(12; "Restricted RC"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'Linked to Responsibility Center Table (Operating Unit Type field). However, it shall be populated based on the selected Prequalification Category';
        }
        field(13; "Restricted RC Type"; Code[10])
        {
            TableRelation = "Responsibility Center"."Operating Unit Type";
            DataClassification = ToBeClassified;
        }
        field(14; "Restricted RC Code"; Code[10])
        {
            TableRelation = "Responsibility Center".Code;
            DataClassification = ToBeClassified;
        }
        field(15; "No. of Submissions"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("IFP Response Line" where("Procurement Category" = field("Prequalification Category ID"), "RFI Document No." = field("Document No")));
            Description = 'Calcfield that counts the total number of submissions made against a specific IFP';
        }
        field(16; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Invitation For Prequalification,EOI Invitation';
            OptionMembers = " ","Invitation For Prequalification","EOI Invitation";
        }
        field(17; "Special Group Reservation"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Procurement Type"; Code[30])
        {
            TableRelation = "Procurement Types".Code;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document Type", "Document No", "Prequalification Category ID")
        {
            Clustered = true;
        }
    }

    var
        ProcCategories: Record "Procurement Category";
}
