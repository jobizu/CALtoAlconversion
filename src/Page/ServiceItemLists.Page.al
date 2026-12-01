page 50085 "Service Item Lists"
{
    SourceTable = "Service Items";
    PageType = List;
    CardPageId = "Service Item Cards";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Service Code"; "Service Code")
                {
                    Enabled = false;
                    Editable = false;
                }
                field("Service Name"; "Service Name")
                {
                    Enabled = false;
                    Editable = false;
                }
                field("G/L Account"; "G/L Account")
                {
                    Enabled = false;
                    Editable = false;
                }
                field("G/L Account Name"; "G/L Account Name")
                {
                    Enabled = false;
                    Editable = false;
                }
                field("No. Series"; "No. Series")
                {
                    Visible = false;
                }
                field(Capex; Capex)
                {
                    Editable = false;
                }
            }
        }
    }
}
