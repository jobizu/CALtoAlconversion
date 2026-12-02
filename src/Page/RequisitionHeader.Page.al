page 70014 "Requisition Header"
{
    SourceTable = "Requisition Header1";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(Control1000000000)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Employee Code"; "Employee Code")
                {
                    Editable = true;
                }
                field("Employee Name"; "Employee Name")
                {
                    Editable = false;
                }
                field("Date of Use"; "Date of Use")
                {
                }
                field(Reason; Reason)
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Visible = false;
                    Enabled = false;
                    Editable = true;
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    Visible = false;
                    Enabled = false;
                    Editable = true;
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field(Status; Status)
                {
                    Editable = true;
                }
                field("No of Approvals"; "No of Approvals")
                {
                    Editable = false;
                }
                field("Procurement Plan"; "Procurement Plan")
                {
                }
                field("<Total>"; Total)
                {
                    Caption = 'Total';
                }
                field(Supplier; Supplier)
                {
                    Visible = false;
                }
                field("Purchase Type"; "Purchase Type")
                {
                    Visible = false;
                }
            }
            part(Control1000000016; "Requisition Line")
            {
                SubPageLink = "Requisition No" = field("No.");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000011)
            {
                Caption = 'Requisition';
                action(Action1000000012)
                {
                    Caption = 'Send Approval Request';
                    Image = SendApprovalRequest;

                    trigger OnAction()
                    begin

                        IF UserSetup.GET(USERID) THEN
                        IF "Employee Code"<>UserSetup."User Employee No." THEN BEGIN
                           MESSAGE('You can only send for approval the document that you prepared');
                           EXIT;
                        END;
                        ReqLines.RESET;
                        ReqLines.SETRANGE(ReqLines."Requisition No","No.");
                        IF ReqLines.FIND('-') THEN BEGIN
                            ReqLines.TESTFIELD(ReqLines.No);
                        END ELSE
                        ERROR('Requisition Lines must be provided');
                        //IF ApprovalMgt.SendPurchaseReqApprovalRequest(Rec) THEN;
                    end;
                }
                action(Action1000000021)
                {
                    Caption = 'Cancel Approval Re&quest';

                    trigger OnAction()
                    begin
                        //IF ApprovalMgt.CancelPurchaseApprovalRRequest(Rec,TRUE,TRUE) THEN;
                    end;
                }
                action(Action1000000023)
                {
                    Caption = 'Archive';

                    trigger OnAction()
                    begin
                        Archive();
                    end;
                }
                action(DocAttach)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Attach;
                    PromotedCategory = Category5;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        DocumentAttachmentDetails: Page "Document Attachment Details";
                        RecRef: RecordRef;
                    begin
                        RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUNMODAL;
                    end;
                }
            }
            group(Action1000000028)
            {
                Caption = '&Attachments';
                Visible = false;
                action(Action1000000025)
                {
                    ShortcutKey = 'Return';
                    Caption = 'Open';

                    trigger OnAction()
                    var
                        InteractTemplLanguage: Record "Interaction Tmpl. Language";
                    begin
                        IF InteractTemplLanguage.GET("No.","Language Code (Default)") THEN
                          InteractTemplLanguage.OpenAttachment;
                    end;
                }
                action(Action1000000026)
                {
                    Ellipsis = true;
                    Caption = 'Create';

                    trigger OnAction()
                    var
                        InteractTemplLanguage: Record "Interaction Tmpl. Language";
                    begin
                        IF NOT InteractTemplLanguage.GET("No.","Language Code (Default)") THEN BEGIN
                          InteractTemplLanguage.INIT;
                          InteractTemplLanguage."Interaction Template Code" := "No.";
                          InteractTemplLanguage."Language Code" := "Language Code (Default)";
                          InteractTemplLanguage.Description := Reason;
                        END;
                        InteractTemplLanguage.CreateAttachment;
                        CurrPage.UPDATE;
                        Attachment:=Attachment::Yes;
                        MODIFY;
                    end;
                }
                action(Action1000000018)
                {
                    Ellipsis = true;
                    Caption = 'Copy &from';

                    trigger OnAction()
                    var
                        InteractTemplLanguage: Record "Interaction Tmpl. Language";
                    begin
                        IF NOT InteractTemplLanguage.GET("No.","Language Code (Default)") THEN BEGIN
                          InteractTemplLanguage.INIT;
                          InteractTemplLanguage."Interaction Template Code" :="No.";
                          InteractTemplLanguage."Language Code" := "Language Code (Default)";
                          InteractTemplLanguage.Description := Reason;
                          InteractTemplLanguage.INSERT;
                          COMMIT;
                        END;
                        InteractTemplLanguage.CopyFromAttachment;
                        CurrPage.UPDATE;
                        Attachment:=Attachment::Yes;
                        MODIFY;
                    end;
                }
                action(Action1000000022)
                {
                    Ellipsis = true;
                    Caption = 'Import';

                    trigger OnAction()
                    var
                        InteractTemplLanguage: Record "Interaction Tmpl. Language";
                    begin
                        IF NOT InteractTemplLanguage.GET("No.","Language Code (Default)") THEN BEGIN
                          InteractTemplLanguage.INIT;
                          InteractTemplLanguage."Interaction Template Code" := "No.";
                          InteractTemplLanguage."Language Code" := "Language Code (Default)";
                          InteractTemplLanguage.Description := Reason;
                          InteractTemplLanguage.INSERT;
                        END;
                        InteractTemplLanguage.ImportAttachment;
                        CurrPage.UPDATE;
                        Attachment:=Attachment::Yes;
                        MODIFY;
                    end;
                }
                action(Action1000000014)
                {
                    Ellipsis = true;
                    Caption = 'E&xport';

                    trigger OnAction()
                    var
                        InteractTemplLanguage: Record "Interaction Tmpl. Language";
                    begin
                        IF InteractTemplLanguage.GET("No.","Language Code (Default)") THEN
                          InteractTemplLanguage.ExportAttachment;
                    end;
                }
                action(Action1000000015)
                {
                    Ellipsis = true;
                    Caption = 'Remove';

                    trigger OnAction()
                    var
                        InteractTemplLanguage: Record "Interaction Tmpl. Language";
                    begin
                        IF InteractTemplLanguage.GET("No.","Language Code (Default)") THEN BEGIN
                          InteractTemplLanguage.RemoveAttachment(TRUE);
                          Attachment:=Attachment::No;
                          MODIFY;
                        END;
                    end;
                }
            }
        }
        area(Processing)
        {
            action(Action1000000024)
            {
                Caption = 'Print Requisition With Extended Description';
                Promoted = true;
                Visible = false;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    RESET;
                    SETFILTER("No.","No.");
                    REPORT.RUN(51511008,TRUE,TRUE,Rec);
                    RESET;
                end;
            }
            action(Action1000000019)
            {
                Caption = 'Print';
                Promoted = true;
                Image = Print;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    RESET;
                    SETFILTER("No.","No.");
                    REPORT.RUN(51511003,TRUE,TRUE,Rec);
                    RESET;
                end;
            }
            action(Action7)
            {
                RunObject = page "Tender Mandatory Requirements";
                Caption = 'Mandatory Requirements';
                RunPageLink = "Tender No" = field("No.");
                Promoted = true;
                PromotedCategory = Process;
            }
            action(Action6)
            {
                RunObject = page "Tender Specifications";
                Caption = 'Technical Specifications';
                RunPageLink = "Requisition No" = field("No.");
                Promoted = true;
                PromotedCategory = Process;
            }
            action(Action8)
            {
                Caption = 'Import Lines';

                trigger OnAction()
                begin
                    ReqLinex.GetRec(Rec);
                    ReqLinex.RUN;
                end;
            }
        }
    }

    var
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        UserSetup: Record "User Setup";
        UserSetupRec: Record "User Setup";
        Trash: Record "Requisition Header1";
        ReqLines: Record "Requisition Lines1";
        ReqLinex: XmlPort "Import Req Lines";

    procedure Archive()
    begin

        IF Rec.Status=Rec.Status::Open THEN
        BEGIN
        Trash.RESET;
        Trash.SETRANGE(Trash. "No.",Rec."No.");
        Rec.Status:=Rec.Status::Archived;
        Rec."Document Type":=Rec."Document Type"::"Purchase Requisition";
        MODIFY;
        MESSAGE('The Purchase Requisition has been Archived');
        END;
    end;

    trigger OnOpenPage()
    begin
          /*
           SETRANGE("Raised by",USERID);

          IF UserSetup.GET(USERID) THEN
          BEGIN

          IF UserSetup."Approver ID"=USERID THEN
          SETRANGE("Raised by");
          ApprovalTemplate.RESET;
          ApprovalTemplate.SETRANGE(ApprovalTemplate."Table ID",DATABASE::"Requisition Header1");
          ApprovalTemplate.SETRANGE(ApprovalTemplate.Enabled,TRUE);
          IF ApprovalTemplate.FIND('-') THEN
          BEGIN
          AdditionalApprovers.RESET;
          AdditionalApprovers.SETRANGE(AdditionalApprovers."Approval Code",ApprovalTemplate."Approval Code");
          AdditionalApprovers.SETRANGE(AdditionalApprovers."Approver ID",USERID);
          IF AdditionalApprovers.FIND('+') THEN
          SETRANGE("Raised by");
          END;
          IF ApprovalSetup.GET THEN
          IF ApprovalSetup."Approval Administrator"=USERID THEN
          SETRANGE("Raised by");


          ApprovalTemplate.RESET;
          ApprovalTemplate.SETRANGE(ApprovalTemplate."Table ID",DATABASE::"Requisition Header1");
          ApprovalTemplate.SETRANGE(ApprovalTemplate.Enabled,TRUE);
          IF ApprovalTemplate.FIND('-') THEN
          BEGIN
          AdditionalApprovers.RESET;
          AdditionalApprovers.SETRANGE(AdditionalApprovers."Approval Code",ApprovalTemplate."Approval Code");
          IF AdditionalApprovers.FIND('-') THEN
          REPEAT

           UserSetupRec.RESET;
           UserSetupRec.SETRANGE(UserSetupRec.Substitute,AdditionalApprovers."Approver ID");
           IF UserSetupRec.FIND('-') THEN
           SETRANGE("Raised by");
          UNTIL AdditionalApprovers.NEXT=0;

          END;




          END;
        */
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Requisition Type":="Requisition Type"::"Purchase Requisition";
    end;
}
