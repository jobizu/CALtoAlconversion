page 59098 "Approved File Requsition Card"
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
                    ApprovalEntries.Setfilters(DATABASE::"File Movement Header",DocumentType,"No.");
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
                    //OnSend Approval
                    // IF ApprovalsMgmt.CheckFileMovementApprovalWorkflowEnabled(Rec) THEN
                    //  ApprovalsMgmt.OnSendFileMovementDocForApproval(Rec);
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
                    // IF ApprovalsMgmt.CheckFileMovementApprovalWorkflowEnabled(Rec) THEN
                    //   ApprovalsMgmt.OnCancelFileMovementApprovalRequest(Rec);
                end;
            }
            action("Dispatch File")
            {
                Caption = 'Dispatch File';
                Promoted = true;
                Visible = true;
                PromotedIsBig = true;
                Image = Allocate;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    FileMovementLine.RESET;
                    FileMovementLine.SETRANGE("Document No.","No.");
                    IF FileMovementLine.FINDSET THEN BEGIN
                      REPEAT
                        RegistryFileCreation.RESET;
                        RegistryFileCreation.SETRANGE("File No",FileMovementLine."File Number");
                        IF RegistryFileCreation.FINDSET THEN
                          RecordLinks.RESET;
                          RecordLinks.SETRANGE("Record ID",RegistryFileCreation.RECORDID);
                          IF RecordLinks.FINDSET THEN BEGIN
                           REPEAT
                             RecordLink1.INIT;
                             RecordLink2.RESET;
                             RecordLink2.SETFILTER("Link ID",'<>%1',0);
                             IF RecordLink2.FINDLAST THEN BEGIN
                             RecordLink1."Link ID":=RecordLink2."Link ID"+1;
                               END;
                             RecordLink1."Record ID":=Rec.RECORDID;
                             RecordLink1.URL1:=RecordLinks.URL1;
                             RecordLink1.URL2:=RecordLinks.URL2;
                             RecordLink1.URL3:=RecordLinks.URL3;
                             RecordLink1.URL4:=RecordLinks.URL4;
                             RecordLink1.Description:=RecordLinks.Description;
                             RecordLink1.Type:=RecordLinks.Type;
                             RecordLink1.Note:=RecordLinks.Note;
                             RecordLink1.Created:=CREATEDATETIME(TODAY,TIME);
                             RecordLink1."User ID":=USERID;
                             RecordLink1.Company:=RecordLinks.Company;
                             RecordLink1.Notify:=RecordLinks.Notify;
                             RecordLink1."To User ID":=RecordLinks."To User ID";
                             RecordLink1.INSERT:=TRUE;
                             //MESSAGE('Link is :%1',RecordLinks.URL1);

                          UNTIL RecordLinks.NEXT=0;
                          //  END;
                    END;
                        UNTIL FileMovementLine.NEXT=0;
                    END;
                    //Procurement.fncopylinks(Rec);
                     "Retrieved By":=USERID;
                      FileLines.RESET;
                      FileLines.SETRANGE("Document No.","No.");
                      IF FileLines.FIND('-') THEN BEGIN
                       "Current File Location":=FileLines."Department Name";
                      END;
                     "File Movement Status":="File Movement Status"::Issued;
                     MODIFY(TRUE);
                     MESSAGE('Issued Successfully');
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
                    //"Returned By":=USERID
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
                    //"Current File Location":='REGISRTY';
                end;
            }
        }
    }

    var
        DocumentType: Option " ",Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,JV,"Member Withdrawal","Membership Reg","Loan Batches","Payment Voucher","Petty Cash",Loan,Interbank,Checkoff,"Savings Product Opening","Standing Order",ChangeRequest,Custodial,"File Movement";
        ApprovalEntries: Page "Approval Entries";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        FileLines: Record "File Movement Line";
        FileMovementLine: Record "File Movement Line";
        FileMovementLine1: Record "File Movement Line";
        RecordCreation: Record "Record Creation";
        Procurement: Codeunit "Procurement Processing";
        RegistryFileCreation: Record "Record Creation";
        RecordLinks: Record "Record Link";
        RecordLink1: Record "Record Link";
        RecordLink2: Record "Record Link";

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
