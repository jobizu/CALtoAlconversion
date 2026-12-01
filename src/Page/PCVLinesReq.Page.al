page 57147 "PCV Lines Req"
{
    SourceTable = "PV Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Description; Description)
                {
                }
                field(Amount; Amount)
                {

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);

                        CurrPage.UPDATE;////......17.10.2019 Hunaina
                    end;
                }
                field("Net Amount"; "Net Amount")
                {
                }
                field("Remaining Amount"; "Remaining Amount")
                {
                    Visible = false;
                    Editable = false;
                }
                field("VAT Rate"; "VAT Rate")
                {
                    Visible = false;
                }
                field("VAT Withheld Code"; "VAT Withheld Code")
                {
                    Visible = false;

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field("VAT Withheld Amount"; "VAT Withheld Amount")
                {
                    Visible = false;

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field("Budgetary Control A/C"; "Budgetary Control A/C")
                {
                    Visible = false;
                }
                field("Advance Recovery"; "Advance Recovery")
                {
                    Visible = false;

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field("Retention  Amount"; "Retention  Amount")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Visible = false;
                }
                field("Claim Doc No."; "Claim Doc No.")
                {
                    Visible = false;
                }
                field("VAT Code"; "VAT Code")
                {
                    Visible = false;
                }
                field("W/Tax Code"; "W/Tax Code")
                {
                    Visible = false;

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field("W/T VAT Code"; "W/T VAT Code")
                {
                    Visible = false;
                }
                field("VAT Amount"; "VAT Amount")
                {
                    Visible = false;
                }
                field("W/Tax Amount"; "W/Tax Amount")
                {
                    Visible = false;

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field("Total Net Pay"; "Total Net Pay")
                {
                    Visible = false;

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field(Status; Status)
                {
                    Visible = false;
                    Editable = false;
                }
            }
        }
    }
}
