page 70056 "Inspection Header"
{
    SourceTable = "Inspection Header1";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(Control1000000000)
            {
                Caption = 'General';
                field("Inspection No"; "Inspection No")
                {
                }
                field("Order No"; "Order No")
                {
                }
                field("Commitee Appointment No"; "Commitee Appointment No")
                {
                }
                field("Inspection Date"; "Inspection Date")
                {
                }
                field("Supplier Name"; "Supplier Name")
                {
                }
                field("Tender/Quotation No."; "Tender/Quotation No.")
                {
                }
            }
            part(Control1000000012; "Inspection Lines")
            {
                SubPageLink = "Inspection No" = field("Inspection No");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action(Action1000000019)
                {
                    Caption = 'Send Request for Approval';
                    Promoted = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    begin
                        //IF ApprovalMgt.SendInspectionApproval(Rec) THEN;

                        //TESTFIELD();

                        ///Inspection....22.10.2019 Hunaina
                        IF CustomApprovalMgt.CheckInpectionApprovalPossible(Rec) THEN
                        CustomApprovalMgt.OnSendInpectionDocForApproval(Rec);
                    end;
                }
                action(Action1000000020)
                {
                    Caption = 'Cancel Request for Approval';
                    Promoted = true;
                    Image = Cancel;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    begin
                        CustomApprovalMgt.OnCancelInpectionDocApprovalRequest(Rec);
                    end;
                }
                action(Action1000000021)
                {
                    RunObject = page "Purchase Order";
                    Caption = 'View Order';
                    RunPageLink = "No." = field("Order No");
                }
                action(Action1000000022)
                {
                    Caption = 'View Inspection Certificate';
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Category10;

                    trigger OnAction()
                    begin
                        RESET;
                        SETFILTER("Inspection No","Inspection No");
                        REPORT.RUN(70006,TRUE,FALSE,Rec);
                    end;
                }
                action(DocAttach)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    Image = Attach;
                    PromotedCategory = Category8;

                    trigger OnAction()
                    var
                        DocumentAttachmentDetails: Page "Document Attachment Details";
                        RecRef: RecordRef;
                    begin
                        ////21.10.2019...Hunaina
                        Purch.RESET;
                        Purch.SETRANGE("Inspection No","Inspection No");
                        IF Purch.FINDSET THEN BEGIN
                        RecRef.GETTABLE(Purch);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUN;
                        END
                        ELSE
                        RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUN;

                        /*RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUNMODAL;*/
                    end;
                }
            }
        }
    }

    var
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        CustomApprovalMgt: Codeunit "Custom Approvals Mgmt.";
        Purch: Record "Inspection Header1";
}
