table 56057 "ICT Helpdesk Escalation Matrix"
{
    LookupPageId = "Escalation Matrix";
    DrillDownPageId = "Escalation Matrix";

    fields
    {
        field(1; "Officer Name"; Code[100])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                UserManagement.ValidateUserID("Officer Name");
            end;

            trigger OnLookup()
            begin

                UserManagement.LookupUserID("Officer Name");
            end;
        }
        field(2; "Reports To Officer Name"; Code[100])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                UserManagement.LookupUserID("Reports To Officer Name");
            end;

            trigger OnLookup()
            begin
                UserManagement.LookupUserID("Reports To Officer Name");
            end;
        }
        field(3; "Category Head"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Category Code"; Code[50])
        {
            TableRelation = "ICT Helpdesk Category".Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                ICTHelpdeskCategory.RESET;
                ICTHelpdeskCategory.SETRANGE(ICTHelpdeskCategory.Code,"Category Code");
                IF ICTHelpdeskCategory.FINDSET THEN BEGIN
                  Description:=ICTHelpdeskCategory.Description;
                  "Category Head":=ICTHelpdeskCategory."Category Head";
                  END;
            end;
        }
        field(5; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Reports To Officer Name")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Officer Name", "Reports To Officer Name")
        {
        }
    }

    var
        UserManagement: Codeunit "User Management";
        ICTHelpdeskCategory: Record "ICT Helpdesk Category";
}
