page 69510 "Lead list"
{
    Editable = false;
    SourceTable = "General Equiries.";
    SourceTableView = where(Send = const(false));
    PageType = List;
    CardPageId = "Lead card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                }
                field("First Name"; "First Name")
                {
                }
                field(SurName; SurName)
                {
                }
                field("Last Name"; "Last Name")
                {
                }
                field(Status; Status)
                {
                }
                field("ID No"; "ID No")
                {
                }
                field("Lead Status"; "Lead Status")
                {
                    Editable = false;
                }
            }
        }
    }
}
