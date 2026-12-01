table 56203 "Appraisal  Period"
{
    LookupPageId = "Appraisal Period";
    DrillDownPageId = "Appraisal Period";

    fields
    {
        field(1; Period; Code[20])
        {
        }
        field(2; Comments; Text[250])
        {
        }
        field(3; "Start Date"; Date)
        {
        }
        field(4; "End Date"; Date)
        {
        }
        field(5; "Created By"; Code[100])
        {
            Editable = false;
        }
        field(6; "Date Created"; Date)
        {
            Editable = false;
        }
        field(7; "Time created"; Time)
        {
            Editable = false;
        }
    }
    keys
    {
        key(Key1; Period)
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        "Created By" := USERID;
        "Date Created" := TODAY;
        "Time created" := TIME;
    end;
}
