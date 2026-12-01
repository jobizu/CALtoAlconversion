page 70027 "Supplier Selection"
{
    SourceTable = "Supplier Selection1";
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
                field("Receipt No."; "Receipt No.")
                {
                }
                field(Date; Date)
                {
                }
                field(Receiver; Receiver)
                {
                }
                field(Awarded; Awarded)
                {
                }
                field(Comments; Comments)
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
