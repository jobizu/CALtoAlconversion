page 59137 "File Allocation Entries Lst"
{
    Editable = false;
    SourceTable = "File Allocation Entries";
    PageType = List;
    CardPageId = "File Allocation Entries Crd";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Entry No"; "Entry No")
                {
                }
                field("Assign User ID"; "Assign User ID")
                {
                }
                field("Employee No"; "Employee No")
                {
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field(Remarks; Remarks)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control17; Outlook)
            {
            }
            systempart(Control18; Notes)
            {
            }
            systempart(Control19; MyNotes)
            {
            }
            systempart(Control20; Links)
            {
            }
        }
    }
}
