page 56068 "Posted Visitor Pass List"
{
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Visitors Pass";
    SourceTableView = where(Status = filter(Released));
    PageType = List;
    CardPageId = "Posted Visitor Pass";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Date of visit"; "Date of visit")
                {
                }
                field("Time of visit"; "Time of visit")
                {
                }
                field("Visitor Name"; "Visitor Name")
                {
                }
                field("ID No"; "ID No")
                {
                }
                field(From; From)
                {
                }
            }
        }
    }
}
