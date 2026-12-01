page 57067 Receipt
{
    DeleteAllowed = false;
    SourceTable = "Receipts Header1";
    SourceTableView = where(Posted = const(false));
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
                    Visible = true;
                    Editable = true;
                }
                field("Pay Mode"; "Pay Mode")
                {
                }
                field("Cheque No"; "Cheque No")
                {
                    Caption = 'Transaction No';
                }
                field("Cheque Date"; "Cheque Date")
                {
                    Caption = 'Transaction Date';
                }
                field(Amount; Amount)
                {
                    Enabled = true;
                    Editable = false;
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Amount(LCY)"; "Amount(LCY)")
                {
                }
                field("Bank Code"; "Bank Code")
                {
                }
                field("Received From"; "Received From")
                {
                }
                field("On Behalf Of"; "On Behalf Of")
                {
                }
                field(Cashier; Cashier)
                {
                    Editable = false;
                }
                field("Posted Date"; "Posted Date")
                {
                    Editable = false;
                }
                field("Posted Time"; "Posted Time")
                {
                    Editable = false;
                }
                field("Posted By"; "Posted By")
                {
                    Editable = false;
                }
                field("Payment Reference"; "Payment Reference")
                {
                }
            }
            part(Control1000000017; "Receipt Lines")
            {
                SubPageLink = "Receipt No." = field("No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000023; Outlook)
            {
            }
            systempart(Control1000000024; Notes)
            {
            }
            systempart(Control1000000025; MyNotes)
            {
            }
            systempart(Control1000000026; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Dimensions)
            {
                AccessByPermission = tabledata Dimension = R;
                ShortcutKey = 'Shift+Ctrl+D';
                Caption = 'Dimensions';
                ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                ApplicationArea = Dimensions;
                Promoted = false;
                Enabled = "No." <> '';
                PromotedIsBig = false;
                Image = Dimensions;

                trigger OnAction()
                begin
                    ShowDocDim;
                    CurrPage.SAVERECORD;
                end;
            }
            action(Post)
            {
                Promoted = true;
                Image = Post;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    /*
                    usersetup.GET(USERID);
                    IF usersetup."Post Receipts"=FALSE THEN
                    ERROR(Text0001);
                    usersetup.RESET;
                    IF usersetup."User ID"=Cashier THEN
                     ERROR('You cannot create and post the receipt, Alternative Cashier should post');
                     */
                    PaymentPost.PostReceipt(Rec);
                end;
            }
            action(DocAttach1)
            {
                Caption = 'Attach Documents';
                ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                ApplicationArea = All;
                Promoted = true;
                Visible = false;
                PromotedIsBig = true;
                Image = Attach;
                PromotedCategory = Category5;
                PromotedOnly = true;

                trigger OnAction()
                var
                    DocumentAttachmentDetails: Page "Document Attachment Details";
                    RecRef: RecordRef;
                begin
                    /*RecRef.GETTABLE(Rec);
                    DocumentAttachmentDetails.OpenForRecRef(RecRef);
                    DocumentAttachmentDetails.RUN;*/
                    /*
                    ELSE
                    RecRef.GETTABLE(Rec);
                    DocumentAttachmentDetails.OpenForRecRef(RecRef);
                    DocumentAttachmentDetails.RUN;
                    //*/
                    /*RecRef.GETTABLE(Rec);
                    DocumentAttachmentDetails.OpenForRecRef(RecRef);
                    DocumentAttachmentDetails.RUNMODAL;
                    */
                    DMSManagement.UploadReceiptsDoc("No.",'Receipts',RECORDID)
                end;
            }
            action(Action1000000019)
            {
                Ellipsis = true;
                Caption = '&Print';
                Promoted = true;
                Image = Print;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    SETRANGE("No.","No.");
                    REPORT.RUN(56003,TRUE,TRUE,Rec);
                end;
            }
            group(Action1000000020)
            {
                Caption = 'Print';
                Image = Print;
            }
        }
    }

    var
        PaymentPost: Codeunit "Payments-Post";
        usersetup: Record "User Setup";
        Text0001: Label 'You do not have permisions to post Receipts';
        DMSManagement: Codeunit "DMS Management";
}
