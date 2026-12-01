table 80020 "Strategy Workplan Lines"
{

    fields
    {
        field(1; No; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Strategy Plan ID"; Code[50])
        {
            TableRelation = "Corporate Strategic Plans".Code;
            DataClassification = ToBeClassified;
        }
        field(3; "Activity ID"; Code[50])
        {
            TableRelation = "Strategic Initiative".Code where("Strategic Plan ID" = field("Strategy Plan ID"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                StrategicInt.RESET;
                StrategicInt.SETRANGE(Code,"Activity ID");
                IF StrategicInt.FIND('-') THEN BEGIN
                  Description:=StrategicInt.Description;
                  END;
            end;
        }
        field(4; Description; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Imported Annual Target Qty"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Remainder:="Imported Annual Target Qty" MOD 4;
                 "Q1 Target":=("Imported Annual Target Qty"-Remainder)/4+Remainder;
                 "Q2 Target":=("Imported Annual Target Qty"-Remainder)/4;
                 "Q3 Target":=("Imported Annual Target Qty"-Remainder)/4;
                 "Q4 Target":=("Imported Annual Target Qty"-Remainder)/4;
            end;
        }
        field(6; "Imported Annual Budget Est."; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Q1 Budget":=ROUND("Imported Annual Budget Est."*("Q1 Target"/"Imported Annual Target Qty"),0.01,'=');
                "Q2 Budget":=ROUND("Imported Annual Budget Est."*("Q2 Target"/"Imported Annual Target Qty"),0.01,'=');
                "Q3 Budget":=ROUND("Imported Annual Budget Est."*("Q3 Target"/"Imported Annual Target Qty"),0.01,'=');
                "Q4 Budget":=ROUND("Imported Annual Budget Est."*("Q4 Target"/"Imported Annual Target Qty"),0.01,'=');
            end;
        }
        field(7; "Primary Directorate"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Directorate));
            DataClassification = ToBeClassified;
        }
        field(8; "Primary Department"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Department));
            DataClassification = ToBeClassified;
        }
        field(9; "Q1 Target"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Q1 Budget"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Q2 Target"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Q2 Budget"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Q3 Target"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Q3 Budget"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Q4 Target"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Q4 Budget"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Entry Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Planned,Actual';
            OptionMembers = Planned,Actual;
        }
        field(18; "Year Reporting Code"; Code[10])
        {
            TableRelation = "Annual Reporting Codes".Code;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; No, "Strategy Plan ID", "Activity ID")
        {
            Clustered = true;
        }
    }

    var
        StrategicInt: Record "Strategic Initiative";
        QQuantity: Integer;
        Remainder: Integer;
}
