table 72028 "Eprocurement Statistics"
{

    fields
    {
        field(1; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(5; "Vendor No"; Code[30])
        {
            TableRelation = Vendor;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Vendor.RESET;
                Vendor.SETRANGE("No.",Rec."Vendor No");
                IF Vendor.FINDFIRST THEN BEGIN
                    "Vendor Name" := Vendor.Name;
                   "Vendor Email" := Vendor."E-Mail";

                  END;
            end;
        }
        field(6; "Vendor Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Vendor Email"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Procurement Process"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Registration,Vendor Registration,EOI Response,RFQ Response,ITT Response,Negotiations/Contract,Transactional,Portal Registration,Password Reset';
            OptionMembers = " ",Registration,Prequalification,"EOI Response","RFQ Response","ITT Response","Negotiations/Contract",Transactional,"Portal Registration","Password Reset";
        }
        field(15; "Document No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(16; Step; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Last Modified Date"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Sumitted Date"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(19; Submitted; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry No")
        {
            Clustered = true;
        }
    }

    var
        Vendor: Record Vendor;
}
