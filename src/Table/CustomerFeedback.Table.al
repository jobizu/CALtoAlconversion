table 58200 "Customer Feedback"
{

    fields
    {
        field(1; No; Code[20])
        {
        }
        field(2; "Customer Name"; Text[250])
        {
        }
        field(3; "Feedback Date"; Date)
        {
        }
        field(4; Description; Text[250])
        {
        }
        field(5; "Action"; Text[250])
        {
        }
        field(6; "Created By"; Code[100])
        {
            Editable = false;
        }
        field(7; "Date created"; Date)
        {
            Editable = false;
        }
        field(8; "Time created"; Time)
        {
            Editable = false;
        }
    }
    keys
    {
        key(Key1; No)
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        "Created By" := USERID;
        "Date created" := TODAY;
        "Time created" := TIME;
        "Feedback Date" := TODAY;
    end;
}
