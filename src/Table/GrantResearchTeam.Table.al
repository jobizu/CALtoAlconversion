table 65019 "Grant Research Team"
{
    Caption = 'Grant Research Team';
    LookupPageId = "Grant Research Team list";
    DrillDownPageId = "Grant Research Team list";

    fields
    {
        field(1; "Grant Opportunity ID"; Code[30])
        {
            TableRelation = "Grant Funding Application";
            DataClassification = ToBeClassified;
            Description = 'to be linked with Grant Opportunity table';
        }
        field(2; "Researcher ID"; Code[45])
        {
            TableRelation = Resource where("Researcher?" = filter(true));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF Researcher.GET("Researcher ID") THEN BEGIN
                   Name:=Researcher.Name;
                  END;
            end;
        }
        field(3; Name; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Primary Role"; Code[30])
        {
            TableRelation = "Research Team Roles";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF RTMRoles.GET("Primary Role") THEN BEGIN
                  "Role Description":=RTMRoles.Description;
                  END;

                GrantsSetup.RESET;
                GrantsSetup.SETRANGE("Primary Role","Primary Role");
                IF GrantsSetup.FIND('-') THEN BEGIN
                   "Lead Role":=TRUE;
                  END;
            end;
        }
        field(5; "Role Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Grant Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(7; Grantor; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Funding Decision"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Won,Lost';
            OptionMembers = Won,Lost;
        }
        field(9; "Requested Amount(LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Awarded Amount(LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Lead Role"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Grant Opportunity ID")
        {
            Clustered = true;
        }
    }

    var
        Researcher: Record Resource;
        RTMRoles: Record "Research Team Roles";
        GrantsSetup: Record "Grants Setup";
}
