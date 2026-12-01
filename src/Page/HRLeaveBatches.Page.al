page 69217 "HR Leave Batches"
{
    SourceTable = "HR Leave Journal Batch";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater(Control1102755000)
            {
                field(Name; Name)
                {
                }
                field(Description; Description)
                {
                }
                field("Posting Description"; "Posting Description")
                {
                }
                field(Type; Type)
                {
                }
            }
        }
    }
}
