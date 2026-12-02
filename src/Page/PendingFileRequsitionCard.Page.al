page 59100 "Pending File Requsition Card"
{
    Caption = 'Approved File Requsition Card';
    DeleteAllowed = false;
    SourceTable = "File Movement Header";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                }
                field("Date Requested"; "Date Requested")
                {
                }
                field("Requested By"; "Requested By")
                {
                }
                field("Responsiblity Center"; "Responsiblity Center")
                {
                    ShowMandatory = true;
                }
                field("Duration Requested"; "Duration Requested")
                {
                }
                field("Expected Return Date"; "Expected Return Date")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Caption = 'Department Code';
                    ShowMandatory = true;
                }
                field(Status; Status)
                {
                }
                field("User ID"; "User ID")
                {
                }
                field("Issuing File Location"; "Issuing File Location")
                {
                    Editable = false;
                }
                field("File Movement Status"; "File Movement Status")
                {
                }
            }
            part(Control1000000023; "File Movement Line")
            {
                SubPageLink = "Document No." = field("No.");
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action(Approvals)
            {
                Caption = 'Approvals';
                Promoted = true;
                Image = Approvals;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    DocumentType:=DocumentType::"File Movement";
                    ApprovalEntries.SetRecordFilters(DATABASE::"File Movement Header","Approval Document Type"::"File Movement","No.");
                    ApprovalEntries.RUN;
                end;
            }
            action("Send Approval Request")
            {
                Caption = 'Send A&pproval Request';
                Promoted = true;
                Visible = true;
                Image = SendApprovalRequest;
                PromotedCategory = Category4;

                trigger OnAction()
                begin

                    IF CustomApprovalsMgmt.CheckFileMovementApprovalsWorkflowEnabled(Rec) THEN
                     CustomApprovalsMgmt.OnSendFileMovementForApproval(Rec);
                end;
            }
            action("Cancel Approval Request")
            {
                Caption = 'Cancel Approval Re&quest';
                Promoted = true;
                Image = Reject;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    CustomApprovalsMgmt.OnCancelFileMovementApprovalRequest(Rec);
                end;
            }
            action("Dispatch File")
            {
                Caption = 'Dispatch File';
                Promoted = true;
                Visible = false;
                PromotedIsBig = true;
                Image = Allocate;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    "Retrieved By":=USERID;
                end;
            }
            action("Receive File")
            {
                Caption = 'Receive File';
                Promoted = true;
                Visible = false;
                Image = Add;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    "Returned By":=USERID
                end;
            }
            action("Transfer File")
            {
                Caption = 'Transfer File';
                Promoted = true;
                Visible = false;
                Image = AssemblyBOM;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    "Current File Location":='REGISRTY';
                end;
            }
        }
    }

    var
        DocumentType: Option " ",Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,JV,"Member Withdrawal","Membership Reg","Loan Batches","Payment Voucher","Petty Cash",Loan,Interbank,Checkoff,"Savings Product Opening","Standing Order",ChangeRequest,Custodial,"File Movement";
        ApprovalEntries: Page "Approval Entries";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";

    trigger OnInit()
    begin
        IF Status = Status::Approved THEN
          CurrPage.EDITABLE:=FALSE;
    end;

    trigger OnOpenPage()
    begin
        IF Status = Status::Approved THEN
          CurrPage.EDITABLE:=FALSE;
        "Issuing File Location":='REGISRTY';
    end;
}
