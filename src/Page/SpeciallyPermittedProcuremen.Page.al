page 70045 "Specially Permitted Procuremen"
{
    SourceTable = "Procurement Request";
    SourceTableView = where("Process Type" = const("Specially Permitted"));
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
                }
                field("Procurement Plan No"; "Procurement Plan No")
                {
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
                field("Process Type"; "Process Type")
                {
                }
                field("Document No"; "Document No")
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
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action1000000023)
                {
                    RunObject = page "Tender Specifications";
                    Caption = 'Technical Specifications';
                    RunPageLink = "Requisition No" = field(No);
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Action1000000018)
                {
                    RunObject = page Bidders;
                    Caption = 'Bidders';
                    RunPageLink = "Ref No." = field(No);
                    Promoted = true;
                    PromotedCategory = Process;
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
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action("Page Supplier Selection")
                {
                    RunObject = page "Supplier Selection";
                    Caption = 'Select Prequalified Suppliers';
                    RunPageView = sorting("Reference No.", "Supplier Name");
                    RunPageLink = "Reference No." = field(No), "Supplier Category" = field("Supplier Category");
                }
                action(Action1000000013)
                {
                    Caption = 'Send Approval Request';
                    Promoted = true;
                    PromotedIsBig = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ApprovalMgt: Codeunit "Approvals Mgmt.";
                    begin
                        //ApprovalMgt.SendProcApprovalRequest(Rec);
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
                        REPORT.RUN(70002,TRUE,TRUE,SupplierSelect);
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
                        // REPORT.RUN(70004,TRUE,TRUE,Rec);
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
                        REPORT.RUN(70003,TRUE,TRUE,TenderBids);
                    end;
                }
            }
        }
    }

    var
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

    procedure PrintToBullZip()
    begin
        SupplierSelect.SETRANGE(SupplierSelect."Reference No.",No);

        ReportID :=70002;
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

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Process Type":="Process Type"::"Specially Permitted";
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        "Process Type":="Process Type"::"Specially Permitted";
    end;
}
