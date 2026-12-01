page 70031 "Procurement Request Lines"
{
    SourceTable = "Procurement Request Lines";
    PageType = ListPart;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Procurement Plan"; "Procurement Plan")
                {
                    Visible = false;
                }
                field("Procurement Plan Item"; "Procurement Plan Item")
                {
                    Visible = false;
                }
                field("Line No"; "Line No")
                {
                    Caption = 'No.';
                }
                field(Specifications; Specifications)
                {
                }
                field(Description; Description)
                {
                    Visible = false;
                }
                field(Type; Type)
                {
                    Visible = false;
                }
                field(No; No)
                {
                    Visible = false;
                }
                field(Quantity; Quantity)
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    Visible = false;
                }
                field("Unit Price"; "Unit Price")
                {
                    Visible = false;
                }
                field(Amount; Amount)
                {
                    Visible = false;
                }
                field("Budget Line"; "Budget Line")
                {
                    Visible = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Visible = false;
                }
                field("Supplier Category"; "Supplier Category")
                {
                    Visible = false;
                }
                field("Vendor No"; "Vendor No")
                {
                    Visible = false;
                }
                field(Select; Select)
                {
                    Visible = false;
                }
                field(Ordered; Ordered)
                {
                    Visible = false;
                }
                field(Activity; Activity)
                {
                    Visible = false;
                }
                field("Job No."; "Job No.")
                {
                }
                field("Job Task No."; "Job Task No.")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Action7)
            {
                Caption = 'Generate Purchase Order';
                Promoted = true;
                PromotedIsBig = true;
                Image = CreateBinContent;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    ProcReq.RESET;
                    ProcReq.SETRANGE(No,"Requisition No");
                    IF ProcReq.FIND('-') THEN BEGIN

                    ProcReq.TESTFIELD("Requisition No");

                    IF ProcReq."Generate Multiple LPO" THEN BEGIN

                    IF CONFIRM('Are you sure you want to generate Purchase Order for the selected Vendor No '+"Vendor No"+ '?',TRUE) THEN BEGIN

                    IF PurchReq.GET(ProcReq."Requisition No") THEN
                    IF USERID = PurchReq."Assigned User ID" THEN BEGIN

                    ProcReqLines.RESET;
                    ProcReqLines.SETRANGE("Requisition No",ProcReq.No);
                    ProcReqLines.SETRANGE(Ordered,FALSE);
                    ProcReqLines.SETRANGE(Select,TRUE);
                    IF ProcReqLines.FIND('-') THEN BEGIN
                    REPEAT
                    TESTFIELD("Vendor No");
                    TESTFIELD("Supplier Category");


                    /*
                    IF PurchReq.GET("Requisition No")  THEN
                    IF PurchReq.Status = PurchReq.Status::Released THEN BEGIN
                    CALCFIELDS("Procurement Amount");
                    PurchReq.CALCFIELDS(Amount);

                    IF "Procurement Amount" > PurchReq.Amount THEN
                    ERROR('The Procurement Amount %1 cannot be more than the Purchase Request Approved Amount %2',"Procurement Amount",PurchReq.Amount);
                    END ELSE ERROR(Text000);
                    */

                       PurchReq.CreatePurchaseOrderProcMethodLines(ProcReqLines);

                    UNTIL ProcReqLines.NEXT = 0;
                    END;
                    END  ELSE ERROR( 'User %1 has not been assigned permission to generate Purchase Order for this requisition',USERID);
                      END ELSE EXIT;



                    END ELSE
                    ERROR('This function is only used when Generate LPO is Checked!');
                    END;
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
                    RecRef.GETTABLE(Rec);
                    DocumentAttachmentDetails.OpenForRecRef(RecRef);
                    DocumentAttachmentDetails.RUNMODAL;
                end;
            }
        }
    }

    var
        ProcReq: Record "Procurement Request";
        PurchReq: Record "Purchase Header";
        ProcReqLines: Record "Purchase Line";
        filecu: Codeunit "File Management";
        filename: Text;
        PURCHSETUP: Record "Purchases & Payables Setup";
        Lineno: Integer;
}
