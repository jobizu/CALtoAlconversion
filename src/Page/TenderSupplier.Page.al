page 70030 "Tender Supplier"
{
    SourceTable = "Tender Suppliers";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Supplier Name"; "Supplier Name")
                {
                }
                field(Awarded; Awarded)
                {
                }
                field(Remarks; Remarks)
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000008)
            {
                Caption = 'Supplier Selection';
                action(Action1000000009)
                {
                    Caption = 'Generate Order';

                    trigger OnAction()
                    begin
                        CreateQuote(Rec);
                    end;
                }
            }
        }
    }
}
