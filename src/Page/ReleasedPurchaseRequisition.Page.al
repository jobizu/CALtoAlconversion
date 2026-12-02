page 70020 "Released Purchase Requisition"
{
    SourceTable = "Requisition Header1";
    SourceTableView = where("Requisition Type" = const("Purchase Requisition"), Status = const(Released));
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
                    Editable = false;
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
                field("Procurement Plan"; "Procurement Plan")
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Editable = false;
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    Editable = false;
                }
                field("Global Dimension 3 Code"; "Global Dimension 3 Code")
                {
                    Editable = false;
                }
                field("Global Dimension 4 Code"; "Global Dimension 4 Code")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("No of Approvals"; "No of Approvals")
                {
                    Editable = false;
                }
                field("Purchase Type"; "Purchase Type")
                {
                }
                field("Supplier Code"; "Supplier Code")
                {
                }
                field(Supplier; Supplier)
                {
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
                    REPORT.RUN(70000,TRUE,TRUE,Rec);
                    RESET;
                end;
            }
            action(Action3)
            {
                Caption = 'Generate Purchase Order';
                Promoted = true;
                PromotedCategory = Report;

                trigger OnAction()
                begin
                    IF Status = Status::Released THEN BEGIN
                    IF CONFIRM('Are u sure u want to generate Orders for the selected Vendor(s)',TRUE) THEN
                       CreatePurchaseOrder(Rec);
                    END ELSE ERROR(Text000);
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
                    REPORT.RUN(70001,TRUE,TRUE,Rec);
                    RESET;
                end;
            }
            group(Action1000000027)
            {
                Caption = '&Attachments';
                Visible = true;
                action(Action1000000026)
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
                action(Action1000000025)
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
                action(Action1000000022)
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
                action(Action1000000018)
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
                action(Action1000000015)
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
                action(Action1000000014)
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
    }

    var
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        UserSetup: Record "User Setup";
        Text000: Label 'The Status has to be Released';

    procedure Archive()
    begin
        /*
        IF Rec.Status=Rec.Status::Open THEN
        BEGIN
        Trash.RESET;
        Trash.SETRANGE(Trash. "No.",Rec."No.");
        Rec.Status:=Rec.Status::Archived;
        Rec."Document Type":=Rec."Document Type"::"Purchase Requisition";
        MODIFY;
        MESSAGE('The Purchase Requisition has been Archived');
        END;*/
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
