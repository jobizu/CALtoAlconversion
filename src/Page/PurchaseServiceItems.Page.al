page 50084 "Purchase Service Items"
{
    SourceTable = "Document Approval Delegation";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Service Code"; "Service Code")
                {
                }
                field("Service Name"; "Service Name")
                {
                }
                field("G/L Account"; "G/L Account")
                {
                }
                field("G/L Account Name"; "G/L Account Name")
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field(Capex; Capex)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control10; Notes)
            {
            }
            systempart(Control11; Links)
            {
            }
        }
    }
}
