page 57004 "PV Lines"
{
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

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field("Account Type"; "Account Type")
                {

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field("Account No"; "Account No")
                {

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
                    Enabled = true;
                    Editable = OpenEntries;

                    trigger OnValidate()
                    begin
                        //CurrPageIsEditable := CurrPage.EDITABLE;
                    end;
                }
                field(Amount; Amount)
                {

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                        CurrPage.UPDATE;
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
                field("Vote Item"; "Vote Item")
                {
                }
                field("Vote Amount"; "Vote Amount")
                {
                }
                field("Actual to Date"; "Actual to Date")
                {
                }
                field(Commitments; Commitments)
                {
                    Caption = 'Budget Commitments';
                }
                field("Available Funds"; "Available Funds")
                {
                    Caption = 'Available Budget';
                }
                field("Advance Recovery"; "Advance Recovery")
                {

                    trigger OnValidate()
                    begin
                        TESTFIELD(Status,Status::Open);
                    end;
                }
                field("Budgetary Control A/C"; "Budgetary Control A/C")
                {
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
            }
        }
    }

    var
        IsFoundation: Boolean;
        IsBlankNumber: Boolean;
        CurrPageIsEditable: Boolean;
        OpenEntries: Boolean;

    trigger OnInit()
    begin
        IF Status=Status::"Pending Approval" THEN
          OpenEntries:=FALSE
        ELSE
          OpenEntries:=TRUE;
    end;

    trigger OnAfterGetRecord()
    begin
        IF Status=Status::"Pending Approval" THEN
          OpenEntries:=FALSE
        ELSE
          OpenEntries:=TRUE;
    end;
}
