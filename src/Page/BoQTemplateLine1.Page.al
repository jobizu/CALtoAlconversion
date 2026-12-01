page 75120 "BoQ Template Line1"
{
    SourceTable = "BoQ Template Line1";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Type; Type)
                {
                }
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field(Quantity; Quantity)
                {
                    Visible = false;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                    Visible = false;
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field("Amount Excl. VAT"; "Amount Excl. VAT")
                {
                    Caption = 'Planned Rate Excl. VAT';
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Visible = false;
                }
                field("Dimension Set ID"; "Dimension Set ID")
                {
                    Visible = false;
                }
                field(Technology; Technology)
                {
                }
                field("Labour(%)"; "Labour(%)")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action15)
            {
                Caption = 'Line';
                action(Action17)
                {
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions-&Single';
                    ToolTip = 'View or edit the single set of dimensions that are set up for the selected record.';
                    ApplicationArea = Dimensions;
                    Image = Dimensions;

                    trigger OnAction()
                    begin
                        ShowDocDim;
                        CurrPage.SAVERECORD;
                    end;
                }
            }
        }
    }
}
