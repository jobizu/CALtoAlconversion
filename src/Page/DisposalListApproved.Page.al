page 70116 "Disposal List-Approved"
{
    SourceTable = "Disposal Header";
    SourceTableView = where(Status = const(Approved));
    PageType = List;
    CardPageId = "Disposal Header";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                }
                field(Title; Title)
                {
                }
                field(Date; Date)
                {
                }
                field(Status; Status)
                {
                }
                field("Reason For Disposal"; "Reason For Disposal")
                {
                }
            }
        }
    }
}
