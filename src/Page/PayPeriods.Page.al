page 69008 "Pay Periods"
{
    SourceTable = "Payroll PeriodX";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Starting Date"; "Starting Date")
                {
                }
                field(Name; Name)
                {
                }
                field("New Fiscal Year"; "New Fiscal Year")
                {
                }
                field("Pay Date"; "Pay Date")
                {
                }
                field(Status; Status)
                {
                    Enabled = false;
                    Editable = false;
                }
                field(Closed; Closed)
                {
                }
                field("Close Pay"; "Close Pay")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000014; Notes)
            {
            }
            systempart(Control1000000015; MyNotes)
            {
            }
            systempart(Control1000000016; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Action1000000018)
            {
                RunObject = report "Create Payroll Period";
                Ellipsis = true;
                Caption = '&Create Period';
                Promoted = true;
                Image = CreateYear;
                PromotedCategory = Process;
            }
            action(Action1000000017)
            {
                Caption = 'C&lose Period';
                Promoted = true;
                Image = CloseYear;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    //IF Rec.Status<>Status::Released THEN
                     // ERROR('Payroll period must be APPROVED before closing. Please check!!');
                    IF Rec.Closed=TRUE THEN
                      ERROR('Payroll period has already been closed.Please Check!!');

                    IF NOT CONFIRM('You are about to close the current Pay period are you sure you want to do this?'+ //
                    ' Make sure all reports are correct before closing the current pay period, Go ahead?',FALSE) THEN
                    EXIT;



                    ClosingFunction.GetCurrentPeriod(Rec);
                    ClosingFunction.RUN;
                end;
            }
            group(Action1000000023)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    Promoted = true;
                    Visible = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        IF CustomApprovalsMgmt.CheckPayPeriodApprovalsWorkflowEnabled(Rec) THEN
                          CustomApprovalsMgmt.OnSendPayPeriodForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Promoted = true;
                    Visible = false;
                    Image = Cancel;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        CustomApprovalsMgmt.OnCancelPayPeriodApprovalRequest(Rec);
                    end;
                }
                separator(Action1000000019)
                {
                }
                action(Action1000000024)
                {
                    Caption = 'Approvals';
                    Promoted = true;
                    PromotedIsBig = false;
                    Image = Approvals;
                    PromotedCategory = New;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin

                        ApprovalEntries.SetRecordFilters(DATABASE::"Payroll PeriodX","Approval Document Type"::"Payment Voucher",FORMAT(Rec."Starting Date"));
                        ApprovalEntries.RUN;
                    end;
                }
            }
        }
    }

    var
        ClosingFunction: Report "Close Pay period";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
}
