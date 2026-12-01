page 56134 "ICT Inventory List"
{
    Editable = false;
    SourceTable = "ICT Inventory";
    PageType = List;
    CardPageId = "ICT Inventory";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Sub-Type"; "Sub-Type")
                {
                    Caption = 'Category';
                }
                field("Current Assigned Division/Unit"; "Current Assigned Division/Unit")
                {
                    Caption = 'Department';
                }
                field("ICT Asset Category"; "ICT Asset Category")
                {
                    Caption = 'Subcategory';
                }
                field("Serial No."; "Serial No.")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control11; Outlook)
            {
            }
            systempart(Control12; Notes)
            {
            }
            systempart(Control13; MyNotes)
            {
            }
            systempart(Control14; Links)
            {
            }
        }
    }
}
