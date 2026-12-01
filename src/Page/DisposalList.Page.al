page 70110 "Disposal List"
{
    SourceTable = "Disposal Header";
    SourceTableView = where(Status = const(Open));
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
