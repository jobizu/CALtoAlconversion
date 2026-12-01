page 56063 "Visitor Pass List"
{
    SourceTable = "Visitors Pass";
    SourceTableView = where(Status = filter(<> Released));
    PageType = List;
    CardPageId = "Visitor Pass";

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
                field("Last Modified By User ID"; "Last Modified By User ID")
                {
                }
            }
        }
    }
}
