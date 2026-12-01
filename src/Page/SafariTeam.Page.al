page 57034 "Safari Team"
{
    SourceTable = "Project Members";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Type; Type)
                {
                    Visible = false;

                    trigger OnValidate()
                    begin
                        IF Type=Type::Machine THEN
                          Show:=TRUE;
                    end;
                }
                field("Work Type"; "Work Type")
                {
                    Caption = 'Destination Town';
                }
                field("Type of Expense"; "Type of Expense")
                {
                    Caption = 'Vote Item';
                }
                field("No."; "No.")
                {
                }
                field("Task No."; "Task No.")
                {
                    Visible = false;
                }
                field(Name; Name)
                {
                    Editable = false;
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Time Period"; "Time Period")
                {
                    Caption = 'No. of Days';
                    Enabled = true;

                    trigger OnValidate()
                    begin
                        //TESTFIELD("Task No.");
                        TESTFIELD("No.");
                    end;
                }
                field("Direct Unit Cost"; "Direct Unit Cost")
                {
                    Enabled = false;

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE;
                    end;
                }
                field("Entitlement"; "Entitlement")
                {
                    Caption = 'Total Daily Subsistence Allowance';
                }
                field("Transport Costs"; "Transport Costs")
                {
                    Visible = true;
                    Editable = true;
                }
                field("Total Entitlement"; "Total Entitlement")
                {
                }
                field("G/L Account"; "G/L Account")
                {
                }
                field("Outstanding Amount"; "Outstanding Amount")
                {
                }
                field("Tasks to Carry Out"; "Tasks to Carry Out")
                {
                    Visible = false;
                }
                field("Expected Output"; "Expected Output")
                {
                    Visible = false;
                }
                field(Delivery; Delivery)
                {
                    Visible = false;
                }
            }
        }
    }

    var
        Show: Boolean;
        editTransport: Boolean;
        ApprovalEntry: Record "Approval Entry";
        ImprestMemo: Record "Imprest Memo";
        EditDays: Boolean;

    trigger OnAfterGetRecord()
    begin
        IF Type=Type::Machine THEN
          Show:=TRUE;

        editTransport:=FALSE;
        EditDays:=TRUE;


        IF ImprestMemo.GET(Rec."Imprest Memo No.") THEN BEGIN




        ApprovalEntry.RESET;
        ApprovalEntry.SETRANGE("Table ID",57008);
        //ApprovalEntry.SETRANGE("Document Type","Document Type"::im","Document Type"::"Imprest memo");
        ApprovalEntry.SETRANGE("Document No.",ImprestMemo."No.");
        ApprovalEntry.SETRANGE("Sequence No.",1);
        ApprovalEntry.SETRANGE(Status,ApprovalEntry.Status::Open);
        ApprovalEntry.SETFILTER("Approver ID",'<>%1',ApprovalEntry."Sender ID");

        IF ApprovalEntry.FINDFIRST THEN BEGIN
          editTransport:=TRUE;
          EditDays:=FALSE;
          MODIFY;

        //MESSAGE(ImprestMemo."No.");

        END;

        END;
    end;
}
