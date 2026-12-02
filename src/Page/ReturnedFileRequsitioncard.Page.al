page 59104 "Returned File Requsition card"
{
    Caption = 'Returned File Requsition card';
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
                    OptionCaption = '<Open,Issued,Returned>';
                }
                field("Current File Location"; "Current File Location")
                {
                    Editable = false;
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
                    ApprovalEntries.SetRecordFilters(DATABASE::"File Movement Header",BC14Compatibility.ApprovalDocumentType(DocumentType),"No.");
                    ApprovalEntries.RUN;
                end;
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        DocumentType: Option " ",Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,JV,"Member Withdrawal","Membership Reg","Loan Batches","Payment Voucher","Petty Cash",Loan,Interbank,Checkoff,"Savings Product Opening","Standing Order",ChangeRequest,Custodial,"File Movement";
        ApprovalEntries: Page "Approval Entries";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";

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
