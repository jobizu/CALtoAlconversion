page 69156 "Training Needs-Submitted"
{
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = "Training Needs";
    SourceTableView = sorting("No.") where(Status = const(Submitted));
    PageType = List;
    CardPageId = "Training Needs Card s";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Need Source"; "Need Source")
                {
                }
                field(Qualification; Qualification)
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("Duration Units"; "Duration Units")
                {
                }
                field(Duration; Duration)
                {
                }
                field(Source; Source)
                {
                }
                field(Provider; Provider)
                {
                }
                field("Cost Of Training"; "Cost Of Training")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000014; Notes)
            {
            }
            systempart(Control1000000015; MyNotes)
            {
            }
            systempart(Control1000000016; Links)
            {
            }
        }
    }
}
