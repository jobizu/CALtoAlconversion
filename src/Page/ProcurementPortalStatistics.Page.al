page 70155 "Procurement Portal Statistics"
{
    SourceTable = "Eprocurement Statistics";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Entry No"; "Entry No")
                {
                    Editable = false;
                }
                field("Vendor No"; "Vendor No")
                {
                    Editable = false;
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("Vendor Email"; "Vendor Email")
                {
                }
                field("Procurement Process"; "Procurement Process")
                {
                    Editable = false;
                }
                field("Document No"; "Document No")
                {
                    Editable = false;
                }
                field("Current Step"; Step)
                {
                    Editable = false;
                }
                field("Last Modified Date"; "Last Modified Date")
                {
                    Editable = false;
                }
                field("Sumitted Date"; "Sumitted Date")
                {
                    Editable = false;
                }
                field(Submitted; Submitted)
                {
                    Editable = false;
                }
            }
        }
    }
}
