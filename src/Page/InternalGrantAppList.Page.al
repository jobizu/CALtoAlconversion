page 59052 "Internal Grant App List"
{
    Editable = false;
    SourceTable = "Internal Grants Application";
    PageType = List;
    CardPageId = "Internal Grant App Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                }
                field("Fund Opportunity"; "Fund Opportunity")
                {
                }
                field("Fund Name"; "Fund Name")
                {
                    Editable = false;
                }
                field("PI No"; "PI No")
                {
                }
                field("PI Name"; "PI Name")
                {
                    Editable = false;
                }
                field("Amount Applied"; "Amount Applied")
                {
                }
                field("Application Send"; "Application Send")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
    }
}
