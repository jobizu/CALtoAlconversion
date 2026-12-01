table 70209 "Tender Addendum Bidder"
{

    fields
    {
        field(1; "Addendum Notice No."; Code[20])
        {
            TableRelation = "Tender Addendum Notice"."Addendum Notice No.";
            DataClassification = ToBeClassified;
        }
        field(2; "IFS No."; Code[20])
        {
            TableRelation = "Standard Purchase Code".Code;
            DataClassification = ToBeClassified;
        }
        field(3; "Vendor No."; Code[20])
        {
            TableRelation = Vendor."No.";
            DataClassification = ToBeClassified;
        }
        field(4; "Vendor Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Primary Email"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Addendum e-Notice Sent"; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7; "e-Notice Sent Date/Time"; DateTime)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "Addendum Notice No.", "Vendor No.")
        {
            Clustered = true;
        }
    }
}
