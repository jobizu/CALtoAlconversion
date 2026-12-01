table 70129 "Project Staff Template Qualifi"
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
        field(4; "Qualification Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',PhD,Masters,Post-Graduate Diploma,Undergraduate,HND-Diploma,Diploma,A-Level,O-Level,Professional Certification';
            OptionMembers = " ",PhD,Masters,"Post-Graduate Diploma",Undergraduate,"HND-Diploma",Diploma,"A-Level","O-Level","Professional Certification";
        }
        field(7; "Minimum Qualification Req"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'Minimum Qualification Requirements';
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
