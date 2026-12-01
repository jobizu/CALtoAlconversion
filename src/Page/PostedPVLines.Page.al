page 57044 "Posted PV Lines"
{
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "PV Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Type; Type)
                {
                    Editable = false;

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field("Account Type"; "Account Type")
                {
                    Editable = false;

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field("Account No"; "Account No")
                {
                    Editable = false;

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field("Account Name"; "Account Name")
                {
                }
                field("Applies-to Doc. Type"; "Applies-to Doc. Type")
                {
                    Visible = false;
                }
                field("Applies to Doc. No"; "Applies to Doc. No")
                {
                    Editable = false;
                }
                field(Amount; Amount)
                {

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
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
                }
                field("VAT Six % Rate"; "VAT Six % Rate")
                {

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field("VAT Withheld Code"; "VAT Withheld Code")
                {

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field("VAT Withheld Amount"; "VAT Withheld Amount")
                {

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field("Budgetary Control A/C"; "Budgetary Control A/C")
                {
                }
                field("Advance Recovery"; "Advance Recovery")
                {

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field("Retention  Amount"; "Retention  Amount")
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                }
                field("Claim Doc No."; "Claim Doc No.")
                {
                }
                field("VAT Code"; "VAT Code")
                {
                }
                field("Proc. Levy 0.03%  Code"; "Proc. Levy 0.03%  Code")
                {
                }
                field("W/Tax Code"; "W/Tax Code")
                {

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field("W/T VAT Code"; "W/T VAT Code")
                {
                }
                field("VAT Amount"; "VAT Amount")
                {
                }
                field("Proc. Levy 0.03% Amount"; "Proc. Levy 0.03% Amount")
                {
                }
                field("W/Tax Amount"; "W/Tax Amount")
                {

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

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field(Status; Status)
                {
                }
                field("Vote Item"; "Vote Item")
                {
                    Visible = false;
                }
                field("Vote Amount"; "Vote Amount")
                {
                    Visible = false;
                }
                field("Actual to Date"; "Actual to Date")
                {
                    Caption = 'Budget Commitments';
                }
                field("Available Funds"; "Available Funds")
                {
                    Caption = 'Available Budget';
                }
                field("Reference No"; "Reference No")
                {
                }
                field(Commitments; Commitments)
                {
                    Caption = 'Actual Amount';
                }
                field(Committed; Committed)
                {
                }
            }
        }
    }
}
