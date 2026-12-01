table 70082 "Procurement Category Product"
{

    fields
    {
        field(1; "Category ID"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Item No"; Code[30])
        {
            TableRelation = Item."No.";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                ItemCode.RESET;
                ItemCode.SETRANGE("No.","Item No");
                IF ItemCode.FINDSET THEN BEGIN
                  Description:=ItemCode.Description;
                  "Unit of Measure":=ItemCode."Base Unit of Measure";
                  END;
            end;
        }
        field(3; Description; Text[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(4; "Unit of Measure"; Code[20])
        {
            TableRelation = "Unit of Measure";
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "Category ID", "Item No")
        {
            Clustered = true;
        }
    }

    var
        ItemCode: Record Item;
}
