page 75227 "Standard Requisition Template"
{
    SourceTable = "Purchase Requisition Template";
    SourceTableView = where("Template Type" = const(Standard));
    PageType = List;
    CardPageId = "Standard Purch Requsition Temp";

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
                field("Procurement Type"; "Procurement Type")
                {
                }
                field("Template Type"; "Template Type")
                {
                }
                field("Effective Date"; "Effective Date")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Primary Region"; "Primary Region")
                {
                }
                field("Primary Directorate"; "Primary Directorate")
                {
                }
                field("Primary Department"; "Primary Department")
                {
                }
                field(Blocked; Blocked)
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Created Date"; "Created Date")
                {
                }
                field("Created Time"; "Created Time")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control19; Outlook)
            {
            }
            systempart(Control20; Notes)
            {
            }
            systempart(Control21; MyNotes)
            {
            }
            systempart(Control22; Links)
            {
            }
        }
    }
}
