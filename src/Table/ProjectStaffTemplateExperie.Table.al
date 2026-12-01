table 70128 "Project Staff Template Experie"
{
    Caption = 'Project Staff Template Experience';

    fields
    {
        field(1; "Key Staff Template ID"; Code[50])
        {
            TableRelation = "Project Key Staff Template";
            DataClassification = ToBeClassified;
        }
        field(2; "Project Role Code"; Code[50])
        {
            TableRelation = "Project Role Code"."Project Role Code";
            DataClassification = ToBeClassified;
        }
        field(3; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(4; "Experience Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',General Experience,Specialized Experience,Training Experience,No. of Handled Projects,Other Experience';
            OptionMembers = " ","General Experience","Specialized Experience","Training Experience","No. of Handled Projects","Other Experience";
        }
        field(5; "Minimum Years of Experience"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Minimum Experience Req"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'Minimum Experience Requirements';
        }
    }
    keys
    {
        key(Key1; "Key Staff Template ID", "Project Role Code", "Entry No")
        {
            Clustered = true;
        }
    }

    var
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
}
