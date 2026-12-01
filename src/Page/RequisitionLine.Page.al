page 70015 "Requisition Line"
{
    SourceTable = "Requisition Lines1";
    PageType = ListPart;
    AutoSplitKey = false;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Procurement Plan"; "Procurement Plan")
                {
                    Caption = 'Budget';
                }
                field("Procurement Plan Item"; "Procurement Plan Item")
                {
                    Visible = true;
                }
                field("Requisition No"; "Requisition No")
                {
                    Visible = false;
                }
                field("Line No"; "Line No")
                {
                    Visible = false;
                }
                field(Type; Type)
                {
                }
                field(No; No)
                {
                }
                field(Description; Description)
                {
                    MultiLine = true;
                }
                field(Quantity; Quantity)
                {
                }
                field("No of Days"; "No of Days")
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                }
                field("Unit Cost"; "Unit Cost")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Cost Centre Code"; "Cost Centre Code")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Amount LCY"; "Amount LCY")
                {
                    Caption = 'Amount LCY';
                    Enabled = false;
                }
                field("Available amount"; "Available amount")
                {
                }
                field("Approved Budget Amount"; "Approved Budget Amount")
                {
                }
                field("Commitment Amount"; "Commitment Amount")
                {
                }
                field("Actual Expense"; "Actual Expense")
                {
                    Visible = false;
                }
                field("Budget Line"; "Budget Line")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
            }
        }
    }

    var
        Header: Record "Requisition Header1";

    trigger OnModifyRecord(): Boolean
    begin
        Header.SETRANGE(Header."No.","Requisition No");
        IF Header.Status<>Header.Status::Open THEN
        ERROR('You cannot make changes at this stage');
    end;
}
