table 69034 "Medical Cover Types"
{
    LookupPageId = "Approved Salary Voucher";
    DrillDownPageId = "Approved Salary Voucher";

    fields
    {
        field(1; Code; Code[20])
        {
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
        }
        field(3; Type; Option)
        {
            OptionMembers = " ","In House",Outsourced;
        }
        field(4; Provider; Code[20])
        {
            TableRelation = Vendor;

            trigger OnValidate()
            begin
                IF vend.GET(Provider) THEN
                BEGIN
                "Name of Provider":=vend.Name;
                END;
            end;
        }
        field(5; "Name of Provider"; Text[50])
        {
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    var
        vend: Record Vendor;
}
