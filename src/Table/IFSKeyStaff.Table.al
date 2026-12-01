table 70151 "IFS Key Staff"
{
    Caption = 'IFS Key Staff';

    fields
    {
        field(1; "IFS Code"; Code[50])
        {
            TableRelation = "Standard Purchase Code";
            DataClassification = ToBeClassified;
        }
        field(2; "Staff Role Code"; Code[50])
        {
            TableRelation = "Project Role Code"."Project Role Code";
            DataClassification = ToBeClassified;
        }
        field(3; "Title/Designation Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Staff Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Management/Executive Staff,Technical Staff,Consultant,Project Mgt Staff,Site/Delivery Staff,Support Staff,Other';
            OptionMembers = " ","Management/Executive Staff","Technical Staff",Consultant,"Project Mgt Staff","Site/Delivery Staff","Support Staff",Other;
        }
        field(5; "Min No. of Recomm Staff"; Integer)
        {
            DataClassification = ToBeClassified;
            Description = 'Minimum No. of Recommended Staff';
        }
        field(6; "Requirement Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Mandatory,Optional';
            OptionMembers = Mandatory,Optional;
        }
    }
    keys
    {
        key(Key1; "IFS Code", "Staff Role Code")
        {
            Clustered = true;
        }
    }

    var
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
}
