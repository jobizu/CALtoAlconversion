table 70003 "Procurement Category Header"
{

    fields
    {
        field(1; "Fiscal Year"; Code[10])
        {
            TableRelation = "G/L Budget Name";
        }
        field(2; Category; Code[10])
        {
            TableRelation = "Supplier Category";

            trigger OnValidate()
            begin
                IF CategoryRec.GET(Category) THEN
                BEGIN
                 "Category Name":=CategoryRec.Description;
                END;
            end;
        }
        field(3; "Category Name"; Text[250])
        {
        }
        field(4; "No of Prequalified Suppliers"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Prequalified Suppliers1" where("Fiscal Year" = field("Fiscal Year"), Category = field(Category)));
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "Fiscal Year", Category)
        {
            Clustered = true;
        }
        key(Key2; Category)
        {
        }
    }

    var
        CategoryRec: Record "Supplier Category";
}
