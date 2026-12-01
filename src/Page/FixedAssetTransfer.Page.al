page 59043 "Fixed Asset Transfer"
{
    Permissions = /*  */;
    DeleteAllowed = false;
    SourceTable = "Missing Table 39004377";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                    Editable = false;
                }
                field(Date; Date)
                {
                    Editable = false;
                }
                field(Reason; Reason)
                {
                    Editable = ReasonEditable;
                }
                field("User ID"; "User ID")
                {
                    Editable = false;
                }
                field("Transfer Type"; "Transfer Type")
                {
                    Editable = "Transfer TypeEditable";
                }
                field(Transcode; Transcode)
                {
                    Caption = 'Transfer To';
                    Editable = TranscodeEditable;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Document No"; "Document No")
                {
                    Editable = DocumentNoEditable;
                }
                field("Time Posted"; "Time Posted")
                {
                    Editable = false;
                }
                field("Posted By"; "Posted By")
                {
                    Editable = false;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field(Transferred; Transferred)
                {
                }
                field(Posted; Posted)
                {
                    Editable = false;
                }
            }
            part(Control1000000010; "Missing Page 39004079")
            {
                SubPageLink = "No." = field("No.");
                Editable = FTransferLineEditable;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000014)
            {
                action(Post)
                {
                    Caption = 'Post';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Post;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin


                        FALines.RESET;
                        FALines.SETRANGE(FALines."No.","No.");
                        IF FALines.FINDFIRST THEN BEGIN
                        IF FAHeader.GET(FALines."FA No") THEN BEGIN
                        FACode:=FAHeader."No.";
                        END;

                        REPEAT
                        IF "Transfer Type"="Transfer Type"::InterDepartmental THEN BEGIN
                        FAHeader."Responsibility Center":=Transcode;
                        FAHeader.MODIFY
                        END;

                        IF "Transfer Type"="Transfer Type"::InterBranch THEN BEGIN
                        FAHeader."FA Location Code":=Transcode;
                        //FAHeader."Location Code":=Transcode;
                        FAHeader.MODIFY
                        END;
                        UNTIL FALines.NEXT=0;
                        END;
                        Transferred:=TRUE;
                        Posted:=TRUE;
                        "Time Posted":=TIME;
                        "Posted By":=USERID;
                        MODIFY;
                        MESSAGE('This Asset has been successful transferred to  %1',Transcode);
                    end;
                }
                separator(Action1000000017)
                {
                }
                action("Send Approval Request")
                {
                    Caption = 'Send Approval Request';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ApprovalMgt: Codeunit "Export F/O Consolidation";
                    begin

                        ApprovalMgt.SendFATRANSFERRequest(Rec);
                    end;
                }
                action("Cancel Approval Request")
                {
                    Caption = 'Cancel Approval Request';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Cancel;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ApprovalMgt: Codeunit "Export F/O Consolidation";
                    begin

                        IF ApprovalMgt.CancelFATransferApprovalRequest(Rec,TRUE,TRUE) THEN;
                    end;
                }
                separator(Action1000000020)
                {
                }
                action(Print)
                {

                    trigger OnAction()
                    begin
                        //6uwjw
                    end;
                }
                separator(Action1000000022)
                {
                }
                action("Cancel Document")
                {
                    Caption = 'Cancel Document';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Cancel;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        Text000: Label 'Are you sure you want to Cancel the Fixed Asset Transfer?';
                        Text001: Label 'You have selected not to Cancel this Document';
                    begin
                        IF (Status=Status::Approved)  OR (Status=Status::Pending) THEN BEGIN
                        IF CONFIRM(Text000,TRUE) THEN  BEGIN
                         //Post Committment Reversals
                        Doc_Type:=Doc_Type::"FA Transfer";
                        Status:=Status::"Pending Approval";
                        MODIFY;
                        END ELSE
                          ERROR(Text001);

                        END;
                    end;
                }
            }
        }
    }

    var
        FALines: Record "Missing Table 39004378";
        FAHeader: Record "Fixed Asset";
        FACode: Code[50];
        ReasonEditable: Boolean;
        "Transfer TypeEditable": Boolean;
        TranscodeEditable: Boolean;
        DocumentNoEditable: Boolean;
        FTransferLineEditable: Boolean;
        Doc_Type: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,JV,"Member Closure","Account Opening",Batches,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,"HRTransport Request",HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation","Overdraft ",BLA,"Benevolent Fund","Staff Claim","FA Transfer";

    procedure UpdateControls()
    begin

        IF Status=Status::Approved THEN BEGIN
        ReasonEditable:=FALSE;
        "Transfer TypeEditable":=FALSE;
        TranscodeEditable:=FALSE;
        DocumentNoEditable:=FALSE;
        FTransferLineEditable:=FALSE;
        END;

        IF Status=Status::Pending THEN BEGIN
         ReasonEditable :=TRUE;
        "Transfer TypeEditable":=TRUE;
        TranscodeEditable:=TRUE;
        DocumentNoEditable:=TRUE;
        FTransferLineEditable:=TRUE;
        END;

        IF Status=Status::Cancelled THEN BEGIN
        ReasonEditable:=FALSE;
        "Transfer TypeEditable":=FALSE;
        TranscodeEditable:=FALSE;
        DocumentNoEditable:=FALSE;
        FTransferLineEditable:=FALSE;
        END;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdateControls();
    end;
}
