page 69111 "Job Responsibilites"
{
    SourceTable = "Job Responsiblities";
    SourceTableView = sorting("Entry No.") order(ascending);
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Entry No."; "Entry No.")
                {
                }
                field(Responsibility; Responsibility)
                {
                }
                field(Remarks; Remarks)
                {
                }
            }
        }
    }
}
