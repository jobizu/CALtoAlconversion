page 70153 "Tender Bids A"
{
    SourceTable = "Tender Bids";
    SourceTableView = sorting("Requisition No", "Bidder Name", "Bidder Email", No, "Line No") where("Evaluation Decision" = const(Responsive), "Financial Evaluation Decision" = const(Pass));
    PageType = List;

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
                field("Evaluation Decision"; "Evaluation Decision")
                {
                }
                field("Technical Score"; "Technical Score")
                {
                }
                field("Financial Evaluation Decision"; "Financial Evaluation Decision")
                {
                }
                field("Financial Score"; "Financial Score")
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
            action("Start Technical Evaluation")
            {
                Caption = 'Submit Technical Evaluation';
                Promoted = true;
                Visible = false;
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
                    //Rec.SETFILTER(Amount,'<>%1',0);
                    IF Rec.FINDSET THEN BEGIN
                     //MESSAGE('Financial Evaluation can begin in a separate Menu..');
                          rec5.RESET;
                       rec5.GET("Requisition No");
                       rec5."In Technical?":=TRUE;
                      // rec5."In Financial?":=TRUE;
                      // rec5."In Award?":=TRUE;
                       //rec5."Pending LPO?":=TRUE;
                       rec5.MODIFY;
                     NotifyTheSelectedVendor("Linked vendor",Description,"Requisition No");
                    MESSAGE('Please Proceed To Financial Evaluation in a separate Window');
                    CurrPage.CLOSE;
                    END;

                    //IF NOT Rec.FINDSET THEN BEGIN
                      // ERROR('Please Fill in the Financial Amount(s).!!!');
                    //END;
                end;
            }
            action("Technical Attachments")
            {
                RunObject = page "Bid Filed Document";
                RunPageLink = "No." = field("Requisition No"), "Vendor No" = field("Linked vendor"), "Evaluation Type" = const(Technical);
                Promoted = true;
                Image = Documents;
                PromotedCategory = Category4;
            }
            action("Start Financial Evaluation")
            {
                Caption = 'Submit Financial Evaluation';
                Promoted = true;
                Visible = false;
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
                      // rec5."In Technical?":=TRUE;
                       rec5."In Financial?":=TRUE;
                       //rec5."In Award?":=TRUE;
                      // rec5."Pending LPO?":=TRUE;
                       rec5.MODIFY;
                     NotifyTheSelectedVendor("Linked vendor",Description,"Requisition No");
                    MESSAGE('Please Proceed Award Stage in a separate Window');
                    CurrPage.CLOSE;
                    END;

                    IF NOT Rec.FINDSET THEN BEGIN
                       ERROR('Please Fill in the Financial Amount(s).!!!');
                    END;
                end;
            }
            action("Financial Attachments")
            {
                RunObject = page "Bid Filed Document";
                RunPageLink = "No." = field("Requisition No"), "Vendor No" = field("Linked vendor"), "Evaluation Type" = const(Financial);
                Promoted = true;
                Image = Documents;
                PromotedCategory = Category4;
            }
            action("Proceed to Award?")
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
                     NotifyTheSelectedVendor("Linked vendor",Description,"Requisition No");
                    MESSAGE('Please Proceed in a separate Window');
                    CurrPage.CLOSE;
                    END;

                    IF NOT Rec.FINDSET THEN BEGIN
                       ERROR('Please Fill in the Financial Amount(s).!!!');
                    END;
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

    local procedure NotifyTheSelectedVendor("VendorNo.": Code[50]; BidDescription: Text; RequisitionNo: Code[50])
    var
        Vendor: Record Vendor;
        SMTPSetup: Record "Email Account" temporary;
        smtpsetupScenario: Codeunit "Email Scenario";
        ObjCompany: Record "Company Information";
        Header: Text;
        SenderEmail: Text;
        ProcurementSetup: Record "Procurement Setup";
    begin
        /*ObjCompany.GET();
           Vendor.RESET;
           Vendor.SETRANGE("No.","VendorNo.");
           IF Vendor.FIND('-') THEN BEGIN
             Header:='Approval Notification Overview  ';
             IF ProcurementSetup.GET() THEN BEGIN
               SenderEmail:=ProcurementSetup."Default Proc Email Contact";
             END;
             IF Vendor."No." <> '' THEN BEGIN
               SMTPMail.CreateMessage(SenderEmail,SenderEmail,Vendor."E-Mail",Header,'',TRUE);
               SMTPMail.AppendBody('<br>');
               SMTPMail.AppendBody('Hello, ');
               SMTPMail.AppendBody('<br>');
               SMTPMail.AppendBody('You are registered to receive notifications related to '+ObjCompany.Name + '. This is a message to notify you that:');
               SMTPMail.AppendBody('<HR>');
               SMTPMail.AppendBody('You have been Awarded : ' +'<b>'+BidDescription + ':Reference Number: '+ RequisitionNo);
               SMTPMail.AppendBody('<br><br>');
               SMTPMail.AppendBody('<br>');
               SMTPMail.AppendBody('This is a system generated mail.');
               SMTPMail.AppendBody('<br>');
               SMTPMail.Send;
              MESSAGE('Vendor Notified Successfuly.');
             END;
           END;*/
    end;

    trigger OnOpenPage()
    begin
        /*
        IF "In Technical?"=TRUE THEN BEGIN
            IF "Quotation Evaluation"=TRUE THEN BEGIN
               openingbl3:=TRUE;
            END;
        END;

        IF "In Financial?"=TRUE THEN BEGIN
            IF "Quotation Evaluation"=TRUE THEN BEGIN
                openingbl4:=TRUE;
            END;
        END;
        IF "In Award?"=TRUE THEN BEGIN
           IF "Quotation Evaluation"=TRUE THEN BEGIN
               openingbl5:=TRUE;
           END;
        END;
        */
    end;
}
