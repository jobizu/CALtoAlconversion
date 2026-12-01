page 69520 "CRM Training Suppliers"
{
    SourceTable = "CRM Training Suppliers";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Supplier Vendor No"; "Supplier Vendor No")
                {
                    Caption = 'Trainer/Supplier No';
                }
                field("Supplier Name"; "Supplier Name")
                {
                    Editable = false;
                }
                field(Narration; Narration)
                {
                }
                field(Cost; Cost)
                {
                }
            }
        }
    }
}
