page 70139 "Awarded RFP"
{
    DeleteAllowed = false;
    SourceTable = "Procurement Request";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(Control1000000000)
            {
                Caption = 'General';
                field(No; No)
                {
                }
                field(Title; Title)
                {
                }
                field("Requisition No"; "Requisition No")
                {
                    TableRelation = "Purchase Line" where("Process Type" = const('RFQ'), Ordered = const(false));
                }
                field("Current Budget"; "Current Budget")
                {
                    Editable = true;
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("User ID"; "User ID")
                {
                }
                field("Supplier Category"; "Supplier Category")
                {
                }
                field("Issued Date"; "Issued Date")
                {
                    Editable = true;
                }
                field("Return Date"; "Return Date")
                {
                    ShowMandatory = true;
                }
                field("Return Time"; "Return Time")
                {
                    ShowMandatory = true;
                }
                field("Validity Period"; "Validity Period")
                {
                }
                field("Extended Date"; "Extended Date")
                {
                }
                field("PO Type"; "PO Type")
                {
                    Visible = false;
                }
                field("Document No"; "Document No")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Does Not Require TOR"; "Does Not Require TOR")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Approval Path"; "Approval Path")
                {
                    Editable = false;
                }
                field("Asigned User"; "Asigned User")
                {
                    Editable = false;
                }
                field("Opening Person 1"; "Opening Person 1")
                {
                    Visible = openingbl2;
                    Editable = seepersons;
                }
                field("Opening Person 2"; "Opening Person 2")
                {
                    Visible = openingbl2;
                    Editable = seepersons;
                }
                field("Opening Person 3"; "Opening Person 3")
                {
                    Visible = openingbl2;
                    Editable = seepersons;
                }
            }
            part(Control1000000016; "Procurement Request Lines")
            {
                SubPageLink = "Requisition No" = field(No);
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000017)
            {
                Caption = 'Request for Quotation';
                action("Select Suppliers")
                {
                    Caption = 'Select Suppliers';
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = SelectField;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ApprovalMgt: Codeunit "Approvals Mgmt.";
                        selectsupplierspg: Page "Pre Qualified Suppliers";
                        selectsuppliersrec: Record "Prequalified Suppliers1";
                    begin
                        IF "Supplier Category"='' THEN BEGIN
                         ERROR('Please Select Category First!!!');
                        END;
                        selectsuppliersrec.RESET;
                        selectsuppliersrec.SETRANGE(selectsuppliersrec.Category,"Supplier Category");
                        selectsuppliersrec.SETRANGE(selectsuppliersrec."Fiscal Year","Current Budget");
                        //selectsuppliersrec.SETRANGE("Ref No.", No);
                        IF selectsuppliersrec.FINDSET THEN BEGIN
                           selectsupplierspg.GetRefnopg(No);
                           selectsupplierspg.SETTABLEVIEW(selectsuppliersrec);
                           //selectsupplierspg.GETRECORD(selectsuppliersrec);
                           selectsupplierspg.RUN;

                        END;
                    end;
                }
                action(Action4)
                {
                    Caption = 'Request for Quotation';
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = Replan;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        Text0000: Label 'Are you sure you want to Request for Quoation for record No %1';
                    begin
                        IF CONFIRM(Text0000,TRUE,No) THEN
                        RequestForQuotation;
                    end;
                }
                action(Bidders)
                {
                    RunObject = page Bidders;
                    RunPageLink = "Ref No." = field(No);
                    Visible = false;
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
                        /*RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUNMODAL;*/

                        ////19.10.2019...Hunaina
                        Purch.RESET;
                        Purch.SETRANGE("No.","Requisition No");
                        IF Purch.FINDSET THEN BEGIN
                        RecRef.GETTABLE(Purch);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUN;
                        END
                        ELSE
                        RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUN;


                        //////End 19.10.2019...Hunaina
                    end;
                }
                action("Preview RFQ")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = PrintVoucher;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        rfqreport: Report "Request for Quotation";
                        Supplierrec: Record "Supplier Selection1";
                    begin
                        // 51511025
                         Supplierrec.RESET;
                         Supplierrec.SETRANGE(Supplierrec."Reference No.",No);
                         IF Supplierrec.FINDSET THEN BEGIN
                           rfqreport.SETTABLEVIEW(Supplierrec);
                           rfqreport.RUN;
                         END;
                    end;
                }
                action("Notify Suppliers")
                {
                    Caption = 'Notify Suppliers';
                    Promoted = true;
                    Visible = true;
                    PromotedIsBig = true;
                    Image = Email;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        supplierrec: Record "Prequalified Suppliers1";
                        rfqreport: Report "Request for Quotation";
                        Supplierrec2: Record "Supplier Selection1";
                        setuprec: Record "Purchases & Payables Setup";
                        emailrec: Record "Email Account" temporary;
                        emailrecScenario: Codeunit "Email Scenario";
                        emailcu: Codeunit "Email Message";
                        emailcuEmail: Codeunit Email;
                        EmailHelper: Codeunit "Email Helper";
                        emailhdr: Text;
                        emailbody: Text;
                        AwardedBidders: Record "Tender Bids";
                    begin
                        CompInfo.GET();
                        supplierrec.RESET;
                        supplierrec.SETFILTER(supplierrec."Ref No.",No);
                        supplierrec.SETFILTER(supplierrec.Category,"Supplier Category");
                        supplierrec.SETFILTER(supplierrec.Selected,'=%1',TRUE);
                        IF supplierrec.FINDSET THEN  BEGIN
                        REPEAT
                           //Message('%1',supplierrec.Name);
                            supplierrec.TESTFIELD(supplierrec."E-mail");
                            Supplierrec2.RESET;
                            Supplierrec2.SETRANGE(Supplierrec2."Reference No.",No);
                            Supplierrec2.SETRANGE(Supplierrec2."Supplier Name",supplierrec.Name);
                            IF Supplierrec2.FINDSET THEN BEGIN
                              AwardedBidders.RESET;
                              AwardedBidders.SETRANGE("Requisition No", Supplierrec2."Reference No.");
                              AwardedBidders.SETRANGE("Bidder Name", Supplierrec2."Supplier Name");
                              IF AwardedBidders.FINDSET THEN BEGIN


                            // CLEAR(rfqreport);
                            // rfqreport.SETTABLEVIEW(Supplierrec2);
                             // setuprec.RESET;
                             // setuprec.GET;

                        /*///.....18.10.2019 Hunaina
                        FileDirectory:=setuprec."RFQ Documents Path";
                        FileName:='QUOTE_'+DELCHR('Quotation'+ ProcurementRequest.No+'_'+supplierrec.Name, '=', '/')+'.pdf';*/
                        //AwardedBidders.GET;

                        Window.OPEN('Notifying Suppliers....');
                         WindowisOpen:=TRUE;

                        /*//Saving the Quotation Document
                        IF FileName <>'' THEN BEGIN
                         REPORT.SAVEASPDF(70002,FileDirectory+FileName,Supplierrec2);
                          END;
                        //End Saving...18.10.2019 Hunaina*/

                              IF AwardedBidders.Selected = TRUE THEN BEGIN
                              emailhdr:='QUOTATION AWARD: '+ Title+' '+supplierrec.Name;
                              emailbody:='Dear '+supplierrec.Name+'<br><br>';
                              emailbody:=emailbody+'This is to notify you that you have been awarded this Quotation.<br><br>';
                              //emailbody:=emailbody+'Please print, fill and return to National Commission for Science Technology and Innovation Head Office<br><br>';
                              emailbody:=emailbody+'Kind Regards<br><br>';
                              emailrec.RESET;
                              emailrecScenario.GetDefaultEmailAccount(emailrec);
                              emailcu.Create(supplierrec."E-mail", emailhdr, emailbody, TRUE);

                              END ELSE BEGIN

                              emailhdr:='QUOTATION RESPONSE: '+ Title+' '+supplierrec.Name;
                              emailbody:='Dear '+supplierrec.Name+'<br><br>';
                              emailbody:=emailbody+'This is to notify you that you that your application for Quotation was unsuccessfully.<br><br>';
                              //emailbody:=emailbody+'Please print, fill and return to National Commission for Science Technology and Innovation Head Office<br><br>';
                              emailbody:=emailbody+'Kind Regards<br><br>';
                              emailrec.RESET;
                              emailrecScenario.GetDefaultEmailAccount(emailrec);
                              emailcu.Create(supplierrec."E-mail", emailhdr, emailbody, TRUE);
                              END;


                        /*//Add the Quotation document as an attachment when emailing ....18.10.2019 Hunaina
                            emailcu.AddAttachment(FileDirectory+FileName, FileName);*/


                            emailcuEmail.Send(emailcu, Enum::"Email Scenario"::Default);
                            END;
                            END;

                        UNTIL supplierrec.NEXT=0;
                        MESSAGE('Suppliers Notified Successfully!!');
                        CurrPage.CLOSE;
                        //"Issued Date":=TODAY;
                        END;
                    end;
                }
                action("Technical Evaluation")
                {
                    RunObject = page "Technical Evaluation";
                    RunPageLink = "Ref No." = field(No);
                    Promoted = true;
                    Visible = false;
                    Enabled = openingbl3;
                    PromotedIsBig = true;
                    Image = SetupColumns;
                    PromotedCategory = Process;
                }
                action("Financial Evaluation")
                {
                    RunObject = page "Financial Evaluation";
                    RunPageLink = "Ref No." = field(No);
                    Promoted = true;
                    Visible = false;
                    Enabled = openingbl4;
                    PromotedIsBig = true;
                    Image = SetupLines;
                    PromotedCategory = Process;
                }
                action(Award)
                {
                    RunObject = page "Award Quotation Evaluation";
                    RunPageLink = "Ref No." = field(No);
                    Promoted = true;
                    Visible = false;
                    Enabled = openingbl5;
                    PromotedIsBig = true;
                    Image = CashFlow;
                    PromotedCategory = Process;
                }
                action("Attach Minutes")
                {
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = Attach;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        torpath: Record "Purchases & Payables Setup";
                        filename: Text;
                        filecu: Codeunit "File Management";
                        rec5: Record "Procurement Request";
                    begin
                        filename:=BC14Compatibility.OpenFileDialog('Select Technical File(s)','Technical File','*.PDF|*.*');
                        IF filename<>'' THEN BEGIN
                           IF filecu.GetExtension(filename)<>'pdf' THEN BEGIN
                              ERROR('You can Only Attach PDF Files!!!');
                           END;
                           torpath.RESET;
                           torpath.GET;
                           torpath.TESTFIELD(torpath."RFQ Documents Path");
                           rec5.RESET;
                           rec5.GET(No);
                           BC14Compatibility.CopyClientFile(filename,torpath."RFQ Documents Path"+No+'_'+filecu.GetFileName(filename),TRUE);
                           MESSAGE('File Selected Successfully!');
                           rec5."Technical Minutes":=torpath."RFQ Documents Path"+No+'_'+filecu.GetFileName(filename);
                           rec5.MODIFY;
                        END;
                    end;
                }
                action("View Minutes")
                {
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = Documents;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        rec5: Record "Procurement Request";
                    begin
                        rec5.RESET;
                        rec5.GET(No);

                        IF rec5."Technical Minutes"<>'' THEN
                         HYPERLINK(rec5."Technical Minutes");
                    end;
                }
                action("Create LPO/LSO")
                {
                    Promoted = true;
                    Visible = seelpo;
                    PromotedIsBig = true;
                    Image = Purchase;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        temprec: Record "Procurement Request" temporary;
                        awardedrec: Record "Tender Bids";
                        awardedlines: Record "Procurement Request Lines";
                        reqline: Record "Purchase Line";
                        lineshere: Record "Procurement Request Lines";
                        TenderBids: Record "Tender Bids";
                    begin
                        /* IF "Minutes File"='' THEN BEGIN
                             ERROR('Please Attach Minutes!!!');
                         END;*/

                         IF "Quotation Finished?"=TRUE THEN BEGIN
                            ERROR('LPO has already been generated for this Quotation!!!');
                         END;



                        awardedrec.RESET;
                        awardedrec.SETFILTER(awardedrec."Requisition No",'%1',No);
                        awardedrec.SETFILTER(awardedrec.Selected,'%1',TRUE);
                        awardedrec.SETFILTER(awardedrec."Linked vendor",'<>%1','');
                        IF awardedrec.FINDSET THEN
                        BEGIN
                              REPEAT
                                 temprec.RESET;
                                 temprec.COPY(Rec);
                                 temprec."Vendor No":=awardedrec."Linked vendor";
                                 awardedlines.RESET;
                                 awardedlines.SETFILTER(awardedlines."Requisition No",'%1',No);
                                 //awardedlines.SETRANGE(awardedlines.Description,awardedrec."Item Description");
                                 IF awardedlines.FINDSET THEN BEGIN
                                    /*TenderBids.RESET;
                                    //TenderBids.SETRANGE(contactNo,awardedrec."Contact No");
                                    TenderBids.SETRANGE("Requisition No",awardedrec."Requisition No");
                                    IF TenderBids.FINDSET THEN//*/
                                    CreatePurchaseOrderRFQ(temprec,awardedlines."Line No",awardedrec.Amount,awardedrec)
                                    //ELSE
                                    //CreatePurchaseOrder(temprec,awardedlines."Line No",awardedrec.Amount);
                                 END;
                              UNTIL awardedrec.NEXT=0;
                              MESSAGE('LPO Created Successfully!!!. The Quotation has been Archived.');
                              "Quotation Finished?":=TRUE;
                              CurrPage.CLOSE;
                              //=========================================================mark line as used

                              lineshere.RESET;
                              lineshere.SETRANGE(lineshere."Requisition No",No);
                              IF lineshere.FINDSET THEN REPEAT
                                 reqline.RESET;
                                 reqline.SETRANGE(reqline."Requisition No","Requisition No");
                                 reqline.SETRANGE(reqline.Description,lineshere.Description);
                                 reqline.SETRANGE(reqline."Activity Type",lineshere."Activity Type");
                                 reqline.SETRANGE(reqline."Current Budget",lineshere."Current Budget");
                                 reqline.SETRANGE(reqline.Activity,lineshere.Activity);
                                 reqline.SETRANGE(reqline.Amount,lineshere.Amount);
                                 IF reqline.FINDSET THEN BEGIN
                                    //reqline."LPO Generated":=TRUE;
                                   reqline.Ordered:=TRUE;
                                    reqline.MODIFY;
                                 END;
                              UNTIL lineshere.NEXT=0;

                              //===========================================================================
                        END
                    end;
                }
                action(Action1000000025)
                {
                    Caption = 'Cost Comparison Sheet';
                    Promoted = true;
                    Visible = true;
                    Image = Worksheet;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        TenderBids.RESET;
                        TenderBids.SETFILTER(TenderBids."Requisition No",No);
                        REPORT.RUN(70003,TRUE,TRUE,TenderBids);
                    end;
                }
            }
            group(Action1000000026)
            {
                Caption = 'Reports';
                Visible = false;
                action(Action1000000019)
                {
                    Caption = 'Request for Quotations';
                    Promoted = true;
                    Visible = false;
                    Image = Report;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        SupplierSelect.RESET;
                        SupplierSelect.SETFILTER("Reference No.",No);
                        REPORT.RUN(70002,TRUE,TRUE,SupplierSelect);
                    end;
                }
                action(Action1000000022)
                {
                    Caption = 'Print';
                    Promoted = true;
                    Visible = false;
                    Image = Print;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        SupplierSelect.RESET;
                        SupplierSelect.SETFILTER(SupplierSelect."Reference No.",No);
                        REPORT.RUN(70004,TRUE,TRUE,SupplierSelect);
                        SupplierSelect.RESET;
                    end;
                }
                action(Action1000000023)
                {
                    Caption = 'Archive';
                    Promoted = true;
                    Visible = false;
                    Image = Archive;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Archive();
                    end;
                }
            }
            group(Action28)
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    ToolTip = 'Request approval of the document.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        IF CustomApprovalsMgmt.CheckProcApprovalPossible(Rec) THEN
                          CustomApprovalsMgmt.OnSendProcDocForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    ToolTip = 'Cancel the approval request.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = CancelApprovalRequest;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
                    begin
                        CustomApprovalsMgmt.OnCancelProcDocApprovalRequest(Rec);
                        WorkflowWebhookMgt.FindAndCancel(RECORDID);
                    end;
                }
                action(Approvals)
                {
                    AccessByPermission = tabledata "Approval Entry" = R;
                    Caption = 'Approvals';
                    ToolTip = 'View a list of the records that are waiting to be approved. For example, you can see who requested the record to be approved, when it was sent, and when it is due to be approved.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Image = Approvals;
                    PromotedCategory = Category8;

                    trigger OnAction()
                    var
                        WorkflowsEntriesBuffer: Record "Workflows Entries Buffer";
                    begin
                        Doctype:=Doctype::Procurement;
                        ApprovalsMgmtOpen.OpenApprovalEntriesPage(RECORDID);
                    end;
                }
                action(Action24)
                {
                    RunObject = page "Awarded Bidders";
                    Caption = 'Awarded Bidders';
                    RunPageLink = "Requisition No" = field(No);
                    Promoted = true;
                    Visible = openingbl3;
                    PromotedIsBig = true;
                    Image = Bin;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        supplierrec: Record "Prequalified Suppliers1";
                        rfqreport: Report "Request for Quotation";
                        Supplierrec2: Record "Supplier Selection1";
                        setuprec: Record "Purchases & Payables Setup";
                        Bidders: Record "Tender Bids";
                        reqlines: Record "Procurement Request Lines";
                    begin
                        /*ProcurementRequestLines.RESET;
                        ProcurementRequestLines.SETRANGE("Requisition No",No);
                        IF ProcurementRequestLines.FINDSET THEN BEGIN
                          REPEAT
                            Supplierrec2.RESET;
                            Supplierrec2.SETRANGE("Reference No.",No);
                            IF Supplierrec2.FINDSET THEN BEGIN
                              REPEAT
                                Bidders.RESET;
                                Bidders.SETRANGE("Requisition No",No);
                                Bidders.SETRANGE("Line No",ProcurementRequestLines."Line No");
                                Bidders.SETRANGE("Bidder Name",Supplierrec2."Supplier Name");
                                IF Bidders.FINDSET =FALSE THEN BEGIN
                          //IF NOT Bidders.GET(No,ProcurementRequestLines."Line No",Supplierrec2."Supplier Name") THEN BEGIN
                          Bidders.INIT;
                          Bidders."Line No":=ProcurementRequestLines."Line No";
                          Bidders.Type:=Bidders.Type::Item;
                          Bidders."Bidder Name":=Supplierrec2."Supplier Name";
                          Bidders.No:=ProcurementRequestLines.No;
                          Bidders.Description:=ProcurementRequestLines.Description;
                          Bidders.Quantity:=ProcurementRequestLines.Quantity;
                          Bidders."Unit of Measure":=ProcurementRequestLines."Unit of Measure";
                          Bidders."Unit Price":=ProcurementRequestLines."Unit Price";
                          Bidders."Requisition No":=No;
                          Bidders.INSERT;
                          END;

                          UNTIL Supplierrec2.NEXT=0
                          END;
                          UNTIL ProcurementRequestLines.NEXT=0;
                        END;*/
                    end;
                }
                action("Generate LPO/ Contract")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = ContractPayment;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        Dlg: Dialog;
                        optionselected: Integer;
                        Contractrec: Record "Contract Management Header";
                        conftxt2: Boolean;
                        NoSeriesMgt: Codeunit "No. Series";
                        PSetup: Record "Purchases & Payables Setup";
                        rfplines7: Record "Procurement Request Lines";
                    begin
                        TESTFIELD("Select Bidder Vendor No");
                        IF "LPO Generated"=TRUE THEN BEGIN
                            ERROR('Function already Run for this Document!!!');
                        END;
                        conftxt:=CONFIRM('Are you sure you want to Generate LPos or Contracts?');
                        IF FORMAT(conftxt)='Yes' THEN BEGIN
                           optionselected:=DIALOG.STRMENU('LPO,Contract',1,'Do you want to Generate LPO or a Contract?');
                           IF optionselected=2 THEN BEGIN
                              Contractrec.INIT;
                              Contractrec.Code:='';
                              PSetup.GET;
                              PSetup.TESTFIELD("Contract Nos");
                              if Contractrec.Code = '' then begin
                                  "No. Series" := PSetup."Contract Nos";
                                  if NoSeriesMgt.AreRelated(PSetup."Contract Nos", xRec."No. Series") then
                                      "No. Series" := xRec."No. Series";
                                  Contractrec.Code := NoSeriesMgt.GetNextNo("No. Series", 0D);
                              end else
                                  NoSeriesMgt.TestManual(PSetup."Contract Nos");

                              Contractrec.Date:=TODAY;
                              Contractrec."User Id":=USERID;
                              Contractrec."Contract Description":=Title;
                              Contractrec."Tender No":=No;
                              Contractrec.Supplier:="Select Bidder Vendor No";
                              Contractrec.INSERT;
                              conftxt2:=CONFIRM('Contract Created. Would you want to Open It?');
                              IF FORMAT(conftxt2)='Yes' THEN BEGIN
                                 PAGE.RUN(70052,Contractrec);
                              END;
                           END;
                           IF optionselected=1 THEN BEGIN
                              rfplines7.RESET;
                              rfplines7.SETFILTER(rfplines7."Requisition No",No);
                              rfplines7.FINDSET;
                              CreatePurchaseOrderFromRFP(Rec,rfplines7);
                              CurrPage.CLOSE;
                           END;

                          "LPO Generated":=TRUE;

                        END;
                    end;
                }
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        ApprovalsMgmtOpen: Codeunit "Approvals Mgmt.";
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
        EmailHelper: Codeunit "Email Helper";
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
        conftxt: Boolean;
        Text001: Label 'LPO No: %1 has been Created...';

    procedure RequestForQuotation()
    var
        UserSetup: Record "User Setup";
        Emp: Record Employee;
        SenderName: Text;
        SenderAddress: Text;
        Recipients: Text;
        SMTPMail: Codeunit "Email Message";
        smtpmailEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        ProcurementReqRef: RecordRef;
        SearchString: Text;
        RecLink: Record "Record Link";
        FileMangement: Codeunit "File Management";
        NoSuppliers: Integer;
    begin
        ReportID :=70002;
        NoSuppliers:=0;

        SupplierSelect.RESET;
        SupplierSelect.SETRANGE("Reference No.",No);
        SupplierSelect.SETRANGE(Invited,TRUE);
        IF SupplierSelect.FIND('-') THEN BEGIN

        Window.OPEN('processing Supplier ######################1##');
        Object.GET(Object.Type::Report,'',ReportID);

        CompInfo.GET;
        SenderAddress:=CompInfo."Administrator Email";
        SenderName:=CompInfo.Name;//Emp."First Name"+' '+Emp."Middle Name"+' '+Emp."Last Name";

        REPEAT

        Subject:='REQUEST FOR QUOTATION '+SupplierSelect."Reference No.";
        Body:='Dear Sir/Madam,<br><br>You are invited to submit quotation based on the attached document.<br><br>Thank you very much.<br><br>Kind regards,<br><br>NEMA Procument.';

        IF UserSetup.GET(USERID) THEN
        BEGIN

        PrequalifiedSupRec.RESET;
        PrequalifiedSupRec.SETRANGE(PrequalifiedSupRec.Name,SupplierSelect."Supplier Name");
        IF  PrequalifiedSupRec.FIND('-') THEN
        Recipients:=PrequalifiedSupRec."E-mail";

        NoSuppliers:=NoSuppliers+1;
        SMTPMail.Create(Recipients, Subject, Body, TRUE);
        FileName:=FileMangement.ServerTempFileName('.pdf');         //FileName:='Payslip.pdf';
        SupplierSelect2.RESET;
        SupplierSelect2.SETRANGE(SupplierSelect2."Supplier Name",SupplierSelect."Supplier Name");
        IF SupplierSelect2.FIND('-')THEN
        REPORT.SAVEASPDF(REPORT::"Request for Quotation",FileName,SupplierSelect2);
        EmailHelper.AddFileAttachment(SMTPMail, FileName, '');
        if not smtpmailEmail.Send(SMTPMail, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());

        END;

        UNTIL SupplierSelect.NEXT = 0;

        MESSAGE('RFP Successfully Sent to %1 Suppliers',NoSuppliers);

        Window.CLOSE;
        END ELSE ERROR('There are no Suppliers Selected!');
    end;

    procedure Archive()
    begin

        IF Rec.Status=Rec.Status::Open THEN
        BEGIN
        Trash.RESET;
        Trash.SETRANGE(Trash. No,Rec.No);
        Rec.Status:=Rec.Status::"Pending Approval";
        Rec."Process Type":=Rec."Process Type"::RFQ;
        MODIFY;
        MESSAGE('The Request For Quotation has been Archived');
        END;
    end;

    procedure RequestForProposal()
    var
        UserSetup: Record "User Setup";
        Emp: Record Employee;
        SenderName: Text;
        SenderAddress: Text;
        Recipients: Text;
        SMTPMail: Codeunit "Email Message";
        smtpmailEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        ProcurementReqRef: RecordRef;
        SearchString: Text;
        RecLink: Record "Record Link";
        FileMangement: Codeunit "File Management";
        NoSuppliers: Integer;
    begin
        ReportID :=70002;
        NoSuppliers:=0;

        SupplierSelect.RESET;
        SupplierSelect.SETRANGE("Reference No.",No);
        SupplierSelect.SETRANGE(Invited,TRUE);
        IF SupplierSelect.FIND('-') THEN BEGIN

        Window.OPEN('processing Supplier ######################1##');
        Object.GET(Object.Type::Report,'',ReportID);

        CompInfo.GET;
        SenderAddress:=CompInfo."Administrator Email";
        SenderName:=CompInfo.Name;//Emp."First Name"+' '+Emp."Middle Name"+' '+Emp."Last Name";

        REPEAT

        Subject:='REQUEST FOR QUOTATION '+SupplierSelect."Reference No.";
        Body:='Please find attached Quotation';

        IF UserSetup.GET(USERID) THEN
        BEGIN

        PrequalifiedSupRec.RESET;
        PrequalifiedSupRec.SETRANGE(PrequalifiedSupRec.Name,SupplierSelect."Supplier Name");
        IF  PrequalifiedSupRec.FIND('-') THEN
        Recipients:=PrequalifiedSupRec."E-mail";

        NoSuppliers:=NoSuppliers+1;
        SMTPMail.Create(Recipients, Subject, Body, TRUE);

        REPORT.SAVEASPDF(REPORT::"Request for Quotation",FileName,SupplierSelect);
        FileName:=FileMangement.ServerTempFileName('.pdf');
        EmailHelper.AddFileAttachment(SMTPMail, FileName, '');

        if not smtpmailEmail.Send(SMTPMail, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        END;

        UNTIL SupplierSelect.NEXT = 0;

        MESSAGE('RFP Successfully Sent to %1 Suppliers',NoSuppliers);

        Window.CLOSE;
        END ELSE ERROR('There are no Suppliers Selected!');
    end;

    procedure CreatePurchaseOrderFromRFP(var PurchaseRec: Record "Procurement Request"; var RFPLINES: Record "Procurement Request Lines")
    var
        Empl: Record Employee;
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "No. Series";
        UsersRec: Record "User Setup";
        PurchLine: Record "Contract Management Lines";
        Vend: Record Vendor;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseRecLine: Record "Contract Management Lines";
        ProcReq: Record "Procurement Request";
        ProcReq1: Record "Procurement Request";
        ProcReqLines: Record "Procurement Request Lines";
        Contractlines2: Record "Contract Lines";
        LineNo: Integer;
        reqheader: Record "Purchase Header";
        reqlines: Record "Purchase Line";
    begin
        //error('...%1..%2',Contractlines."Contract No",PurchaseRec.Code);
        WITH PurchaseRec DO BEGIN

        /*IF Ordered THEN
        ERROR('An LPO has already been generated for requisition No %1',PurchaseRec."No.");*/

        /*IF PurchaseRec."Supplier Code" = '' THEN
        ERROR(Text000);*/

        /*PurchaseRecLine.RESET;
        PurchaseRecLine.SETRANGE(PurchaseRecLine."Contract Header",PurchaseRec.Code);
        IF PurchaseRecLine.FIND('-') THEN BEGIN*/

        //Purchase Header
        PurchaseHeader.INIT;
        PurchaseHeader."Document Type":=PurchaseHeader."Document Type"::Order;
        PurchaseHeader."No.":='';
        PurchaseHeader."Buy-from Vendor No.":="Select Bidder Vendor No";
        PurchaseHeader.VALIDATE(PurchaseHeader."Buy-from Vendor No.");
        IF Vend.GET(PurchaseRecLine.Supplier) THEN
        PurchaseHeader."Supplier Type":=Vend."Supplier Type 1";
        PurchaseHeader."Posting Date":=TODAY;
        PurchaseHeader.VALIDATE("Posting Date");
        PurchaseHeader."Requisition No":=No;
        //PurchaseHeader."Contract No":=Code;
        //IF NOT PurchaseHeader.GET(PurchaseHeader."No.") THEN
        PurchaseHeader.INSERT(TRUE);
        END;


        RFPLINES.RESET;
        RFPLINES.SETFILTER(RFPLINES."Requisition No",No);
        IF RFPLINES.FINDSET THEN REPEAT
                // message('...%1',Contractlines2.Descriptison);
                //Purchase Lines
                LineNo:=LineNo+1000;
                //PurchaseLine.RESET;
                //PurchaseLine.SETRANGE(PurchaseLine."Document Type",PurchaseLine."Document Type"::Order);
                //PurchaseLine.SETRANGE(PurchaseLine."Document No.",PurchaseHeader."No.");
                //PurchaseLine.SETRANGE(PurchaseLine."Line No.",PurchaseRecLine."Line No");
                //PurchaseLine.SETRANGE(PurchaseLine."Buy-from Vendor No.",Supplier);
                //IF NOT PurchaseLine.FINDFIRST THEN BEGIN
                PurchaseLine.INIT;
                PurchaseLine."Document Type":=PurchaseLine."Document Type"::Order;
                PurchaseLine."Document No.":=PurchaseHeader."No.";
                PurchaseLine."Line No.":=LineNo;//PurchaseLine.VALIDATE(PurchaseLine."No.");
                PurchaseLine."Buy-from Vendor No.":="Select Bidder Vendor No";
                PurchaseLine.Type:=PurchaseLine.Type::"G/L Account";
                PurchaseLine."No.":=RFPLINES.No;
                PurchaseLine.VALIDATE("No.");
                PurchaseLine.Description:=RFPLINES.Description;
                PurchaseLine.Quantity:=RFPLINES.Quantity;
                PurchaseLine.VALIDATE(PurchaseLine.Quantity);
                PurchaseLine."Unit of Measure Code":='NO';
                PurchaseLine.VALIDATE("Unit of Measure Code");
                PurchaseLine.Quantity:=RFPLINES.Quantity;;
                PurchaseLine."Direct Unit Cost":=RFPLINES."Unit Price";
                PurchaseLine.VALIDATE(PurchaseLine."Direct Unit Cost");
                //PurchaseLine."Location Code":='';
                //PurchaseLine."Contract No":=Code;
                IF reqheader.GET("Requisition No") THEN BEGIN
                   reqlines.RESET;
                   reqlines.SETFILTER(reqlines."Requisition No",reqheader."No.");
                   IF reqlines.FINDSET THEN BEGIN
                      PurchaseLine."Activity Type":=reqlines."Activity Type";
                      PurchaseLine.Activity:=reqlines.Activity;
                      PurchaseLine."Current Budget":=reqlines."Current Budget";
                   END;
                END;
                PurchaseLine."Shortcut Dimension 1 Code":="Global Dimension 1 Code";
                PurchaseLine."Shortcut Dimension 2 Code":="Global Dimension 2 Code";
                IF NOT PurchaseLine.GET(PurchaseLine."Document Type"::Order,PurchaseHeader."No.",PurchaseLine."Line No.") THEN
                PurchaseLine.INSERT(TRUE);
                //END;
           UNTIL RFPLINES.NEXT = 0;
        //CODEUNIT.RUN(CODEUNIT::"Purch.-Quote to Order",PurchaseHeader);
        //END;

        MESSAGE(Text001,PurchaseHeader."No.");

        //PurchaseRec.Ordered:=TRUE;
        PurchaseRec.MODIFY;

        //END;
    end;

    trigger OnOpenPage()
    var
        glsetup: Record "General Ledger Setup";
    begin
        glsetup.RESET;
        glsetup.GET;
        "Current Budget":=glsetup."Current Budget";

        Seeapproved:=FALSE;
        IF Status=Status::Open THEN BEGIN
           Seeapproved:=TRUE;
        END;
        IF Status<>Status::Open THEN BEGIN
           Seeapproved2:=TRUE;
        END;
        IF (Status=Status::Released ) AND("Quotation Pending Opening"=FALSE)THEN BEGIN
           Seeapproved3:=TRUE;
        END;
        quotationopening:=FALSE;

        IF USERID="Asigned User" THEN BEGIN
           openingbl:=TRUE;
        END;

        IF "Quotation Pending Opening"=TRUE THEN BEGIN
            openingbl2:=TRUE;
        END;

        IF  "Quotation Evaluation"=FALSE THEN BEGIN
            // openingbl3:=TRUE;
        END;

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
        IF Status<>Status::Released THEN BEGIN
           openingbl3:=FALSE;
        END;
        IF "In Technical?"=TRUE THEN BEGIN
            openingbl3:=TRUE;
        END;
        IF "In Technical?"=FALSE THEN BEGIN
            openingbl3:=FALSE;
        END;
        IF (Status=Status::Released ) AND ("Quotation Pending Opening"=TRUE)THEN BEGIN
           openingbl3:=TRUE;
           IF "Quotation Evaluation"=TRUE THEN BEGIN
              seepersons:=FALSE;
           END;
           IF "Quotation Evaluation"=FALSE THEN BEGIN
              seepersons:=TRUE;
           END;

        END;
        //message('%1',Seeapproved3);
        IF "Pending LPO?"=TRUE THEN BEGIN
          seelpo :=TRUE;
        END;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Process Type":="Process Type"::RFP;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        "Process Type":="Process Type"::RFP;
    end;
}
