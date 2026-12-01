page 70156 "Bid Opening Register Line2"
{
    SourceTable = "Bid Opening Register Lines2";
    SourceTableView = sorting("Requisition No", "Bidder Name", "Bidder Email", No, "Line No");
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Selected; Selected)
                {
                }
                field("Linked vendor"; "Linked vendor")
                {
                }
                field("Requisition No"; "Requisition No")
                {
                }
                field("Bidder Name"; "Bidder Name")
                {
                }
                field(Type; Type)
                {
                }
                field(No; No)
                {
                }
                field(Description; Description)
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                }
                field("Unit Price"; "Unit Price")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Amount LCY"; "Amount LCY")
                {
                }
                field(Discount; Discount)
                {
                }
                field(Remarks; Remarks)
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Proceed to Award?")
            {
                Promoted = true;
                Visible = true;
                PromotedIsBig = true;
                Image = WorkCenterLoad;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    rec5: Record "Procurement Request";
                    rec7: Record Bidders;
                    supplierrec: Record "Prequalified Suppliers1";
                    rfqreport: Report "Request for Quotation";
                    Supplierrec2: Record "Supplier Selection1";
                    setuprec: Record "Purchases & Payables Setup";
                    emailrec: Record "Email Account" temporary;
                    emailrecScenario: Codeunit "Email Scenario";
                    emailcu: Codeunit "Email Message";
                    emailcuEmail: Codeunit Email;
                    emailhdr: Text;
                    emailbody: Text;
                begin
                     /* rec5.RESET;
                       rec5.GET("Requisition No");
                      IF rec5."In Award?"=TRUE THEN BEGIN
                        ERROR('The Quotation is already in award stage!');
                      END;/*/
                    rec5.RESET;
                    rec5.GET("Requisition No");
                    //Rec.RESET;
                    //rec.SETRANGE("Requisition No",No);
                    Rec.SETRANGE(Selected,TRUE);
                    Rec.SETFILTER(Amount,'<>%1',0);
                    IF Rec.FINDSET THEN BEGIN
                     //MESSAGE('Financial Evaluation can begin in a separate Menu..');
                          rec5.RESET;
                       rec5.GET("Requisition No");
                       rec5."In Technical?":=TRUE;
                       rec5."In Financial?":=TRUE;
                       rec5."In Award?":=TRUE;
                       rec5."Pending LPO?":=TRUE;
                       rec5.MODIFY;

                    MESSAGE('Please Proceed in a separate Window');
                    CurrPage.CLOSE;
                    END;

                    IF NOT Rec.FINDSET THEN BEGIN
                       ERROR('Please Fill in the Financial Amount(s).!!!');
                    END;
                end;
            }
            action("Proceed to Technical?")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = WorkCenterLoad;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    rec5: Record "Procurement Request";
                    rec7: Record Bidders;
                    supplierrec: Record "Prequalified Suppliers1";
                    rfqreport: Report "Request for Quotation";
                    Supplierrec2: Record "Supplier Selection1";
                    setuprec: Record "Purchases & Payables Setup";
                    emailrec: Record "Email Account" temporary;
                    emailrecScenario: Codeunit "Email Scenario";
                    emailcu: Codeunit "Email Message";
                    emailcuEmail: Codeunit Email;
                    emailhdr: Text;
                    emailbody: Text;
                begin


                    Rec.RESET;
                     Rec.SETRANGE(Selected,TRUE);
                     IF Rec.FINDSET THEN BEGIN
                       REPEAT
                         Rec."Passed Technical":=TRUE;
                         Rec.MODIFY(TRUE);
                         UNTIL Rec.NEXT=0;
                       END;
                       MESSAGE('Done');
                    //         rec5.RESET;
                    //   rec5.GET("Requisition No");
                    //   rec5."In Technical?":=TRUE;
                    //   rec5."In Financial?":=TRUE;
                    //   //rec5."In Award?":=TRUE;
                    //   //rec5."Pending LPO?":=TRUE;
                    //   rec5.MODIFY;
                    //   MESSAGE('Please Proceed in a separate Window');
                    // CurrPage.CLOSE;
                end;
            }
        }
    }

    var
        FileDirectory: Text[50];
        FileName: Text[500];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer: Record Customer;
        Customer2: Record Customer;
        SupplierSelect: Record "Supplier Selection1";
        SupplierSelect2: Record "Supplier Selection1";
        Mail: Codeunit Mail;
        MailSent: Boolean;
        PrequalifiedSupRec: Record "Prequalified Suppliers1";
        Subject: Text[250];
        Body: Text[250];
        CCName: Text[30];
        GLsetup: Record "General Ledger Setup";
        SMTPMail: Codeunit "Email Message";
        smtpmailEmail: Codeunit Email;
        UserSetup: Record "User Setup";
        Emp: Record Employee;
        SenderName: Text[250];
        SenderAddress: Text[250];
        Recipients: Text[250];
        ProcurementRequest: Record "Procurement Request";
        SearchString: Text[250];
        RecLink: Record "Record Link";
        ProcurementReqRef: RecordRef;
        Trash: Record "Procurement Request";
        PurchSetup: Record "Purchases & Payables Setup";
        TenderBids: Record "Tender Bids";
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        CompInfo: Record "Company Information";
        Seeapproved: Boolean;
        Seeapproved2: Boolean;
        Seeapproved3: Boolean;
        quotationopening: Boolean;
        openingbl: Boolean;
        openingbl2: Boolean;
        openingbl3: Boolean;
        openingbl4: Boolean;
        openingbl5: Boolean;
        openingbl6: Boolean;
        "ineval?": Boolean;
        seepersons: Boolean;
        seelpo: Boolean;
        Doctype: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","Imprest Memo","staff Claims","Payment Voucher","Petty Cash",Imprest,Surrender,Payroll,"Store Requisition","Purchase Requisition","Leave Application","Bank Transfer","Transport Requisition",Sclaims,"Salary Voucher","Grant Funding Application",Procurement;
        ProcurementRequestLines: Record "Procurement Request Lines";
        WindowisOpen: Boolean;
        QuotationReport: Report "Request for Quotation";
        Suppliers: Record "Supplier Selection1";
        DocAttached: Record "Document Attachment";
        Purch: Record "Purchase Header";
}
