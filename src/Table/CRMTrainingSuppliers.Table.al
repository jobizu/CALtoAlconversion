table 69508 "CRM Training Suppliers"
{

    fields
    {
        field(1; "CRM Training No"; Code[20])
        {
        }
        field(2; "Supplier Vendor No"; Code[20])
        {
            TableRelation = Vendor."No.";

            trigger OnValidate()
            begin
                IF ObjVendor.GET("Supplier Vendor No") THEN
                   BEGIN
                     "Supplier Name":=ObjVendor.Name;
                     END;
            end;
        }
        field(3; "Supplier Name"; Code[50])
        {
        }
        field(4; Narration; Text[100])
        {
        }
        field(5; Cost; Decimal)
        {
        }
    }
    keys
    {
        key(Key1; "CRM Training No", "Supplier Vendor No", Narration)
        {
            Clustered = true;
        }
    }

    var
        ObjVendor: Record Vendor;
}
