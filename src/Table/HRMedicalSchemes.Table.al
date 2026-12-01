table 69244 "HR Medical Schemes"
{

    fields
    {
        field(1; "Scheme No"; Code[10])
        {
        }
        field(2; "Medical Insurer"; Code[50])
        {
            TableRelation = Vendor."No.";

            trigger OnValidate()
            begin

                Insurer.RESET;
                Insurer.SETRANGE(Insurer."No.","Medical Insurer");
                 IF Insurer.FIND('-') THEN BEGIN
                "Insurer Name":=Insurer.Name;

                 END;
            end;
        }
        field(3; "Scheme Name"; Text[250])
        {
        }
        field(4; "In-patient limit"; Decimal)
        {
        }
        field(5; "Out-patient limit"; Decimal)
        {
        }
        field(6; "Area Covered"; Text[30])
        {
        }
        field(7; "Dependants Included"; Boolean)
        {
        }
        field(8; Comments; Text[100])
        {
        }
        field(9; "Insurer Name"; Text[250])
        {
        }
        field(10; Dental; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(11; Optical; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Maternity CS"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Maternity Normal"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Scheme No")
        {
            Clustered = true;
        }
    }

    var
        Insurer: Record Vendor;
}
