page 70038 "Direct RFQ"
{
    DeleteAllowed = false;
    SourceTable = "Procurement Request";
    SourceTableView = where("Process Type" = const(Direct));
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
                    TableRelation = "Requisition Header1" where("Process Type" = filter(Direct));
                }
                field("Procurement Plan No"; "Procurement Plan No")
                {
                }
                field("Procurement Plan Item"; "Procurement Plan Item")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("User ID"; "User ID")
                {
                }
                field(Status; Status)
                {
                }
                field("Supplier Category"; "Supplier Category")
                {
                }
                field("Process Type"; "Process Type")
                {
                    Editable = false;
                }
                field("Document No"; "Document No")
                {
                    Visible = false;
                }
                field("Vendor No"; "Vendor No")
                {

                    trigger OnValidate()
                    begin
                          IF CONFIRM('Are u sure u want to buy from this supplier',TRUE) THEN BEGIN
                            PurchReq.RESET;
                            PurchReq.SETRANGE("No.","Requisition No");
                           IF PurchReq.FINDSET THEN BEGIN
                               //PurchReq.GET("Requisition No") THEN
                              IF USERID = PurchReq."Assigned User ID" THEN BEGIN
                               PurchReq."Supplier Code":="Vendor No";
                               PurchReq.MODIFY;
                              END ELSE ERROR( 'User %1 has not been assigned permission to generate Purchase Order for this requisition',USERID);
                        END;
                        END;// ELSE ERROR('No Supplier has won this tender');
                    end;
                }
                field("Generate Multiple LPO"; "Generate Multiple LPO")
                {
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
            group(Action1000000021)
            {
                Caption = 'Request for EOI';
                action(Action1000000019)
                {
                    RunObject = page "Tender Mandatory Requirements";
                    Caption = 'Mandatory Requirements';
                    RunPageLink = "Tender No" = field(No);
                }
                action(Action1000000023)
                {
                    RunObject = page "Tender Specifications";
                    Caption = 'Technical Specifications';
                    RunPageLink = "Requisition No" = field(No);
                }
                action(Action1000000018)
                {
                    RunObject = page Bidders;
                    Caption = 'Bidders';
                    RunPageLink = "Ref No." = field(No);
                }
                action(Action1000000017)
                {
                    RunObject = page "Tender Bidders Summary";
                    Caption = 'Opening Summary';
                    RunPageLink = "Ref No." = field(No);
                }
                action("<Page Supplier Selection>")
                {
                    RunObject = page "Tender Supplier";
                    Caption = 'Bidders Supplier Selection';
                    RunPageView = sorting("Reference No.", "Supplier No");
                    RunPageLink = "Reference No." = field(No);
                }
                action("Attach Memo")
                {
                    Caption = 'Attach Justification Memo';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Attach;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        filename: Text;
                        filecu: Codeunit "File Management";
                        setuprec: Record "Purchases & Payables Setup";
                    begin
                        setuprec.RESET;
                        setuprec.GET;
                        filename:=BC14Compatibility.OpenFileDialog('Attach Justification Memo','Select Memo Name','');
                        IF filename <>'' THEN BEGIN
                           BC14Compatibility.CopyClientFile(filename,setuprec."Direct Documents Path"+filecu.GetFileName(filename),TRUE);
                           "Justification Memo":= setuprec."Direct Documents Path"+filecu.GetFileName(filename);
                           MESSAGE('Memo Attached Successfully!');
                        END;
                    end;
                }
                action("View Memo")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Document;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        IF "Justification Memo"<>'' THEN BEGIN
                            HYPERLINK("Justification Memo");
                        END;
                    end;
                }
                action(Action1000000013)
                {
                    Caption = 'Send Approval Request';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        IF CustomApprovalMgt.CheckProcApprovalPossible(Rec) THEN
                          CustomApprovalMgt.OnSendProcDocForApproval(Rec);
                    end;
                }
                action(Action2)
                {
                    Caption = 'Cancel Approval Request';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Cancel;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
                    begin
                        CustomApprovalMgt.OnCancelProcDocApprovalRequest(Rec);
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
                action(Action3)
                {
                    Caption = 'Generate Purchase Order';
                    Promoted = true;
                    Enabled = GenerateLPO;
                    PromotedIsBig = true;
                    Image = CreateBinContent;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        Purchline: Record "Purchase Line";
                        Budgetrec: Record "Procurement Request Lines";
                        setuprec99: Record "General Ledger Setup";
                        Purchline23: Record "Procurement Request Lines";
                    begin
                        ValidateLines;
                        IF "Direct?"=TRUE THEN BEGIN
                           IF "Justification Memo"='' THEN BEGIN
                               ERROR('You must Attach a Justification Memo in Direct Procurement Method!');
                           END;
                        END;
                        //==========================================================================
                        Purchline23.RESET;
                        Purchline23.SETFILTER(Purchline23."Requisition No",No);
                        IF Purchline23.FINDSET THEN REPEAT
                                 //ERROR('%1',Purchline23."Unit Price");
                                  //Purchline23.TESTFIELD(Purchline23.Activity);
                                 IF Purchline23.Type=Purchline23.Type::Item THEN BEGIN
                                    setuprec99.RESET; //ERROR('*%1',Purchline23."Unit Price");
                                    setuprec99.GET;
                                    Budgetrec.RESET;
                                    Budgetrec.SETFILTER(Budgetrec."Procurement Plan",'%1',Purchline23."Procurement Plan");
                                    Budgetrec.SETFILTER(Budgetrec."Procurement Plan Item",'%1',Purchline23."Procurement Plan Item");
                                    IF Budgetrec.FINDSET THEN BEGIN
                                      // ERROR('**%1  %2',Purchline23."Unit Price",Budgetrec."Unit Price");
                                       IF Budgetrec."Unit Price"<Purchline23."Unit Price" THEN BEGIN
                                          MESSAGE('You have Quoted a Higher Cost Per Item As Compared to the Budget.\Current Budget Figure %1\Your Figure: %2',Budgetrec."Unit Price",Purchline23."Unit Price");
                                          EXIT;
                                       END;
                                    END;
                                 END;
                        UNTIL Purchline23.NEXT=0;
                        //=========================================================================

                        TESTFIELD(Title);
                        TESTFIELD("Vendor No");
                        TESTFIELD("Requisition No");
                        TESTFIELD("Supplier Category");

                        IF NOT "Generate Multiple LPO" THEN
                          PurchReq.RESET;
                        PurchReq.SETRANGE("No.","Requisition No");
                        IF PurchReq.FINDSET THEN
                        //IF PurchReq.GET("Requisition No")  THEN
                        //IF PurchReq.Status = PurchReq.Status::Released THEN BEGIN
                        CALCFIELDS("Procurement Amount");
                        PurchReq.CALCFIELDS(Amount);

                        IF "Procurement Amount" > PurchReq.Amount THEN
                        ERROR('The Procurement Amount %1 cannot be more than the Purchase Request Approved Amount %2',"Procurement Amount",PurchReq.Amount);

                          IF CONFIRM('Are you sure you want to generate Purchase Order for the selected Vendor No '+"Vendor No"+ '?',TRUE) THEN BEGIN
                          IF USERID = PurchReq."Assigned User ID" THEN
                           PurchReq.CreatePurchaseOrderProcMethod(Rec)
                          ELSE ERROR( 'User %1 has not been assigned permission to generate Purchase Order for this requisition',USERID);
                          END ELSE EXIT;

                        //END

                        //ELSE ERROR(Text000);

                        CurrPage.CLOSE;
                    end;
                }
            }
            group(Action1000000012)
            {
                Caption = 'Reports';
                action(Action1000000010)
                {
                    Caption = 'Request for Quotations';

                    trigger OnAction()
                    begin
                        //SupplierSelect.RESET;
                        //SupplierSelect.SETRANGE(SupplierSelect."Reference No.",No);
                        //IF SupplierSelect.FIND('-') THEN BEGIN
                        //REPEAT
                        //REPORT.RUN(51511272,TRUE,TRUE,Rec);
                        //UNTIL SupplierSelect.NEXT=0;
                        //END;

                        SupplierSelect.RESET;
                        SupplierSelect.SETFILTER("Reference No.",No);
                        REPORT.RUN(51511025,TRUE,TRUE,SupplierSelect);
                        SupplierSelect.RESET;
                    end;
                }
                // BC29: Report 'Missing Report 51511025' is missing
                // action(Action1000000008)
                // {
                    // RunObject = report "Missing Report 51511025";
                    // Caption = 'Print';
                    // Visible = false;
                    // Image = Print;

                    // trigger OnAction()
                    // begin

                        // //SupplierSelect.RESET;
                        // //SupplierSelect.SETRANGE(SupplierSelect."Reference No.",No);
                        // //IF SupplierSelect.FIND('-') THEN BEGIN
                        // //REPEAT
                        // REPORT.RUN(51511272,TRUE,TRUE,Rec);
                        // //UNTIL SupplierSelect.NEXT=0;
                        // //END;
                        // //SupplierSelect.RESET;
                    // end;
                // }
                action(Action1000000002)
                {
                    Caption = 'Cost Comparison Sheet';

                    trigger OnAction()
                    begin
                        TenderBids.RESET;
                        TenderBids.SETFILTER(TenderBids."Requisition No",No);
                        REPORT.RUN(51511393,TRUE,TRUE,TenderBids);
                    end;
                }
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        ApprovalsMgmtOpen: Codeunit "Approvals Mgmt.";
        FileDirectory: Text[100];
        FileName: Text[100];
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
        CompInfo: Record "Company Information";
        TenderBids: Record "Tender Bids";
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        CustomApprovalMgt: Codeunit "Custom Approvals Mgmt.";
        PurchReq: Record "Purchase Header";
        Text000: Label 'The Status has to be Released';
        Text001: Label 'A Purchase Order has already been created for this Requisition';
        GenerateLPO: Boolean;
        Doctype: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","Imprest Memo","staff Claims","Payment Voucher","Petty Cash",Imprest,Surrender,Payroll,"Store Requisition","Purchase Requisition","Leave Application","Bank Transfer","Transport Requisition",Sclaims,"Salary Voucher","Grant Funding Application",Procurement;

    procedure PrintToBullZip()
    begin
        SupplierSelect.SETRANGE(SupplierSelect."Reference No.",No);

        ReportID :=51511025;
        FileDirectory := 'C:\Users\Jake\Desktop';

        REPORT.SAVEASPDF(ReportID, FileDirectory,Rec);
        //REPORT.SAVEASPDF(FileDirectory);

        /*
            CREATE(BullZipPDF);


        //ReportID := REPORT::"Customer - List";
        ReportID :=50050;
        FileDirectory := 'C:\ERC\';

        Window.OPEN('processing Supplier ######################1##');

        Object.GET(Object.Type::Report,'',ReportID);

        IF SupplierSelect.FINDSET THEN REPEAT
          Window.UPDATE(1,SupplierSelect."Supplier Name");
          FileName := SupplierSelect."Supplier Name" + '.pdf';
          BullZipPDF.Init;
          BullZipPDF.LoadSettings;
          RunOnceFile := BullZipPDF.GetSettingsFileName(TRUE);
          BullZipPDF.SetValue('Output',FileDirectory+FileName);
          BullZipPDF.SetValue('Showsettings', 'never');
          BullZipPDF.SetValue('ShowPDF', 'no');
          BullZipPDF.SetValue('ShowProgress', 'no');
          BullZipPDF.SetValue('ShowProgressFinished', 'no');
          BullZipPDF.SetValue('SuppressErrors', 'yes');
          BullZipPDF.SetValue('ConfirmOverwrite', 'no');
          BullZipPDF.WriteSettings(TRUE);
          SupplierSelect2 := SupplierSelect;
          SupplierSelect2.SETRECFILTER;
          REPORT.RUNMODAL(ReportID,FALSE,FALSE,SupplierSelect2);

          TimeOut := 0;
          WHILE EXISTS(RunOnceFile) AND (TimeOut < 10) DO BEGIN
              SLEEP(1000);
              TimeOut := TimeOut + 1;
          END;



        Subject:='REQUEST FOR QUOTATION '+SupplierSelect."Reference No.";
        Body:='Please find attached Quotation';
        CCName:='chelimo@erc.go.ke';
        //E-mail the files
        PrequalifiedSupRec.RESET;
        PrequalifiedSupRec.SETRANGE(PrequalifiedSupRec.Name,SupplierSelect."Supplier Name");
        IF  PrequalifiedSupRec.FIND('-') THEN

        MailSent := Mail.NewMessage(PrequalifiedSupRec."E-mail",CCName,Subject,Body,FileDirectory+FileName,TRUE);
        {IF MailSent THEN
        MESSAGE('Message sent')
        ELSE
        MailSent := Mail.Send();}

        UNTIL SupplierSelect.NEXT = 0;

        Window.CLOSE;
         */
    end;

    procedure ValidateLines()
    var
        Purchline: Record "Purchase Line";
        Workplanrec: Record "Procurement Plan 1";
        procrec: Record "Procurement Plan 1";
        peadminrec: Record "Procurement Plan 1";
        K: Integer;
    begin
                         //=======To Validate G/L Accounts or Items Or Fixed Assets on Lines before sending for Approvals============
        K:=0;
        Purchline.RESET;
        Purchline.SETFILTER(Purchline."Requisition No",No);
        IF Purchline.FINDSET THEN REPEAT
                            K+=1;
                             /*IF Purchline."Activity Type"=Purchline."Activity Type"::WorkPlan THEN BEGIN
                                Workplanrec.RESET;
                                Workplanrec.SETFILTER(Workplanrec.Code,Purchline.Activity);
                                Workplanrec.SETFILTER(Workplanrec."Work Plan Code",Purchline."Current Budget");
                               // type:=type::"G/L Account";
                                Workplanrec.FINDSET;
                                IF Purchline.No<>Workplanrec."G/L Account" THEN BEGIN
                                   //error('1. %1\2 %2',Purchline."No.",Workplanrec."G/L Account");
                                   ERROR('Purchase Line No: '+FORMAT(K) +'\There is a Mismatch in your G/L Accounts Code as Compared to Budget Setup.\Please Click Update Activity Code or Consult Finance!!!');
                                END;
                            END;
                            IF Purchline."Activity Type"=Purchline."Activity Type"::"Admin & PE" THEN BEGIN
                                peadminrec.RESET;
                                peadminrec.SETFILTER(peadminrec.Code,Purchline."Current Budget");
                                peadminrec.SETFILTER(peadminrec."PE Activity Code",Purchline.Activity);
                                IF peadminrec.FINDSET THEN BEGIN
                                    //type:=type::"G/L Account";
                                    IF Purchline.No<>peadminrec."G/L Account" THEN BEGIN
                                         ERROR('Purchase Line No: '+FORMAT(K) +'\There is a Mismatch in your G/L Accounts Code as Compared to Budget Setup.\Please Click Update Activity Code or Consult Finance!!!');

                                    END;
                                END;
                            END;*/

                            IF Purchline."Activity Type"=Purchline."Activity Type"::"Proc Plan" THEN BEGIN
                                procrec.RESET;
                                procrec.SETFILTER(procrec."Plan Year",Purchline."Current Budget"); //error(Purchline."Current Budget");
                                procrec.SETFILTER(procrec."Plan Item No",Purchline.Activity);
                                IF procrec.FINDSET THEN BEGIN
                                      IF procrec.Type=procrec.Type::"G/L Account" THEN BEGIN
                                        IF Purchline.Type<>Purchline.Type::"G/L Account" THEN BEGIN
                                            ERROR('Purchase Line No: '+FORMAT(K) +'\There is a Mismatch in your Type Field as Compared to Budget Setup.\Please Click Update Activity Code or Consult Finance!!!');

                                        END;
                                        IF Purchline."No."<>procrec."No." THEN BEGIN
                                            ERROR('Purchase Line No: '+FORMAT(K) +'\There is a Mismatch in your No. Field Code as Compared to Budget Setup.\Please Click Update Activity Code or Consult Finance!!!');

                                        END;
                                      END;
                                      IF procrec.Type=procrec.Type::Item THEN BEGIN
                                        IF Purchline.Type<>Purchline.Type::Item THEN BEGIN
                                            ERROR('Purchase Line No: '+FORMAT(K) +'\There is a Mismatch in your Type Field as Compared to Budget Setup.\Please Click Update Activity Code or Consult Finance!!!');

                                        END;
                                        IF Purchline."No."<>procrec."No." THEN BEGIN
                                            ERROR('Purchase Line No: '+FORMAT(K) +'\There is a Mismatch in your No. Field Code as Compared to Budget Setup.\Please Click Update Activity Code or Consult Finance!!!');

                                        END;

                                      END;
                                      IF procrec.Type=procrec.Type::"Fixed Asset" THEN BEGIN
                                        IF Purchline.Type<>Purchline.Type::"Fixed Asset" THEN BEGIN
                                            ERROR('Purchase Line No: '+FORMAT(K) +'\There is a Mismatch in your Type Field as Compared to Budget Setup.\Please Click Update Activity Code or Consult Finance!!!');

                                        END;
                                        IF Purchline."No."<>procrec."No." THEN BEGIN
                                            ERROR('Purchase Line No: '+FORMAT(K) +'\There is a Mismatch in your No. Field Code as Compared to Budget Setup.\Please Click Update Activity Code or Consult Finance!!!');

                                        END;

                                      END;


                                END;
                            END;
             UNTIL Purchline.NEXT=0;
                         //==========================================================================================================
    end;

    trigger OnOpenPage()
    begin
        IF "Generate Multiple LPO" THEN
        GenerateLPO:=FALSE
        ELSE
        GenerateLPO:=TRUE;
    end;

    trigger OnAfterGetRecord()
    begin
        IF "Generate Multiple LPO" THEN
        GenerateLPO:=FALSE
        ELSE
        GenerateLPO:=TRUE;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Process Type":="Process Type"::Direct;
         "Direct?":=TRUE;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        "Process Type":="Process Type"::Direct;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        IF "Generate Multiple LPO" THEN
        GenerateLPO:=FALSE
        ELSE
        GenerateLPO:=TRUE;
    end;
}
