table 56054 "ICT Officers Category Mapping"
{
    DataCaptionFields = UserName, "Help Desk Category", "Region Name";
    Caption = 'ICT Officers Category Mapping';
    LookupPageId = "ICT Helpdesk Office Mapping";
    DrillDownPageId = "ICT Helpdesk Office Mapping";

    fields
    {
        field(1; UserName; Code[100])
        {
            TableRelation = "User Setup";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                UserSetup.RESET;
                UserSetup.SETRANGE("User ID",UserName);
                IF UserSetup.FINDSET THEN BEGIN
                  "Employee No":=UserSetup."User Employee No.";
                  END
            end;
        }
        field(2; "Help Desk Category"; Code[10])
        {
            TableRelation = "ICT Helpdesk Category";
            DataClassification = ToBeClassified;
        }
        field(3; "Region Code"; Code[30])
        {
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = filter(Region));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF ObjRC.GET("Region Code") THEN
                  "Region Name":=ObjRC.Name;
            end;
        }
        field(4; "Region Name"; Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(5; "User Feedbback Duration"; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Assined Issue Duration"; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(7; Assigned; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Employee No"; Text[100])
        {
            TableRelation = Resource."No.";
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; UserName)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; UserName, "Help Desk Category", "Region Name")
        {
        }
    }

    var
        ObjRC: Record "Responsibility Center";
        UserSetup: Record "User Setup";
}
