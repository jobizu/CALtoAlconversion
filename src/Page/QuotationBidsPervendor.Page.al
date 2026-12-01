page 70113 "Quotation Bids Per vendor"
{
    SourceTable = "Quotation Bids Per Line 1";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Type; Type)
                {
                    Editable = false;
                }
                field(No; No)
                {
                    Visible = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    Editable = false;
                }
                field("Unit Price"; "Unit Price")
                {
                    Editable = false;
                }
                field(Amount; Amount)
                {
                    Editable = false;
                }
                field("Quoted Amount"; "Quoted Amount")
                {
                }
            }
        }
    }
}
