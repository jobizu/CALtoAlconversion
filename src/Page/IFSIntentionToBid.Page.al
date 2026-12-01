page 75133 "IFS Intention To Bid"
{
    Caption = 'Recurring Purchase Lines';
    SourceTable = "Standard Vendor Purchase Code";
    DataCaptionFields = "Vendor No.";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Vendor No."; "Vendor No.")
                {
                    ToolTip = 'Specifies the number of the vendor to which the standard purchase code is assigned.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field(Code; Code)
                {
                    ToolTip = 'Specifies a standard purchase code from the Standard Purchase Code table.';
                    ApplicationArea = Suite;
                }
                field("IFS Code"; "IFS Code")
                {
                }
                field("Bid No."; "Bid No.")
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("Primary Email"; "Primary Email")
                {
                }
                field(Description; Description)
                {
                    ToolTip = 'Specifies a description of the standard purchase code.';
                    ApplicationArea = Suite;
                }
                field("Insert Rec. Lines On Quotes"; "Insert Rec. Lines On Quotes")
                {
                    ToolTip = 'Specifies how you want to use standard purchase codes on purchase quotes.';
                    ApplicationArea = Suite;
                }
                field("Insert Rec. Lines On Orders"; "Insert Rec. Lines On Orders")
                {
                    ToolTip = 'Specifies how you want to use standard purchase codes on purchase orders.';
                    ApplicationArea = Suite;
                }
                field("Insert Rec. Lines On Invoices"; "Insert Rec. Lines On Invoices")
                {
                    ToolTip = 'Specifies how you want to use standard purchase codes on purchase invoices.';
                    ApplicationArea = Suite;
                }
                field("Insert Rec. Lines On Cr. Memos"; "Insert Rec. Lines On Cr. Memos")
                {
                    ToolTip = 'Specifies how you want to use standard purchase codes on purchase credit memos.';
                    ApplicationArea = Suite;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action11)
            {
                Caption = '&Purchase';
                Image = Purchasing;
                action(Action12)
                {
                    RunObject = page "Standard Purchase Code Card";
                    ShortcutKey = 'Shift+F7';
                    Caption = 'Card';
                    ToolTip = 'Specifies a standard purchase code from the Standard Purchase Code table.';
                    ApplicationArea = Suite;
                    RunPageLink = Code = field(Code);
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = EditLines;
                    PromotedCategory = Process;
                    Scope = Repeater;
                }
            }
        }
    }

    procedure GetSelected(var StdVendPurchCode: Record "Standard Vendor Purchase Code")
    begin
        CurrPage.SETSELECTIONFILTER(StdVendPurchCode);
    end;
}
