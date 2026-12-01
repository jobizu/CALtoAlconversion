page 70117 "Disposal List-Pending Approval"
{
    SourceTable = "Disposal Header";
    SourceTableView = where(Status = const("Pending Approval"));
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
