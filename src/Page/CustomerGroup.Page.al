page 56087 "Customer Group"
{
    SourceTable = "Customer Group &  Mode";
    SourceTableView = where("Customer Group" = filter(true));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field(Blocked; Blocked)
                {
                }
                field("Customer Group"; "Customer Group")
                {
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Customer Group" := TRUE;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        "Customer Group" := TRUE;
    end;
}
