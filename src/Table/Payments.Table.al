table 57000 Payments
{
    LookupPageId = "Payments Documents";
    DrillDownPageId = "Payments Documents";

    fields
    {
        field(1; "No."; Code[20])
        {
            NotBlank = false;
            Editable = true;

            trigger OnValidate()
            begin

                IF "Payment Type"="Payment Type"::"Payment Voucher" THEN BEGIN
                  IF "No."<>xRec."No." THEN
                      NoSeriesMgt.TestManual(CashMgt."PV Nos");
                  END;

                IF "Payment Type"="Payment Type"::Imprest THEN BEGIN
                  IF "No."<>xRec."No." THEN
                      NoSeriesMgt.TestManual(CashMgt."Imprest Nos");

                 END;
                 IF "Payment Type"="Payment Type"::"Warrant Voucher" THEN BEGIN
                  IF "No."<>xRec."No." THEN
                      NoSeriesMgt.TestManual(CashMgt."Imprest Voucher Nos");

                 END;

                IF "Payment Type"="Payment Type"::"Petty Cash" THEN BEGIN
                  IF "No."<>xRec."No." THEN
                      NoSeriesMgt.TestManual(CashMgt."Petty Cash Nos");
                 END;

                //petty cash surrender
                  IF "Payment Type"="Payment Type"::"Petty Cash Surrender" THEN BEGIN
                  IF "No."<>xRec."No." THEN
                      NoSeriesMgt.TestManual(CashMgt."Petty Cash Surrender Nos");
                 END;

                 IF "Payment Type"="Payment Type"::"Imprest Surrender" THEN BEGIN
                  IF "No."<>xRec."No." THEN
                      NoSeriesMgt.TestManual(CashMgt."Imprest Surrender Nos");
                  END;
                  IF "Payment Type"="Payment Type"::"Staff Claim" THEN BEGIN
                    IF "No."<>xRec."No." THEN
                      NoSeriesMgt.TestManual(CashMgt."Staff Claim Nos.");
                    END;
                  IF "Payment Type"="Payment Type"::"Standing Imprest" THEN BEGIN
                  IF "No."<>xRec."No." THEN
                    NoSeriesMgt.TestManual(CashMgt."Standing Imprest Nos");
                  END;
                  IF "Payment Type"="Payment Type"::"Standing Imprest Surrender" THEN BEGIN
                  IF "No."<>xRec."No." THEN
                    NoSeriesMgt.TestManual(CashMgt."Standing Imprest Surrender Nos");

                  END;
            end;
        }
        field(2; Date; Date)
        {
        }
        field(3; Type; Code[20])
        {
        }
        field(4; "Pay Mode"; Code[20])
        {
            TableRelation = "Pay Mode";
        }
        field(5; "Cheque No"; Code[20])
        {

            trigger OnValidate()
            begin
                /*
                IF "Cheque No"<>'' THEN BEGIN
                PV.RESET;
                PV.SETRANGE(PV."Cheque No","Cheque No");
                IF PV.FIND('-') THEN BEGIN
                IF PV."No." <> "No." THEN
                   ERROR(Text002);
                END;
                END;
                */
            end;
        }
        field(6; "Cheque Date"; Date)
        {
        }
        field(7; "Bank Code"; Code[20])
        {
        }
        field(8; Payee; Text[150])
        {
        }
        field(9; "On behalf of"; Text[150])
        {
        }
        field(10; "Created By"; Code[50])
        {
            Editable = true;
        }
        field(11; Posted; Boolean)
        {
            Editable = true;
        }
        field(12; "Posted By"; Code[50])
        {
            Editable = true;
        }
        field(13; "Posted Date"; Date)
        {
            Editable = true;
        }
        field(14; "Shortcut Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1,"Shortcut Dimension 1 Code");
            end;
        }
        field(15; "Shortcut Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2,"Shortcut Dimension 2 Code");
            end;
        }
        field(16; "Time Posted"; Time)
        {
        }
        field(17; "Total Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("PV Lines".Amount where(No = field("No.")));
            Editable = false;
        }
        field(18; "Paying Bank Account"; Code[20])
        {
            TableRelation = if ("Payment Type" = const("Payment Voucher")) "Bank Account" where(Type = filter(Bank | "Petty Cash")) else if ("Payment Type" = const(Imprest)) "Bank Account" where(Type = filter(Bank | "Petty Cash")) else if ("Payment Type" = const("Petty Cash")) "Bank Account" where(Type = filter("Petty Cash")) else if ("Payment Type" = const("Bank Transfer")) "Bank Account" where(Type = filter(Bank | "Petty Cash")) else if ("Payment Type" = const("Standing Imprest")) "Bank Account" where(Type = filter(Bank | "Petty Cash")) else if ("Payment Type" = filter("Warrant Voucher")) "Bank Account" where(Type = const(Bank)) else if ("Payment Type" = const("Standing Imprest Surrender")) "Bank Account" else if ("Payment Type" = const("Staff Claim")) "Bank Account" where(Type = filter(Bank | "Petty Cash"));

            trigger OnValidate()
            begin
                IF Bank.GET("Paying Bank Account") THEN
                  "Bank Name":=Bank.Name;
            end;
        }
        field(19; Status; Option)
        {
            OptionCaption = 'Open,Pending Approval,Pending Prepayment,Released,Rejected,,Closed';
            OptionMembers = Open,"Pending Approval","Pending Prepayment",Released,Rejected," ",Closed;
            Editable = true;

            trigger OnValidate()
            begin
                IF Status=Status::Released THEN BEGIN
                IF ("Document Type"="Document Type"::Imprest) OR ("Document Type"="Document Type"::"Staff Claims") OR ("Document Type"="Document Type"::"Payment Voucher") THEN BEGIN
                    Commitment.ImprestCommittment(Rec);
                END;
                END;
            end;
        }
        field(20; "Payment Type"; Option)
        {
            OptionCaption = 'Payment Voucher,Imprest,Staff Claim,Imprest Surrender,Petty Cash,Bank Transfer,Petty Cash Surrender,Surrender,Standing Imprest,Warrant Voucher,Standing Imprest Surrender';
            OptionMembers = "Payment Voucher",Imprest,"Staff Claim","Imprest Surrender","Petty Cash","Bank Transfer","Petty Cash Surrender",Surrender,"Standing Imprest","Warrant Voucher","Standing Imprest Surrender";
        }
        field(21; "Currency Code"; Code[20])
        {
            TableRelation = Currency.Code;

            trigger OnValidate()
            begin
                IF NOT (CurrFieldNo IN [0,FIELDNO("Posting Date")]) OR ("Currency Code" <> xRec."Currency Code") THEN
                  TestStatusOpen;
                IF (CurrFieldNo <> FIELDNO("Currency Code")) AND ("Currency Code" = xRec."Currency Code") THEN
                  UpdateCurrencyFactor
                ELSE
                  IF "Currency Code" <> xRec."Currency Code" THEN
                    UpdateCurrencyFactor
                  ELSE
                    IF "Currency Code" <> '' THEN BEGIN
                      UpdateCurrencyFactor;
                      IF "Currency Factor" <> xRec."Currency Factor" THEN
                        ConfirmUpdateCurrencyFactor;
                    END;
            end;
        }
        field(22; "No. Series"; Code[20])
        {
        }
        field(23; "Account Type"; Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Employee';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Employee;
            Editable = true;
        }
        field(24; "Account No."; Code[50])
        {
            TableRelation = if ("Account Type" = const("G/L Account")) "G/L Account" else if ("Account Type" = const("Fixed Asset")) "Fixed Asset" else if ("Account Type" = const(Customer)) Customer."No." where("Customer Type" = filter(" "), Blocked = filter(" ")) else if ("Account Type" = const("Bank Account")) "Bank Account Ledger Entry" else if ("Account Type" = const(Vendor)) Vendor else if ("Account Type" = const(Employee)) Employee where(Status = const(Active));

            trigger OnValidate()
            begin

                CASE "Account Type" OF
                 "Account Type"::Customer:
                   BEGIN
                    IF Customer.GET("Account No.") THEN
                      BEGIN
                       "Account Name":=Customer.Name;
                        Payee:=Customer.Name;
                        END;
                   END;
                  "Account Type"::Vendor:
                   BEGIN
                    IF Vendor.GET("Account No.") THEN
                      BEGIN
                       "Account Name":=Vendor.Name;
                        Payee:=Vendor.Name;
                        END;
                   END;

                   "Account Type"::Employee:
                   BEGIN
                    IF Emp.GET("Account No.") THEN
                      BEGIN
                       "Account Name":=Emp."First Name"+' '+Emp."Middle Name"+' '+Emp."Last Name";
                        Payee:=Emp."First Name"+' '+Emp."Middle Name"+' '+Emp."Last Name";
                        "Directorate Code":=Emp."Directorate Code";
                        "Department Code":=Emp."Department Code";
                         Division:=Emp.Division;
                        "Shortcut Dimension 1 Code":=Emp."Global Dimension 1 Code";
                        VALIDATE("Shortcut Dimension 1 Code");
                        "Shortcut Dimension 2 Code":=Emp."Global Dimension 2 Code";
                        VALIDATE("Shortcut Dimension 2 Code");
                        END;
                   END;

                END;
            end;
        }
        field(25; "Account Name"; Text[70])
        {
        }
        field(26; "Imprest Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Imprest Lines".Amount where(No = field("No.")));
            Editable = false;
        }
        field(27; Surrendered; Boolean)
        {
        }
        field(28; "Applies- To Doc No."; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("PV Lines"."Applies to Doc. No" where(No = field("No.")));

            trigger OnLookup()
            begin

                "Applies- To Doc No." :='';
                  Amnt:=0;
                 // VATAmount:=0;
                 //"W/TAmount":=0;

                CASE "Account Type" OF
                "Account Type"::Customer:
                BEGIN
                 CustLedger.RESET;
                 CustLedger.SETCURRENTKEY(CustLedger."Customer No.",Open,"Document No.");
                 CustLedger.SETRANGE(CustLedger."Customer No.","Account No.");
                 CustLedger.SETRANGE(Open,TRUE);
                 CustLedger.CALCFIELDS(CustLedger.Amount);
                IF PAGE.RUNMODAL(25,CustLedger) = ACTION::LookupOK THEN BEGIN

                IF CustLedger."Applies-to ID"<>'' THEN BEGIN
                 CustLedger1.RESET;
                 CustLedger1.SETCURRENTKEY(CustLedger1."Customer No.",Open,"Applies-to ID");
                 CustLedger1.SETRANGE(CustLedger1."Customer No.","Account No.");
                 CustLedger1.SETRANGE(Open,TRUE);
                 CustLedger1.SETRANGE("Applies-to ID",CustLedger."Applies-to ID");
                 IF CustLedger1.FIND('-') THEN BEGIN
                   REPEAT
                     CustLedger1.CALCFIELDS(CustLedger1.Amount);
                     Amnt:=Amnt+ABS(CustLedger1.Amount);
                   UNTIL CustLedger1.NEXT=0;
                  END;

                IF Amnt<>Amnt THEN
                 //ERROR('Amount is not equal to the amount applied on the application PAGE');
                 IF "Total Amount" =0 THEN
                 "Total Amount":=Amnt;
                 VALIDATE("Total Amount");
                 "Applies- To Doc No.":=CustLedger."Document No.";
                 //Insert VAT where applicable
                //VATEntry.RESET;
                //VATEntry.SETRANGE("Transaction No.",VendLedger."Transaction No.");
                 //IF VATEntry.FIND('-') THEN
                   //"VAT Code":=VATEntry."VAT Prod. Posting Group";
                //

                END ELSE BEGIN
                IF "Total Amount"<>ABS(CustLedger.Amount) THEN
                CustLedger.CALCFIELDS(CustLedger."Remaining Amount");
                 IF "Total Amount"=0 THEN
                "Total Amount":=ABS(CustLedger."Remaining Amount");
                VALIDATE("Total Amount");
                "Applies- To Doc No.":=CustLedger."Document No.";
                //"External Document No.":=CustLedger."External Document No.";
                 //Insert VAT where applicable
                /*
                VATEntry.RESET;
                VATEntry.SETRANGE("Transaction No.",VendLedger."Transaction No.");
                 IF VATEntry.FIND('-') THEN
                   "VAT Code":=VATEntry."VAT Prod. Posting Group";
                */

                END;
                END;
                VALIDATE("Total Amount");
                END;

                "Account Type"::Vendor:
                BEGIN
                 VendLedger.RESET;
                 VendLedger.SETCURRENTKEY(VendLedger."Vendor No.",Open,"Document No.");
                 VendLedger.SETRANGE(VendLedger."Vendor No.","Account No.");
                 VendLedger.SETRANGE(Open,TRUE);
                 VendLedger.CALCFIELDS("Remaining Amount");
                 VendLedger.CALCFIELDS("Remaining Amt. (LCY)");
                IF PAGE.RUNMODAL(29,VendLedger) = ACTION::LookupOK THEN BEGIN

                IF VendLedger."Applies-to ID"<>'' THEN BEGIN
                 VendLedger1.RESET;
                 VendLedger1.SETCURRENTKEY(VendLedger1."Vendor No.",Open,"Applies-to ID");
                 VendLedger1.SETRANGE(VendLedger1."Vendor No.","Account No.");
                 VendLedger1.SETRANGE(Open,TRUE);
                 VendLedger1.SETRANGE(VendLedger1."Applies-to ID",VendLedger."Applies-to ID");
                 IF VendLedger1.FIND('-') THEN BEGIN
                   REPEAT
                     VendLedger1.CALCFIELDS(VendLedger1."Remaining Amount");
                     VendLedger1.CALCFIELDS("Remaining Amt. (LCY)");
                     //NetAmount:=NetAmount+ABS(VendLedger1."Remaining Amount");

                   UNTIL VendLedger1.NEXT=0;
                  END;

                IF "Total Amount"<>"Total Amount" THEN
                 //ERROR('Amount is not equal to the amount applied on the application form');
                  IF "Total Amount"=0 THEN
                 "Total Amount":="Total Amount";

                 VALIDATE("Total Amount");
                "Applies- To Doc No.":=VendLedger."Document No.";
                 //"External Document No.":=VendLedger."External Document No.";

                 //Insert VAT where applicable
                 /*
                VATEntry.RESET;
                VATEntry.SETRANGE("Transaction No.",VendLedger."Transaction No.");
                 IF VATEntry.FIND('-') THEN
                   "VAT Code":=VATEntry."VAT Prod. Posting Group";
                //
                */
                END ELSE BEGIN
                IF "Total Amount"<>ABS(VendLedger."Remaining Amount") THEN
                VendLedger.CALCFIELDS(VendLedger."Remaining Amount");
                VendLedger.CALCFIELDS(VendLedger."Remaining Amt. (LCY)");
                 IF "Total Amount"=0 THEN
                 BEGIN
                   IF "Currency Code" = '' THEN
                   BEGIN
                    "Total Amount":=ABS(VendLedger."Remaining Amt. (LCY)");
                   END ELSE
                   BEGIN
                    "Total Amount":=ABS(VendLedger."Remaining Amount");
                   END;
                  END;

                VALIDATE("Total Amount");
                "Applies- To Doc No.":=VendLedger."Document No.";
                 //"External Document No.":=VendLedger."External Document No.";
                 "Dimension Set ID" := VendLedger."Dimension Set ID";//added 13/02/2017
                 VALIDATE("Dimension Set ID");
                 //MESSAGE('%1',"Dimension Set ID");

                 //Insert VAT where applicable
                 /*
                VATEntry.RESET;
                VATEntry.SETRANGE("Transaction No.",VendLedger."Transaction No.");
                 IF VATEntry.FIND('-') THEN
                   "VAT Code":=VATEntry."VAT Prod. Posting Group";
                //
                */
                END;
                END;
                //"Total Amount":=ABS(VendLedger."Remaining Amount");
                IF "Currency Code" = '' THEN
                BEGIN
                "Total Amount":=ABS(VendLedger."Remaining Amt. (LCY)");
                END ELSE
                BEGIN
                "Total Amount":=ABS(VendLedger."Remaining Amount");
                END;
                 //Insert VAT where applicable
                 /*
                VATEntry.RESET;
                VATEntry.SETRANGE("Transaction No.",VendLedger."Transaction No.");
                 IF VATEntry.FIND('-') THEN
                   "VAT Code":=VATEntry."VAT Prod. Posting Group";
                //
                */
                VALIDATE("Total Amount");
                END;
                END;
            end;
        }
        field(29; "Petty Cash Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Petty Cash Lines".Amount where(No = field("No.")));
            Editable = false;
        }
        field(30; "Original Document"; Option)
        {
            OptionCaption = ',Imprest,Staff Claim';
            OptionMembers = " ",Imprest,"Staff Claim";
        }
        field(31; "PV Creation DateTime"; DateTime)
        {
        }
        field(32; "PV Creator ID"; Code[50])
        {
        }
        field(33; "Remaining Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Imprest Lines"."Remaining Amount" where(No = field("No.")));
            Editable = false;
        }
        field(34; "Receipt Created"; Boolean)
        {
        }
        field(35; "Imprest Deadline"; Date)
        {
            Editable = false;
        }
        field(36; "Surrender Date"; Date)
        {
            Editable = true;
        }
        field(37; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
            Caption = 'Date Filter';
        }
        field(38; "Imprest Type"; Option)
        {
            OptionCaption = 'Normal,Project Imprest';
            OptionMembers = Normal,"Project Imprest";
        }
        field(39; Project; Code[20])
        {
            TableRelation = Job where(Status = filter(<> Completed));

            trigger OnValidate()
            begin
                /*"Shortcut Dimension 2 Code":=Project;
                VALIDATE("Shortcut Dimension 2 Code");
                IF JobRec.GET(Project) THEN BEGIN
                 JobRec.CALCFIELDS("Project Budget","Actual Project Costs",
                 "PO Commitments","PRN Commitments","Store Requisition Commitments","Imprest Application Commitment");
                 "Project Description":=JobRec.Description;
                 "Project Budget":=JobRec."Project Budget";
                 "Actual Project Costs":=JobRec."Actual Project Costs";
                 "PO Commitments":=JobRec."PO Commitments";
                 "PRN Commitments":=JobRec."PRN Commitments";
                 "Store Requisition Commitments":=JobRec."Store Requisition Commitments";
                 "Imprest Application Commitment":=JobRec."Imprest Application Commitment";
                  "Total Budget Commitments":="PO Commitments"+"PRN Commitments"+"Store Requisition Commitments"+"Imprest Application Commitment";
                 "Available Funds":="Project Budget"-"Actual Project Costs"-"Total Budget Commitments";

                END;*/
            end;
        }
        field(40; "Project Description"; Text[250])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Job.Description where("No." = field(Project)));
            Editable = false;
        }
        field(41; "Travel Date"; Date)
        {

            trigger OnValidate()
            begin
                CASE "Payment Type" OF
                "Payment Type"::Imprest:
                  BEGIN
                  //Get the Imprest Deadline Date
                  IF NOT CashMgt.GET THEN
                    ERROR(Text000);
                    CashMgt.TESTFIELD("Imprest Due Date");
                    IF "Travel Date" <> 0D THEN
                      "Imprest Deadline":=CALCDATE(CashMgt."Imprest Due Date","Travel Date");
                  END;
                END;
            end;
        }
        field(42; Cashier; Text[50])
        {
        }
        field(57; "Function Name"; Text[100])
        {
            Description = 'Stores the name of the function in the database';
        }
        field(58; "Budget Center Name"; Text[100])
        {
            Description = 'Stores the name of the budget center in the database';
        }
        field(68; "Payment Release Date"; Date)
        {
        }
        field(69; "No. Printed"; Integer)
        {
        }
        field(80; "Document Type"; Option)
        {
            OptionCaption = 'Payment Voucher,Petty Cash,Imprest,Imprest Surrender,Bank Transfer,Surrender,Staff Claims,Warrant Voucher,Standing Imprest Surrender,Standing Imprest';
            OptionMembers = "Payment Voucher","Petty Cash",Imprest,"Imprest Surrender","Bank Transfer",Surrender,"Staff Claims","Warrant Voucher","Standing Imprest Surrender","Standing Imprest";
        }
        field(81; "Surrender Status"; Option)
        {
            OptionMembers = " ",Full,Partial;
        }
        field(82; "Departure Date"; Date)
        {
        }
        field(85; "Responsibility Center"; Code[20])
        {
            TableRelation = "Responsibility Center";
            Caption = 'Responsibility Center';

            trigger OnValidate()
            begin
                /*
                TESTFIELD(Status,Status::Pending);
                IF NOT UserMgt.CheckRespCenter(1,"Shortcut Dimension 3 Code") THEN
                  ERROR(
                    Text001,
                    RespCenter.TABLECAPTION,UserMgt.GetPurchasesFilter);

                */
                 /*
                "Location Code" := UserMgt.GetLocation(1,'',"Responsibility Center");
                IF "Location Code" = '' THEN BEGIN
                  IF InvtSetup.GET THEN
                    "Inbound Whse. Handling Time" := InvtSetup."Inbound Whse. Handling Time";
                END ELSE BEGIN
                  IF Location.GET("Location Code") THEN;
                  "Inbound Whse. Handling Time" := Location."Inbound Whse. Handling Time";
                END;

                UpdateShipToAddress;
                   */
                   /*
                CreateDim(
                  DATABASE::"Responsibility Center","Responsibility Center",
                  DATABASE::Vendor,"Pay-to Vendor No.",
                  DATABASE::"Salesperson/Purchaser","Purchaser Code",
                  DATABASE::Campaign,"Campaign No.");

                IF xRec."Responsibility Center" <> "Responsibility Center" THEN BEGIN
                  RecreatePurchLines(FIELDCAPTION("Responsibility Center"));
                  "Assigned User ID" := '';
                END;
                  */
            end;
        }
        field(86; "Cheque Type"; Option)
        {
            OptionMembers = " ","Computer Check","Manual Check";
        }
        field(88; "Payment Narration"; Text[250])
        {
        }
        field(89; "Total VAT Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("PV Lines"."VAT Amount" where(No = field("No.")));
            Editable = false;
        }
        field(90; "Total Witholding Tax Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("PV Lines"."W/Tax Amount" where(No = field("No.")));
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(91; "Total Net Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("PV Lines"."Net Amount" where(No = field("No.")));
            DecimalPlaces = 5 : 5;
            Editable = false;

            trigger OnValidate()
            begin
                //"Total Net Pay":="Total Net Amount"-"Advance Recovery";
            end;
        }
        field(92; "Total Payment Amount LCY"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("PV Lines"."NetAmount LCY" where(No = field("No.")));
            Editable = false;
        }
        field(93; "Total Retention Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("PV Lines"."Retention  Amount" where(No = field("No.")));
            Editable = false;
        }
        field(94; "Shortcut Dimension 3 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
            CaptionClass = '1,2,3';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(3,"Shortcut Dimension 3 Code");
            end;
        }
        field(95; "Posting Date"; Date)
        {
        }
        field(96; "Job Task No."; Code[20])
        {
            TableRelation = "Job Task"."Job Task No." where("Job No." = field(Job), "Global Dimension 1 Code" = field("Shortcut Dimension 1 Code"));
            Caption = 'Job Task No.';

            trigger OnValidate()
            begin
                /*
                TESTFIELD("Receipt No.",'');

                IF "Job Task No." <> xRec."Job Task No." THEN BEGIN
                  VALIDATE("Job Planning Line No.",0);
                  IF "Document Type" = "Document Type"::Order THEN
                    TESTFIELD("Quantity Received",0);
                END;

                IF "Job Task No." = '' THEN BEGIN
                  CLEAR(JobJnlLine);
                  "Job Line Type" := "Job Line Type"::" ";
                  UpdateJobPrices;
                  EXIT;
                END;

                JobSetCurrencyFactor;
                IF JobTaskIsSet THEN BEGIN
                  CreateTempJobJnlLine(TRUE);
                  UpdateJobPrices;
                END;
                UpdateDimensionsFromJobTask;

                */
            end;
        }
        field(97; "Job Task Name"; Text[200])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Job Task".Description where("Job No." = field(Job), "Job Task No." = field("Job Task No")));
            Editable = false;
        }
        field(98; "Actual Amount Spent"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Imprest Lines"."Actual Spent" where(No = field("No.")));
        }
        field(99; "Cash Receipt Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Imprest Lines"."Cash Receipt Amount" where(No = field("No.")));
        }
        field(100; "Shortcut Dimension 4 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4));
            CaptionClass = '1,2,4';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(4,"Shortcut Dimension 4 Code");
            end;
        }
        field(103; "Phone Number"; Code[15])
        {
        }
        field(104; "Date of Reporting"; Date)
        {
        }
        field(105; "Imprest Issue Date"; Date)
        {
        }
        field(106; "Imprest Issue Doc. No"; Code[20])
        {
            FieldClass = Normal;
            TableRelation = Payments."No." where("Payment Type" = const(Imprest), Posted = const(true), Surrendered = const(false), "Account No." = field("Account No."));

            trigger OnValidate()
            begin
                ImpSurrLines.RESET;
                ImpSurrLines.SETRANGE(No,"No.");
                ImpSurrLines.DELETEALL;

                ImpHeader.RESET;
                ImpHeader.SETRANGE(ImpHeader."No.","Imprest Issue Doc. No");
                IF ImpHeader.FINDFIRST THEN
                IF ImpHeader."Payment Type"=ImpHeader."Payment Type"::"Imprest Surrender" THEN
                ERROR('Imprest has already been Surrendered');


                IF ImpHeader.GET("Imprest Issue Doc. No") THEN BEGIN
                "Account Type":=ImpHeader."Account Type";
                "Account No.":=ImpHeader."Account No.";
                VALIDATE("Account No.");
                "Pay Mode":="Pay Mode";
                "Paying Bank Account":=ImpHeader."Paying Bank Account";
                VALIDATE("Paying Bank Account");
                Project:=ImpHeader.Project;
                "Reference No.":=ImpHeader."Reference No.";
                VALIDATE(Project);
                Job:=ImpHeader.Job;
                  VALIDATE(Job);
                "Job Task No.":=ImpHeader."Job Task No.";
                VALIDATE("Job Task No.");
                "Shortcut Dimension 1 Code":=ImpHeader."Shortcut Dimension 1 Code";
                VALIDATE("Shortcut Dimension 1 Code");
                "Shortcut Dimension 2 Code":=ImpHeader."Shortcut Dimension 2 Code";
                VALIDATE("Shortcut Dimension 2 Code");
                "Shortcut Dimension 3 Code":=ImpHeader."Shortcut Dimension 3 Code";
                VALIDATE("Shortcut Dimension 3 Code");
                "Shortcut Dimension 4 Code":=ImpHeader."Shortcut Dimension 4 Code";
                VALIDATE("Shortcut Dimension 4 Code");
                "Shortcut Dimension 5 Code":=ImpHeader."Shortcut Dimension 5 Code";
                VALIDATE("Shortcut Dimension 4 Code");

                "Dimension Set ID":=ImpHeader."Dimension Set ID";

                ImpLines.RESET;
                ImpLines.SETRANGE(ImpLines.No,ImpHeader."No.");
                IF ImpLines.FINDFIRST THEN BEGIN
                //ImpSurrLines.COPY(ImpLines);

                REPEAT
                  ImpSurrLines.INIT;
                  ImpSurrLines.No:="No.";
                  ImpSurrLines."Line No":=ImpLines."Line No";
                  ImpSurrLines."Account Type":=ImpLines."Account Type";
                  ImpSurrLines."Account No.":=ImpLines."Account No.";
                  ImpSurrLines."Account Name":=ImpLines."Account Name";
                  ImpSurrLines.Purpose:=ImpLines.Purpose;
                  ImpSurrLines.Amount:=ImpLines.Amount;
                  IF NOT ImpSurrLines.GET(ImpSurrLines.No,ImpSurrLines."Line No") THEN
                    ImpSurrLines.INSERT;

                  UNTIL ImpLines.NEXT=0;
                END;
                END;

                //Get The Vote Item
                ProjectMembers.RESET;
                ProjectMembers.SETRANGE(ProjectMembers."Imprest Memo No.","Imprest Issue Doc. No");
                IF ProjectMembers.FINDSET THEN
                  REPEAT
                    ImprestVoucherLines.RESET;
                    ImprestVoucherLines.SETRANGE(ImprestVoucherLines.No,"No.");
                    IF ImprestVoucherLines.FINDSET THEN
                      BEGIN
                        REPEAT
                        ProjectMembers.CALCFIELDS("G/L Account");
                        ImprestVoucherLines."Vote Item":=ProjectMembers."G/L Account";
                        ImprestVoucherLines.VALIDATE("Vote Item");
                        ImprestVoucherLines.MODIFY(TRUE);
                        UNTIL ImprestVoucherLines.NEXT=0;
                      END;
                    UNTIL ProjectMembers.NEXT=0;

                OtherCosts.RESET;
                OtherCosts.SETRANGE(OtherCosts."Imprest Memo No.","Imprest Issue Doc. No");
                IF OtherCosts.FINDSET THEN
                  REPEAT
                    ImprestVoucherLines.RESET;
                    ImprestVoucherLines.SETRANGE(ImprestVoucherLines.No,"No.");
                    IF ImprestVoucherLines.FINDSET THEN
                      BEGIN
                        REPEAT
                        OtherCosts.CALCFIELDS("No.");
                        ImprestVoucherLines."Vote Item":=OtherCosts."No.";
                        ImprestVoucherLines.VALIDATE("Vote Item");
                        ImprestVoucherLines.MODIFY(TRUE);
                        UNTIL ImprestVoucherLines.NEXT=0;
                      END;
                    UNTIL OtherCosts.NEXT=0;
            end;
        }
        field(107; "Date Surrendered"; Date)
        {
        }
        field(108; "Surrendered By"; Code[50])
        {
            TableRelation = "User Setup";
        }
        field(109; "Actual Petty Cash Amount Spent"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Petty Cash Lines"."Actual Spent" where(No = field("No.")));
            Editable = false;
        }
        field(110; "Shortcut Dimension 5 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(5,"Shortcut Dimension 5 Code");
            end;
        }
        field(111; "Remaining Petty Cash Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Petty Cash Lines"."Remaining Amount");
        }
        field(112; "Receipted Petty Cash Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Petty Cash Lines"."Cash Receipt Amount");
        }
        field(113; "Imprest Memo Surrender No"; Code[20])
        {
            TableRelation = "Imprest Memo" where(Status = filter(Released), Posted = filter(true), Surrendered = const(true));

            trigger OnValidate()
            begin
                //Ushindi...Insert default Imprest Memo details
                ImpMemo.RESET;
                ImpMemo.SETRANGE(ImpMemo."No.","Imprest Memo Surrender No");
                IF ImpMemo.FIND('-') THEN BEGIN
                Project:=ImpMemo.Project;
                VALIDATE(Project);
                "Project Description":=ImpMemo."Project Description";
                "Shortcut Dimension 1 Code":=ImpMemo."Global Dimension 1 Code";
                VALIDATE("Shortcut Dimension 1 Code");
                "Shortcut Dimension 2 Code":=ImpMemo."Global Dimension 2 Code";
                VALIDATE("Shortcut Dimension 2 Code");
                "Shortcut Dimension 3 Code":=ImpMemo."Shortcut Dimension 3 Code";
                VALIDATE("Shortcut Dimension 3 Code");
                "Shortcut Dimension 4 Code":=ImpMemo."Shortcut Dimension 4 Code";
                VALIDATE("Shortcut Dimension 4 Code");
                "Shortcut Dimension 5 Code":=ImpMemo."Shortcut Dimension 5 Code";
                VALIDATE("Shortcut Dimension 5 Code");

                END;
                //End...Ushindi
            end;
        }
        field(480; "Dimension Set ID"; Integer)
        {
            TableRelation = "Dimension Set Entry";
            Caption = 'Dimension Set ID';
            Editable = false;

            trigger OnValidate()
            begin
                DimMgt.UpdateGlobalDimFromDimSetID("Dimension Set ID","Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");
            end;

            trigger OnLookup()
            begin
                ShowDocDim;
            end;
        }
        field(50000; "VAT Wthheld six %"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("PV Lines"."VAT Withheld Amount" where(No = field("No.")));
            Editable = false;
        }
        field(50001; "Bank Name"; Text[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Bank Account".Name where("No." = field("Paying Bank Account")));
            Caption = 'Bank Name';
            Editable = false;
        }
        field(50002; "Project Budget"; Decimal)
        {
            Caption = 'Total Project Budget';
            Editable = false;
        }
        field(50003; "Actual Project Costs"; Decimal)
        {
            Editable = false;
        }
        field(50004; "PO Commitments"; Decimal)
        {
            Caption = 'Purchase Order Commitments';
            Editable = false;
        }
        field(50005; "PRN Commitments"; Decimal)
        {
            Caption = 'Purchase Requisition(PRN) Commitments';
            Editable = false;
        }
        field(50006; "Store Requisition Commitments"; Decimal)
        {
            Caption = 'Store Requisition(S11) Commitments';
            Editable = false;
        }
        field(50007; "Imprest Application Commitment"; Decimal)
        {
            Caption = 'Imprest Applications Commitments';
            Editable = false;
        }
        field(50008; "Total Budget Commitments"; Decimal)
        {
        }
        field(50009; "Available Funds"; Decimal)
        {
        }
        field(50014; "Department Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Shortcut Dimension 1 Code")));
            Editable = false;
        }
        field(50015; "Project Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Shortcut Dimension 2 Code")));
            Editable = false;
        }
        field(50016; "Unit  Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Shortcut Dimension 3 Code")));
            Editable = false;
        }
        field(50017; "Division Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Shortcut Dimension 4 Code")));
            Editable = false;
        }
        field(50018; "Notification Sent"; Boolean)
        {
        }
        field(50019; "DateTime Sent"; DateTime)
        {
        }
        field(50020; "Destination Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Shortcut Dimension 5 Code")));
        }
        field(56002; Reversed; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("G/L Entry".Reversed where("Document No." = field("No.")));
        }
        field(57000; "Imprest Memo No"; Code[20])
        {
            TableRelation = "Imprest Memo" where(Status = filter(Released), "Document Type" = const("Imprest Memo"));

            trigger OnValidate()
            begin
                //Ushindi...Insert default Imprest Memo details
                ImpMemo.RESET;
                ImpMemo.SETRANGE(ImpMemo."No.","Imprest Memo No");
                IF ImpMemo.FIND('-') THEN BEGIN
                Project:=ImpMemo.Project;
                VALIDATE(Project);
                "Project Description":=ImpMemo."Project Description";
                // "Shortcut Dimension 1 Code":=ImpMemo."Global Dimension 1 Code";
                // VALIDATE("Shortcut Dimension 1 Code");
                // "Shortcut Dimension 2 Code":=ImpMemo."Global Dimension 2 Code";
                // VALIDATE("Shortcut Dimension 2 Code");
                // "Shortcut Dimension 3 Code":=ImpMemo."Shortcut Dimension 3 Code";
                // VALIDATE("Shortcut Dimension 3 Code");
                // "Shortcut Dimension 4 Code":=ImpMemo."Shortcut Dimension 4 Code";
                // VALIDATE("Shortcut Dimension 4 Code");
                // "Shortcut Dimension 5 Code":=ImpMemo."Shortcut Dimension 5 Code";
                // VALIDATE("Shortcut Dimension 5 Code");

                END;
                //End...Ushindi

                //Get The Vote Item
                ProjectMembers.RESET;
                ProjectMembers.SETRANGE(ProjectMembers."Imprest Memo No.","Imprest Memo No");
                IF ProjectMembers.FINDSET THEN
                  REPEAT
                    ImprestVoucherLines.RESET;
                    ImprestVoucherLines.SETRANGE(ImprestVoucherLines.No,"No.");
                    IF ImprestVoucherLines.FINDSET THEN
                      BEGIN
                        REPEAT
                        ProjectMembers.CALCFIELDS("G/L Account");
                        ImprestVoucherLines."Vote Item":=ProjectMembers."G/L Account";
                        ImprestVoucherLines.VALIDATE("Vote Item");
                        ImprestVoucherLines.MODIFY(TRUE);
                        UNTIL ImprestVoucherLines.NEXT=0;
                      END;
                    UNTIL ProjectMembers.NEXT=0;

                OtherCosts.RESET;
                OtherCosts.SETRANGE(OtherCosts."Imprest Memo No.","Imprest Memo No");
                IF OtherCosts.FINDSET THEN
                  REPEAT
                    ImprestVoucherLines.RESET;
                    ImprestVoucherLines.SETRANGE(ImprestVoucherLines.No,"No.");
                    IF ImprestVoucherLines.FINDSET THEN
                      BEGIN
                        REPEAT
                        OtherCosts.CALCFIELDS("No.");
                        ImprestVoucherLines."Vote Item":=OtherCosts."No.";
                        ImprestVoucherLines.VALIDATE("Vote Item");
                        ImprestVoucherLines.MODIFY(TRUE);
                        UNTIL ImprestVoucherLines.NEXT=0;
                      END;
                    UNTIL OtherCosts.NEXT=0;
            end;
        }
        field(57009; "Job Group"; Code[20])
        {
        }
        field(69000; "Imprest Bank Account Number"; Code[100])
        {
            Description = '//Ushindi....Pick Imprest Account Bank Details';
            Editable = true;
        }
        field(69001; "Imprest Bank Name"; Text[100])
        {
            Description = '//Ushindi....Pick Imprest Account Bank Details';
            Editable = true;
        }
        field(69002; "Imprest Bank Branch Name"; Text[100])
        {
            Description = '//Ushindi....Pick Imprest Account Bank Details';
            Editable = true;
        }
        field(69004; "Vendor Bank"; Text[30])
        {
        }
        field(69005; "Vendor Bank Branch"; Text[30])
        {
            FieldClass = Normal;
        }
        field(69006; "Vendor Bank Account"; Code[30])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Vendor.Tel where("No." = field("Account No.")));
        }
        field(69007; "Advance Recovery"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("PV Lines"."Advance Recovery" where(No = field("No.")));

            trigger OnValidate()
            begin
                "Total Net Pay":="Total Net Amount"-"Advance Recovery";
            end;
        }
        field(69008; "Total Net Pay"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("PV Lines"."Total Net Pay" where(No = field("No.")));

            trigger OnValidate()
            begin
                "Total Net Pay":="Total Net Amount"-"Advance Recovery";
            end;
        }
        field(69009; Test; Decimal)
        {
        }
        field(69010; "Used Claim"; Boolean)
        {
        }
        field(69011; "Amount Paid"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("PV Lines"."Amount Paid" where(No = field("No.")));
        }
        field(69012; "PV Remaining Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("PV Lines"."Remaining Amount" where(No = field("No.")));
            Editable = false;
        }
        field(69013; "Part Payment"; Boolean)
        {
        }
        field(69014; "User ID Filter"; Code[50])
        {
            FieldClass = FlowFilter;
            Caption = 'User ID Filter';
        }
        field(69015; "Reasons to Reopen"; Text[100])
        {
        }
        field(69016; "Payment processed"; Boolean)
        {
        }
        field(69017; "Imprest Created"; Boolean)
        {
        }
        field(69018; Imprest; Integer)
        {
        }
        field(69019; "Converted By"; Code[100])
        {
        }
        field(69020; "Date converted"; Date)
        {
        }
        field(69021; "Time converted"; Time)
        {
        }
        field(69022; "Vote Item"; Code[20])
        {
            TableRelation = "Budget Commitment";
        }
        field(69023; "Vote Amount"; Decimal)
        {
        }
        field(69024; Commitments; Decimal)
        {
        }
        field(69025; "Actual Amount"; Decimal)
        {
        }
        field(69026; "Available Amount"; Decimal)
        {
        }
        field(69027; "Reference No."; Code[50])
        {
        }
        field(69028; Selected; Boolean)
        {
        }
        field(69029; Job; Code[50])
        {
            TableRelation = Job;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF JobRec.GET(Job) THEN
                  "Job Name":=JobRec.Description;
            end;
        }
        field(69030; "Job Task No"; Code[50])
        {
            TableRelation = "Job Task"."Job Task No." where("Job No." = field(Job), "Global Dimension 1 Code" = field("Shortcut Dimension 1 Code"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                TaskRec.RESET;
                TaskRec.SETRANGE("Job No.",Job);
                TaskRec.SETRANGE("Job Task No.","Job Task No");
                IF TaskRec.FIND('-') THEN BEGIN
                  TaskRec.CALCFIELDS("Schedule (Total Cost)","Remaining (Total Cost)","Usage (Total Cost)",TaskRec.Commitments);
                  "Job Task Name":=TaskRec.Description;
                  "Job Task Budget":=TaskRec."Schedule (Total Cost)";
                  "Job Task Remaining Amount":=TaskRec."Schedule (Total Cost)"-(TaskRec."Usage (Total Cost)");
                END;
            end;
        }
        field(69031; "Job Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(69032; "Send for Posting"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(69033; "Standing Imprest Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Annual Requisition,Reimbursement Requisition,Project Standing Imprest';
            OptionMembers = "Annual Requisition","Reimbursement Requisition","Project Standing Imprest";
        }
        field(69034; "Imprest Voucher Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Imprest Voucher Lines".Amount where(No = field("No.")));
        }
        field(69035; Reverse; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(69036; "Reversed By"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(69037; "Reversal Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70014; "Department Code"; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Department), "Direct Reports To" = field("Directorate Code"));
            DataClassification = ToBeClassified;
        }
        field(70018; "Directorate Code"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Directorate));
            DataClassification = ToBeClassified;
        }
        field(70019; Division; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const("Division/Section"), "Direct Reports To" = field("Department Code"));
            DataClassification = ToBeClassified;
        }
        field(70020; HOD; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70021; Select; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70022; banked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70023; "Commitments."; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Commitment Entries1".Amount where(Job = field(Job), "Job Task No" = field("Job Task No"), Type = const(Committed)));
            Editable = false;
        }
        field(70024; "Job Task Budget"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70025; "Job Task Remaining Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70026; "Reasons for Reversal"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(70027; "Standing Imprest No."; Code[20])
        {
            TableRelation = Payments."No." where(Status = filter(Released), Posted = filter(true), "Payment Type" = const("Standing Imprest"), Surrendered = const(false));
            DataClassification = ToBeClassified;
        }
        field(70028; "Reason for Reversal"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(70029; "Applied to Doc No"; Code[30])
        {
            TableRelation = "Employee Ledger Entry"."Document No." where("Employee No." = field("Account No."), Open = const(true));
            DataClassification = ToBeClassified;
        }
        field(70030; "Currency Factor"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            Editable = false;

            trigger OnValidate()
            begin
                IF "Currency Factor" <> xRec."Currency Factor" THEN
                  UpdatePurchLinesByFieldNo(FIELDNO("Currency Factor"),CurrFieldNo <> 0);
            end;
        }
        field(70031; Amount1; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("PV Lines"."Amount (LCY)" where(No = field("No.")));
        }
        field(70032; "Reopened by"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(70033; "Staff Claim Payment Mode"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Payment Voucher,Petty Cash';
            OptionMembers = " ","Payment Voucher","Petty Cash";
        }
        field(70034; "Archive Document"; Boolean)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF CONFIRM('Are you sure you want to archive this Payment Voucher No. '+"No."+' ?')=TRUE THEN BEGIN
                  Archived:=TRUE;
                  MODIFY(TRUE);
                  END;
                  MESSAGE('Document archived successfully');
            end;
        }
        field(70035; Archived; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70036; "Proc. Levy 0.03%"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("PV Lines"."Proc. Levy 0.03% Amount" where(No = field("No.")));
        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    var
        GLSetup: Record "General Ledger Setup";
        NoSeriesMgt: Codeunit "No. Series";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        Vendor: Record Vendor;
        Bank: Record "Bank Account";
        FixedAsset: Record "Fixed Asset";
        Amt: Integer;
        CustLedger: Record "Cust. Ledger Entry";
        CustLedger1: Record "Cust. Ledger Entry";
        UserSetup: Record "User Setup";
        PV: Record Payments;
        CashMgt: Record "Cash Management Setup";
        Text000: Label 'Cash management setup does''nt exist';
        Text001: Label 'Create an Imprest A/C for Employee No. %1 under the Employee Card \Please contact system Administrator';
        Text002: Label 'Cheque No. already exists';
        Text003: Label 'There''s no open entry for attaching from an imprest memo for Employee %1';
        Text004: Label 'There''s no Approved Imprest Memo under project %1';
        JobRec: Record Job;
        DimMgt: Codeunit DimensionManagement;
        PurchLines: Record "PV Lines";
        PurchLine: Record "PV Lines";
        Text051: Label 'You may have changed a dimension.\\Do you want to update the lines?';
        ImpHeader: Record Payments;
        ImpLines: Record "Imprest Lines";
        ImpSurrLines: Record "Imprest Lines";
        Text005: Label 'Another Project Imprest Requistion No %1 you created is still Open, Please check or reuse it!';
        Text006: Label 'Your Imprest account %1 has an Outstanding Balance of %2, Please check or followup on the related surrender!';
        ImpMemo: Record "Imprest Memo";
        Text007: Label 'There''s no Surrendered Imprest Memo under project %1';
        cshma: Record "Cash Management  Setup";
        Text008: Label 'You cannot delete a record once created. Kindly modify the record and reuse it.';
        Text009: Label 'You can not edit a posted document. This will create conflicting entries.';
        Text010: Label 'You cannot Rename  a document that is pending approval or fully approved.';
        Text011: Label 'You are not allowed to raise an Imprest. Contact accounts and finance team';
        Text0005: Label 'Project Imprest Surrender No. %1 You Created Is still Open. Reuse it to avoid much open documents';
        Text0004: Label 'Payment Voucher No. %1 You Created Is still Open. Reuse it to avoid much open documents';
        Text0003: Label 'Petty Cash  Voucher No. %1 You Created Is still Open. Reuse it to avoid much open documents';
        Amnt: Decimal;
        VATEntry: Record "VAT Entry";
        VendLedger: Record "Vendor Ledger Entry";
        VendLedger1: Record "Vendor Ledger Entry";
        Emp: Record Employee;
        Commitment: Codeunit "Procurement Processing";
        TaskRec: Record "Job Task";
        CurrExchRate: Record "Currency Exchange Rate";
        CurrencyDate: Date;
        StatusCheckSuspended: Boolean;
        MissingExchangeRatesQst: Label 'There are no exchange rates for currency %1 and date %2. Do you want to add them now? Otherwise, the last change you made will be reverted.';
        Confirmed: Boolean;
        Text022: Label 'Do you want to Update the Exchange Rate?';
        HideValidationDialog: Boolean;
        ProjectMembers: Record "Project Members";
        OtherCosts: Record "Other Costs";
        ImprestVoucherLines: Record "Imprest Voucher Lines";

    procedure AttachLines(var CurrRec: Record Payments)
    var
        ImpLines: Record "Imprest Lines";
        ProjectMembers: Record "Project Members";
        LineNo: Integer;
        ProjectMembers2: Record "Project Members";
        Casuals: Record Casuals;
        OtherCosts: Record "Other Costs";
        ImpMemo: Record "Imprest Memo";
    begin

        ImpLines.RESET;
        ImpLines.SETRANGE(No,CurrRec."No.");
         IF ImpLines.FINDLAST THEN
           LineNo:=ImpLines."Line No"+1
         ELSE
           LineNo:=1000;
          //Ushindi
         CurrRec.TESTFIELD("Imprest Memo No");
         //Ushindi
         CurrRec.TESTFIELD(Project);

         ImpMemo.RESET;
         //Ushindi
         ImpMemo.SETRANGE("No.",CurrRec."Imprest Memo No");
         //Ushindi
         ImpMemo.SETRANGE(Project,CurrRec.Project);
         ImpMemo.SETRANGE(Posted,TRUE);
          IF ImpMemo.FIND('-') THEN BEGIN
            REPEAT
         //Fetch Imprest Line based on Employee
         ProjectMembers.RESET;
         ProjectMembers.SETRANGE(ProjectMembers."Imprest Memo No.",CurrRec."Imprest Memo No");
         ProjectMembers.SETRANGE("No.",CurrRec."Account No.");
         ProjectMembers.SETRANGE(Posted,TRUE);
         ProjectMembers.SETRANGE(Linked,FALSE);
          IF ProjectMembers.FIND('-') THEN
            BEGIN
             //Update the header
              CurrRec."Imprest Type":=CurrRec."Imprest Type"::"Project Imprest";
              CurrRec."Project Description":=ImpMemo."Project Description";
              CurrRec.MODIFY;
             //
             REPEAT
               IF NOT ProjectMembers."Project Lead" THEN//Check whether Project lead or not
                 BEGIN
                  LineNo:=LineNo+1000;
                  ImpLines.INIT;
                  ImpLines.No:=CurrRec."No.";
                  ImpLines."Line No":=LineNo;
                  ImpLines."Account Type":=ImpLines."Account Type"::"G/L Account";
                  ImpLines.Description:=ProjectMembers."Tasks to Carry Out";
                  ImpLines.Amount:=ProjectMembers."Entitlement";
                  ImpLines."Work Type":=ProjectMembers."Work Type";
                  ImpLines."Resource No.":=ProjectMembers."No.";
                  //Ushindi...Track Job Task No
                  ImpLines."Task No.":=ProjectMembers."Task No.";
                  ImpLines."Job Task Description":=ProjectMembers."Job Task Description";
                  //Ushindi
                  IF NOT (ImpLines.GET(ImpLines.No,ImpLines."Line No")) AND (NOT ProjectMembers.Linked) THEN
                    ImpLines.INSERT;

                END ELSE
                BEGIN
                LineNo:=LineNo+1000;
                  //Insert Personell Costs
                  ImpLines.INIT;
                  ImpLines.No:=CurrRec."No.";
                  ImpLines."Line No":=LineNo;
                  ImpLines."Account Type":=ImpLines."Account Type"::"G/L Account";
                  ImpLines.Description:=ProjectMembers."Tasks to Carry Out";
                  ImpLines.Amount:=ProjectMembers."Entitlement";
                  ImpLines."Amount LCY":=ProjectMembers."Entitlement";
                  ImpLines."Work Type":=ProjectMembers."Work Type";
                  ImpLines."Resource No.":=ProjectMembers."No.";
                   //Ushindi...Track Job Task No
                  ImpLines."Task No.":=ProjectMembers."Task No.";
                  ImpLines."Job Task Description":=ProjectMembers."Job Task Description";
                  //Ushindi
                  IF NOT (ImpLines.GET(ImpLines.No,ImpLines."Line No")) AND (NOT ProjectMembers.Linked) THEN
                    ImpLines.INSERT;
                  //Insert Machinery Costs
                  ProjectMembers2.RESET;
                  ProjectMembers2.SETRANGE(ProjectMembers2."Imprest Memo No.",CurrRec."Imprest Memo No");
                  ProjectMembers2.SETRANGE(Type,ProjectMembers2.Type::Machine);
                  ProjectMembers2.SETRANGE(Posted,TRUE);
                  ProjectMembers2.SETRANGE(Linked,FALSE);
                   IF ProjectMembers2.FIND('-') THEN
                     REPEAT
                       LineNo:=LineNo+1000;
                       ImpLines.INIT;
                       ImpLines.No:=CurrRec."No.";
                       ImpLines."Line No":=LineNo;
                       ImpLines."Account Type":=ImpLines."Account Type"::"G/L Account";
                       ImpLines.Description:=ProjectMembers2."Tasks to Carry Out";
                       ImpLines.Amount:=ProjectMembers2."Expected Maintenance Cost";
                       ImpLines."Amount LCY":=ProjectMembers2."Expected Maintenance Cost";
                       ImpLines."Work Type":=ProjectMembers2."Work Type";
                       ImpLines."Resource No.":=ProjectMembers2."No.";
                        //Ushindi...Track Job Task No
                  ImpLines."Task No.":=ProjectMembers2."Task No.";
                  ImpLines."Job Task Description":=ProjectMembers2."Job Task Description";
                  //Ushindi
                       IF NOT ImpLines.GET(ImpLines.No,ImpLines."Line No") THEN
                         ImpLines.INSERT;
                       ProjectMembers2.Linked:=TRUE;
                       ProjectMembers2.MODIFY;
                     UNTIL ProjectMembers2.NEXT=0;
                  //Insert Casuals
                  Casuals.RESET;
                  Casuals.SETRANGE("Imprest Memo No.",ProjectMembers."Imprest Memo No.");
                  Casuals.SETRANGE(Posted,TRUE);
                  Casuals.SETRANGE(Linked,FALSE);
                   IF Casuals.FIND('-') THEN
                      REPEAT
                       LineNo:=LineNo+1000;
                       ImpLines.INIT;
                       ImpLines.No:=CurrRec."No.";
                       ImpLines."Line No":=LineNo;
                       ImpLines."Account Type":=ImpLines."Account Type"::"G/L Account";
                       ImpLines.Description:=Casuals.Activity;
                       ImpLines.Amount:=Casuals.Amount;
                       ImpLines."Amount LCY":=Casuals.Amount;
                       ImpLines."Work Type":=Casuals."Work Type";
                       ImpLines."Resource No.":=Casuals."Resource No.";
                        //Ushindi...Track Job Task No
                  ImpLines."Task No.":=Casuals."Task No.";
                  ImpLines."Job Task Description":=Casuals."Job Task Description";
                  //Ushindi
                       IF NOT ImpLines.GET(ImpLines.No,ImpLines."Line No") THEN
                         ImpLines.INSERT;
                       Casuals.Linked:=TRUE;
                       Casuals.MODIFY;
                      UNTIL Casuals.NEXT=0;
                  //
                  //Insert Other Costs
                  OtherCosts.RESET;
                  OtherCosts.SETRANGE("Imprest Memo No.",ProjectMembers."Imprest Memo No.");
                  OtherCosts.SETRANGE(Posted,TRUE);
                  OtherCosts.SETRANGE(Linked,FALSE);
                   IF OtherCosts.FIND('-') THEN
                      REPEAT
                       LineNo:=LineNo+1000;
                       ImpLines.INIT;
                       ImpLines.No:=CurrRec."No.";
                       ImpLines."Line No":=LineNo;
                       ImpLines."Account Type":=ImpLines."Account Type"::"G/L Account";
                       ImpLines."Account No.":=OtherCosts."No.";
                       ImpLines.Description:=OtherCosts.Description;
                       ImpLines.Amount:=OtherCosts."Line Amount";
                       ImpLines."Amount LCY":=OtherCosts."Line Amount";
                       ImpLines."Work Type":=OtherCosts."Work Type";
                        //Ushindi...Track Job Task No
                  ImpLines."Task No.":=OtherCosts."Task No.";
                   ImpLines."Job Task Description":=OtherCosts."Job Task Description";
                  //Ushindi
                       IF NOT ImpLines.GET(ImpLines.No,ImpLines."Line No") THEN
                         ImpLines.INSERT;
                       OtherCosts.Linked:=TRUE;
                       OtherCosts.MODIFY;
                      UNTIL OtherCosts.NEXT=0;
                  //
                END;
                  ProjectMembers.Linked:=TRUE;
                  ProjectMembers.MODIFY;
                UNTIL ProjectMembers.NEXT=0;
            END ELSE
             ERROR(Text003,CurrRec."No.");
        UNTIL ImpMemo.NEXT=0;
        END ELSE
        ERROR(Text004);
    end;

    procedure OpenEntries(CurrRec: Record Payments): Boolean
    var
        ProjectMembers: Record "Project Members";
        OtherCosts: Record "Other Costs";
        Casuals: Record Casuals;
    begin
        ProjectMembers.RESET;
        ProjectMembers.SETRANGE("No.",CurrRec."Account No.");
        //Ushindi
        ProjectMembers.SETRANGE(ProjectMembers."Imprest Memo No.",CurrRec."Imprest Memo No");
        //Ushindi
        ProjectMembers.SETRANGE(Posted,TRUE);
        ProjectMembers.SETRANGE(Linked,FALSE);
         IF ProjectMembers.FIND('-') THEN
           EXIT(TRUE)
         ELSE BEGIN
         ProjectMembers.RESET;
         ProjectMembers.SETRANGE("No.",CurrRec."Account No.");
         //Ushindi
        ProjectMembers.SETRANGE(ProjectMembers."Imprest Memo No.",CurrRec."Imprest Memo No");
        //Ushindi
         ProjectMembers.SETRANGE(Posted,TRUE);
         ProjectMembers.SETRANGE(Linked,TRUE);
         IF ProjectMembers.FIND('-') THEN
           BEGIN
             REPEAT
             Casuals.RESET;
             Casuals.SETRANGE("Imprest Memo No.",ProjectMembers."Imprest Memo No.");
             Casuals.SETRANGE(Posted,TRUE);
             Casuals.SETRANGE(Linked,FALSE);
              IF Casuals.FIND('-') THEN
                EXIT(TRUE);
            //Other Costs
            OtherCosts.RESET;
            OtherCosts.SETRANGE("Imprest Memo No.",ProjectMembers."Imprest Memo No.");
            OtherCosts.SETRANGE(Posted,TRUE);
            OtherCosts.SETRANGE(Linked,FALSE);
             IF OtherCosts.FIND('-') THEN
               EXIT(TRUE);

             UNTIL ProjectMembers.NEXT=0;
           END;

           EXIT(FALSE);
         END;
    end;

    local procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    var
        OldDimSetID: Integer;
    begin
        OldDimSetID := "Dimension Set ID";
        DimMgt.ValidateShortcutDimValues(FieldNumber,ShortcutDimCode,"Dimension Set ID");
        //IF "No." <> '' THEN
        //  MODIFY;

        /*IF OldDimSetID <> "Dimension Set ID" THEN BEGIN
          MODIFY;
          IF PurchLinesExist THEN
            UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;*/
    end;

    procedure ShowDocDim()
    var
        OldDimSetID: Integer;
    begin
        OldDimSetID := "Dimension Set ID";
        "Dimension Set ID" :=
          DimMgt.EditDimensionSet(
            "Dimension Set ID",STRSUBSTNO('%1 %2',"Document Type","No."),
            "Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");
        /*IF OldDimSetID <> "Dimension Set ID" THEN BEGIN
          MODIFY;


          IF PurchLinesExist THEN
            UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;*/
    end;

    local procedure GetCurrency()
    begin
        /*
          CurrencyCode := "Currency Code";

        IF CurrencyCode = '' THEN BEGIN
          CLEAR(Currency);
          Currency.InitRoundingPrecision
        END ELSE
          IF CurrencyCode <> Currency.Code THEN BEGIN
            Currency.GET(CurrencyCode);
            Currency.TESTFIELD("Amount Rounding Precision");
          END;
        */
    end;

    local procedure UpdateAllLineDim(NewParentDimSetID: Integer; OldParentDimSetID: Integer)
    var
        NewDimSetID: Integer;
    begin

        // Update all lines with changed dimensions.

        IF NewParentDimSetID = OldParentDimSetID THEN
          EXIT;
        IF NOT CONFIRM(Text051) THEN
          EXIT;

        PurchLine.RESET;
        //PurchLine.SETRANGE("Document Type","Document Type");
        PurchLine.SETRANGE(PurchLine.No,"No.");
        PurchLine.LOCKTABLE;
        IF PurchLine.FIND('-') THEN
          REPEAT
            NewDimSetID := DimMgt.GetDeltaDimSetID(PurchLine."Dimension Set ID",NewParentDimSetID,OldParentDimSetID);
            IF PurchLine."Dimension Set ID" <> NewDimSetID THEN BEGIN
              PurchLine."Dimension Set ID" := NewDimSetID;
              DimMgt.UpdateGlobalDimFromDimSetID(
                PurchLine."Dimension Set ID",PurchLine."Shortcut Dimension 1 Code",PurchLine."Shortcut Dimension 2 Code");
              PurchLine.MODIFY;
            END;
          UNTIL PurchLine.NEXT = 0;
    end;

    procedure PurchLinesExist(): Boolean
    begin
        PurchLine.RESET;
        //PurchLine.SETRANGE("Document Type","Document Type");
        PurchLine.SETRANGE(PurchLine.No,"No.");
        EXIT(PurchLine.FINDFIRST);
    end;

    procedure AttachSurrLines(var CurrRec: Record Payments)
    var
        ImpLines: Record "Imprest Lines";
        ProjectMembers: Record "Project Members";
        LineNo: Integer;
        ProjectMembers2: Record "Project Members";
        Casuals: Record Casuals;
        OtherCosts: Record "Other Costs";
        ImpMemo: Record "Imprest Memo";
    begin

        ImpLines.RESET;
        ImpLines.SETRANGE(No,CurrRec."No.");
         IF ImpLines.FINDLAST THEN
           LineNo:=ImpLines."Line No"+1
         ELSE
           LineNo:=1000;
          //Ushindi
         CurrRec.TESTFIELD("Imprest Memo Surrender No");
         //Ushindi
         CurrRec.TESTFIELD(Project);

         ImpMemo.RESET;
         //Ushindi
         ImpMemo.SETRANGE("No.",CurrRec."Imprest Memo Surrender No");
         //Ushindi
         ImpMemo.SETRANGE(Project,CurrRec.Project);
         ImpMemo.SETRANGE(Surrendered,TRUE);
         ImpMemo.SETRANGE(Posted,TRUE);
          IF ImpMemo.FIND('-') THEN BEGIN
            REPEAT
         //Fetch Imprest Line based on Employee
         ProjectMembers.RESET;
         ProjectMembers.SETRANGE("Imprest Memo No.",ImpMemo."No.");
         ProjectMembers.SETRANGE("No.",CurrRec."Account No.");
         ProjectMembers.SETRANGE(Posted,TRUE);
          IF ProjectMembers.FIND('-') THEN
            BEGIN
             //Update the header
              CurrRec."Imprest Type":=CurrRec."Imprest Type"::"Project Imprest";
              CurrRec."Project Description":=ImpMemo."Project Description";
              CurrRec.MODIFY;
             //
             REPEAT
               IF NOT ProjectMembers."Project Lead" THEN//Check whether Project lead or not
                 BEGIN
                  LineNo:=LineNo+1000;
                  ImpLines.INIT;
                  ImpLines.No:=CurrRec."No.";
                  ImpLines."Line No":=LineNo;
                  ImpLines."Account Type":=ImpLines."Account Type"::"G/L Account";
                  ImpLines.Description:=ProjectMembers."Tasks to Carry Out";
                  ImpLines.Amount:=ProjectMembers."Entitlement";
                  ImpLines."Actual Spent":=ProjectMembers."Actual Spent";
                  ImpLines.VALIDATE("Actual Spent");
                  ImpLines."Work Type":=ProjectMembers."Work Type";
                  ImpLines."Resource No.":=ProjectMembers."No.";
                  //Ushindi...Track Job Task No
                  ImpLines."Job Task No.":=ProjectMembers."Task No.";
                  ImpLines."Job Task Description":=ProjectMembers."Job Task Description";
                  //Ushindi
                  IF NOT (ImpLines.GET(ImpLines.No,ImpLines."Line No")) AND (NOT ProjectMembers.Surrendered) THEN
                    ImpLines.INSERT;

                END ELSE
                BEGIN
                LineNo:=LineNo+1000;
                  //Insert Personell Costs
                  ImpLines.INIT;
                  ImpLines.No:=CurrRec."No.";
                  ImpLines."Line No":=LineNo;
                  ImpLines."Account Type":=ImpLines."Account Type"::"G/L Account";
                  ImpLines.Description:=ProjectMembers."Tasks to Carry Out";
                  ImpLines.Amount:=ProjectMembers."Entitlement";
                  ImpLines."Actual Spent":=ProjectMembers."Actual Spent";
                  ImpLines.VALIDATE("Actual Spent");
                  ImpLines."Amount LCY":=ProjectMembers."Entitlement";
                  ImpLines."Work Type":=ProjectMembers."Work Type";
                  ImpLines."Resource No.":=ProjectMembers."No.";
                   //Ushindi...Track Job Task No
                  ImpLines."Job Task No.":=ProjectMembers."Task No.";
                  ImpLines."Job Task Description":=ProjectMembers."Job Task Description";
                  //Ushindi
                  IF NOT (ImpLines.GET(ImpLines.No,ImpLines."Line No")) AND (NOT ProjectMembers.Surrendered) THEN
                    ImpLines.INSERT;
                  //Insert Machinery Costs
                  ProjectMembers2.RESET;
                  ProjectMembers2.SETRANGE(Type,ProjectMembers2.Type::Machine);
                  ProjectMembers2.SETRANGE("Imprest Memo No.",ImpMemo."No.");
                  ProjectMembers2.SETRANGE(Posted,TRUE);
                  ProjectMembers2.SETRANGE(Surrendered,FALSE);
                   IF ProjectMembers2.FIND('-') THEN
                     REPEAT
                       LineNo:=LineNo+1000;
                       ImpLines.INIT;
                       ImpLines.No:=CurrRec."No.";
                       ImpLines."Line No":=LineNo;
                       ImpLines."Account Type":=ImpLines."Account Type"::"G/L Account";
                       ImpLines.Description:=ProjectMembers2."Tasks to Carry Out";
                       ImpLines.Amount:=ProjectMembers2."Expected Maintenance Cost";
                       ImpLines."Amount LCY":=ProjectMembers2."Expected Maintenance Cost";
                       ImpLines."Actual Spent":=ProjectMembers2."Actual Maintanance Costs";
                       ImpLines.VALIDATE("Actual Spent");
                       ImpLines."Work Type":=ProjectMembers2."Work Type";
                       ImpLines."Resource No.":=ProjectMembers2."No.";
                        //Ushindi...Track Job Task No
                  ImpLines."Job Task No.":=ProjectMembers2."Task No.";
                  ImpLines."Job Task Description":=ProjectMembers2."Job Task Description";
                  //Ushindi
                       IF NOT ImpLines.GET(ImpLines.No,ImpLines."Line No") THEN
                         ImpLines.INSERT;
                       ProjectMembers2.Surrendered:=TRUE;
                       ProjectMembers2.MODIFY;
                     UNTIL ProjectMembers2.NEXT=0;
                  //Insert Casuals
                  Casuals.RESET;
                  Casuals.SETRANGE("Imprest Memo No.",ImpMemo."No.");
                  Casuals.SETRANGE(Posted,TRUE);
                  Casuals.SETRANGE(Surrendered,FALSE);
                   IF Casuals.FIND('-') THEN
                      REPEAT
                       LineNo:=LineNo+1000;
                       ImpLines.INIT;
                       ImpLines.No:=CurrRec."No.";
                       ImpLines."Line No":=LineNo;
                       ImpLines."Account Type":=ImpLines."Account Type"::"G/L Account";
                       ImpLines.Description:=Casuals.Activity;
                       ImpLines.Amount:=Casuals.Amount;
                       ImpLines."Amount LCY":=Casuals.Amount;
                       ImpLines."Actual Spent":=Casuals."Actual Amount";
                       ImpLines.VALIDATE("Actual Spent");
                       ImpLines."Work Type":=Casuals."Work Type";
                       ImpLines."Resource No.":=Casuals."Resource No.";
                        //Ushindi...Track Job Task No
                  ImpLines."Job Task No.":=Casuals."Task No.";
                  ImpLines."Job Task Description":=Casuals."Job Task Description";
                  //Ushindi
                       IF NOT ImpLines.GET(ImpLines.No,ImpLines."Line No") THEN
                         ImpLines.INSERT;
                       Casuals.Surrendered:=TRUE;
                       Casuals.MODIFY;
                      UNTIL Casuals.NEXT=0;
                  //
                  //Insert Other Costs
                  OtherCosts.RESET;
                  OtherCosts.SETRANGE("Imprest Memo No.",ImpMemo."No.");
                  OtherCosts.SETRANGE(Posted,TRUE);
                  OtherCosts.SETRANGE(Surrendered,FALSE);
                   IF OtherCosts.FIND('-') THEN
                      REPEAT
                       LineNo:=LineNo+1000;
                       ImpLines.INIT;
                       ImpLines.No:=CurrRec."No.";
                       ImpLines."Line No":=LineNo;
                       ImpLines."Account Type":=ImpLines."Account Type"::"G/L Account";
                       ImpLines."Account No.":=OtherCosts."No.";
                       ImpLines.Description:=OtherCosts.Description;
                       ImpLines.Amount:=OtherCosts."Line Amount";
                       ImpLines."Amount LCY":=OtherCosts."Line Amount";
                       ImpLines."Actual Spent":=OtherCosts."Actual Line Amount";
                       ImpLines.VALIDATE("Actual Spent");
                       ImpLines."Work Type":=OtherCosts."Work Type";
                        //Ushindi...Track Job Task No
                  ImpLines."Job Task No.":=OtherCosts."Task No.";
                   ImpLines."Job Task Description":=OtherCosts."Job Task Description";
                  //Ushindi
                       IF NOT ImpLines.GET(ImpLines.No,ImpLines."Line No") THEN
                         ImpLines.INSERT;
                       OtherCosts.Surrendered:=TRUE;
                       OtherCosts.MODIFY;
                      UNTIL OtherCosts.NEXT=0;
                  //
                END;
                  ProjectMembers.Surrendered:=TRUE;
                  ProjectMembers.MODIFY;
                UNTIL ProjectMembers.NEXT=0;
            END ELSE
             ERROR(Text003,CurrRec."No.");
        UNTIL ImpMemo.NEXT=0;
        END ELSE
        ERROR(Text007);
    end;

    procedure OpenSurrEntries(CurrRec: Record Payments): Boolean
    var
        ProjectMembers: Record "Project Members";
        OtherCosts: Record "Other Costs";
        Casuals: Record Casuals;
    begin
        ProjectMembers.RESET;
        ProjectMembers.SETRANGE("No.",CurrRec."Account No.");
        //Ushindi
        ProjectMembers.SETRANGE(ProjectMembers."Imprest Memo No.",CurrRec."Imprest Memo Surrender No");
        //Ushindi
        ProjectMembers.SETRANGE(Posted,TRUE);
        ProjectMembers.SETRANGE(Surrendered,FALSE);
         IF ProjectMembers.FIND('-') THEN
           EXIT(TRUE)
         ELSE BEGIN
         ProjectMembers.RESET;
         ProjectMembers.SETRANGE("No.",CurrRec."Account No.");
         //Ushindi
        ProjectMembers.SETRANGE(ProjectMembers."Imprest Memo No.",CurrRec."Imprest Memo Surrender No");
        //Ushindi
         ProjectMembers.SETRANGE(Posted,TRUE);
         ProjectMembers.SETRANGE(Surrendered,TRUE);
         IF ProjectMembers.FIND('-') THEN
           BEGIN
             REPEAT
             Casuals.RESET;
             Casuals.SETRANGE("Imprest Memo No.",ProjectMembers."Imprest Memo No.");
             Casuals.SETRANGE(Posted,TRUE);
             Casuals.SETRANGE(Surrendered,FALSE);
              IF Casuals.FIND('-') THEN
                EXIT(TRUE);
            //Other Costs
            OtherCosts.RESET;
            OtherCosts.SETRANGE("Imprest Memo No.",ProjectMembers."Imprest Memo No.");
            OtherCosts.SETRANGE(Posted,TRUE);
            OtherCosts.SETRANGE(Surrendered,FALSE);
             IF OtherCosts.FIND('-') THEN
               EXIT(TRUE);

             UNTIL ProjectMembers.NEXT=0;
           END;

           EXIT(FALSE);
         END;
    end;

    local procedure CheckDocumentType()
    begin
    end;

    procedure TestStatusOpen()
    begin

        OnBeforeTestStatusOpen;

        IF StatusCheckSuspended THEN
          EXIT;

        TESTFIELD(Status,Status::Open);

        OnAfterTestStatusOpen;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTestStatusOpen()
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterTestStatusOpen()
    begin
    end;

    procedure SuspendStatusCheck(Suspend: Boolean)
    begin

        StatusCheckSuspended := Suspend;
    end;

    procedure UpdateCurrencyFactor()
    var
        UpdateCurrencyExchangeRates: Codeunit "Update Currency Exchange Rates";
        ConfirmManagement: Codeunit "Confirm Management";
        Updated: Boolean;
    begin

        OnBeforeUpdateCurrencyFactor(Rec,Updated);
        IF Updated THEN
          EXIT;

        IF "Currency Code" <> '' THEN BEGIN
          IF "Posting Date" <> 0D THEN
            CurrencyDate := "Posting Date"
          ELSE
            CurrencyDate := WORKDATE;

          IF UpdateCurrencyExchangeRates.ExchangeRatesForCurrencyExist(CurrencyDate,"Currency Code") THEN BEGIN
            "Currency Factor" := CurrExchRate.ExchangeRate(CurrencyDate,"Currency Code");

          END ELSE BEGIN
            IF ConfirmManagement.GetResponseOrDefault(
                 STRSUBSTNO(MissingExchangeRatesQst,"Currency Code",CurrencyDate),TRUE)
            THEN BEGIN
              UpdateCurrencyExchangeRates.OpenExchangeRatesPage("Currency Code");
              UpdateCurrencyFactor;
            END ELSE
              RevertCurrencyCodeAndPostingDate;
          END;
        END ELSE
          "Currency Factor" := 0;

        OnAfterUpdateCurrencyFactor(Rec,GetHideValidationDialog);
    end;

    local procedure ConfirmUpdateCurrencyFactor(): Boolean
    begin
        IF GetHideValidationDialog OR NOT GUIALLOWED THEN
          Confirmed := TRUE
        ELSE
          Confirmed := CONFIRM(Text022,FALSE);
        IF Confirmed THEN
          VALIDATE("Currency Factor")
        ELSE
          "Currency Factor" := xRec."Currency Factor";
        EXIT(Confirmed);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateCurrencyFactor(var Payments: Record Payments; var Updated: Boolean)
    begin
    end;

    local procedure RevertCurrencyCodeAndPostingDate()
    begin
        "Currency Code" := xRec."Currency Code";
        "Posting Date" := xRec."Posting Date";
        MODIFY;
    end;

    local procedure OnAfterUpdateCurrencyFactor(var Payment: Record Payments; HideValidationDialog: Boolean)
    begin
    end;

    local procedure UpdatePurchLinesByFieldNo(ChangedFieldNo: Integer; AskQuestion: Boolean)
    begin
    end;

    local procedure GetHideValidationDialog(): Boolean
    begin
        EXIT(HideValidationDialog);
    end;

    trigger OnInsert()
    begin

        CashMgt.GET();
        IF "Payment Type"="Payment Type"::"Payment Voucher" THEN BEGIN
          CashMgt.TESTFIELD("PV Nos");
          IF "No."='' THEN
          if "No." = '' then begin
              "No. Series" := CashMgt."PV Nos";
              if NoSeriesMgt.AreRelated(CashMgt."PV Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(CashMgt."PV Nos");
        END;
        IF "Payment Type"="Payment Type"::Imprest THEN BEGIN
           IF (CashMgt."Lock Imprest Application"=TRUE) AND (UserSetup."Accounts User"=FALSE) THEN
             ERROR(Text011);
          CashMgt.TESTFIELD("Imprest Nos");
          IF "No."='' THEN
          if "No." = '' then begin
              "No. Series" := CashMgt."Imprest Nos";
              if NoSeriesMgt.AreRelated(CashMgt."Imprest Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(CashMgt."Imprest Nos");


        END;
        IF "Payment Type"="Payment Type"::"Petty Cash" THEN BEGIN
            CashMgt.TESTFIELD("Petty Cash Nos");
          "Account Type":="Account Type"::Employee;
            IF "No."='' THEN
            if "No." = '' then begin
                "No. Series" := CashMgt."Petty Cash Nos";
                if NoSeriesMgt.AreRelated(CashMgt."Petty Cash Nos", xRec."No. Series") then
                    "No. Series" := xRec."No. Series";
                "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
            end else
                NoSeriesMgt.TestManual(CashMgt."Petty Cash Nos");
        END;

        //pettycash surrender
        IF "Payment Type"="Payment Type"::"Petty Cash Surrender" THEN BEGIN
            CashMgt.TESTFIELD("Petty Cash Surrender Nos");
            IF "No."='' THEN
            if "No." = '' then begin
                "No. Series" := CashMgt."Petty Cash Surrender Nos";
                if NoSeriesMgt.AreRelated(CashMgt."Petty Cash Surrender Nos", xRec."No. Series") then
                    "No. Series" := xRec."No. Series";
                "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
            end else
                NoSeriesMgt.TestManual(CashMgt."Petty Cash Surrender Nos");
        END;

        IF "Payment Type"="Payment Type"::"Staff Claim" THEN BEGIN
            CashMgt.TESTFIELD(CashMgt."Staff Claim Nos.");
            IF "No."='' THEN
            if "No." = '' then begin
                "No. Series" := CashMgt."Staff Claim Nos.";
                if NoSeriesMgt.AreRelated(CashMgt."Staff Claim Nos.", xRec."No. Series") then
                    "No. Series" := xRec."No. Series";
                "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
            end else
                NoSeriesMgt.TestManual(CashMgt."Staff Claim Nos.");
        END;

        IF "Payment Type"="Payment Type"::"Staff Claim" THEN
          "Account Type":="Account Type"::Employee;


        IF "Payment Type"="Payment Type"::Surrender THEN BEGIN
            CashMgt.TESTFIELD(CashMgt."Imprest Surrender Nos");
            IF "No."='' THEN
            if "No." = '' then begin
                "No. Series" := CashMgt."Imprest Surrender Nos";
                if NoSeriesMgt.AreRelated(CashMgt."Imprest Surrender Nos", xRec."No. Series") then
                    "No. Series" := xRec."No. Series";
                "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
            end else
                NoSeriesMgt.TestManual(CashMgt."Imprest Surrender Nos");
        END;

        IF "Payment Type"="Payment Type"::"Bank Transfer" THEN BEGIN
            CashMgt.TESTFIELD(CashMgt."Bank Transfer Nos");
            IF "No."='' THEN
            if "No." = '' then begin
                "No. Series" := CashMgt."Bank Transfer Nos";
                if NoSeriesMgt.AreRelated(CashMgt."Bank Transfer Nos", xRec."No. Series") then
                    "No. Series" := xRec."No. Series";
                "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
            end else
                NoSeriesMgt.TestManual(CashMgt."Bank Transfer Nos");
        END;


        IF "Payment Type"="Payment Type"::"Standing Imprest" THEN BEGIN
            CashMgt.TESTFIELD(CashMgt."Standing Imprest Nos");
            IF "No."='' THEN
            if "No." = '' then begin
                "No. Series" := CashMgt."Standing Imprest Nos";
                if NoSeriesMgt.AreRelated(CashMgt."Standing Imprest Nos", xRec."No. Series") then
                    "No. Series" := xRec."No. Series";
                "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
            end else
                NoSeriesMgt.TestManual(CashMgt."Standing Imprest Nos");
        END;
        //standing imprest surrender
         IF "Payment Type"="Payment Type"::"Standing Imprest Surrender" THEN BEGIN
            CashMgt.TESTFIELD(CashMgt."Standing Imprest Surrender Nos");
            IF "No."='' THEN
            if "No." = '' then begin
                "No. Series" := CashMgt."Standing Imprest Surrender Nos";
                if NoSeriesMgt.AreRelated(CashMgt."Standing Imprest Surrender Nos", xRec."No. Series") then
                    "No. Series" := xRec."No. Series";
                "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
            end else
                NoSeriesMgt.TestManual(CashMgt."Standing Imprest Surrender Nos");
         END;


        //Warrant voucher
        IF "Payment Type"="Payment Type"::"Warrant Voucher" THEN BEGIN
            CashMgt.TESTFIELD(CashMgt."Imprest Voucher Nos");
            IF "No."='' THEN
            if "No." = '' then begin
                "No. Series" := CashMgt."Imprest Voucher Nos";
                if NoSeriesMgt.AreRelated(CashMgt."Imprest Voucher Nos", xRec."No. Series") then
                    "No. Series" := xRec."No. Series";
                "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
            end else
                NoSeriesMgt.TestManual(CashMgt."Imprest Voucher Nos");
        END;


        //Ushindi
        "Created By":=USERID;
        Date:=TODAY;
        //Force Reuse of ANY Open Payment Document of same Doc Type as the one being created
        /*IF NOT ("Created By"='KEMRI\ERPPORTAL') THEN BEGIN
        ImpHeader.RESET;
        ImpHeader.SETRANGE(ImpHeader.Status,ImpHeader.Status::Open);
        ImpHeader.SETRANGE(ImpHeader."Payment Type","Payment Type");
        ImpHeader.SETRANGE(ImpHeader."Created By",USERID);
        ImpHeader.SETFILTER("No.",'<>%1',"No.");
        IF ImpHeader.FIND('-') THEN
                //Additions By David to identify unique document types
                IF "Document Type" = "Document Type"::Imprest THEN
                BEGIN
                ERROR(Text005,ImpHeader."No.");
                END
                ELSE IF "Document Type" = "Document Type"::Surrender THEN
                BEGIN
                ERROR(Text0005,ImpHeader."No.");
                END
                ELSE IF "Document Type" = "Document Type"::"Petty Cash" THEN
                BEGIN
                ERROR(Text0003,ImpHeader."No.");
                END
                ELSE IF "Document Type" = "Document Type"::"Payment Voucher" THEN
                BEGIN
                ERROR(Text0004,ImpHeader."No.");
                END;
                //end of David Add ons.
          END;*/

        IF "Payment Type"="Payment Type"::Imprest THEN BEGIN
          //Insert User ID and Imprest Account No/Mapping
        UserSetup.RESET;
        IF NOT UserSetup.GET(USERID) THEN
        ERROR('%1 is not defined under the User Setup, Please check!',USERID);
        IF UserSetup.GET(USERID)  THEN BEGIN
        UserSetup.TESTFIELD(UserSetup."Resource No");
        UserSetup.TESTFIELD(UserSetup."User Employee No.");
        UserSetup.TESTFIELD(UserSetup."Imprest Account");
        UserSetup.TESTFIELD(UserSetup."Employee Name");
        "Account Type":="Account Type"::Customer;
        "Account No.":=UserSetup."Imprest Account";
        "Account Name":=UserSetup."Employee Name";
        Payee:=UserSetup."Employee Name";
        END;
        END;
        /*
         //Track Customer Imprest Account Bank details and Outstanding Balance
        Customer.RESET;
        Customer.SETRANGE(Customer."No.","Account No.");
        IF Customer.FIND('-') THEN
          BEGIN
            //Track Customer Imprest Bank Details
            Customer.TESTFIELD(Customer."Employee's Bank");
            Customer.TESTFIELD(Customer."Bank Branch");
            Customer.TESTFIELD(Customer."Bank Account Number");
            Customer.CALCFIELDS(Customer."Bank Name");
            Customer.CALCFIELDS(Customer."Bank Branch Name");
            "Imprest Bank Account Number":=Customer."Bank Account Number";
            "Imprest Bank Branch Name":=Customer."Bank Branch Name";
            "Imprest Bank Name":=Customer."Bank Name";
            "Bank Code":=Customer."Employee's Bank";


            //Track Customer Balance
             Customer.CALCFIELDS(Customer."Balance (LCY)");
             IF Customer."Balance (LCY)" >0 THEN ERROR(Text006,"Account No.",Customer."Balance (LCY)");
            // IF Customer."Balance (LCY)"<>0 THEN ERROR(Text006,"Account No.",Customer."Balance (LCY)");
          END;

        END;//End for Payment Type: Imprest Code
        */
        /*
        Vendor.RESET;
        Vendor.SETRANGE(Vendor."No.","Account No.");
        IF Vendor.FIND('-') THEN

            BEGIN

              Vendor.TESTFIELD(Vendor."Vendor's Bank");
              Vendor.TESTFIELD(Vendor."Bank Name");
              Vendor.TESTFIELD(Vendor.Email);
              Vendor.TESTFIELD(Vendor."Bank Branch Name");
              Vendor.TESTFIELD(Vendor.Tel);
              "Vendor Bank":=Vendor."Bank Name";
              "Vendor Bank Account":=Vendor.Tel;
              "Vendor Bank Branch":=Vendor."Bank Branch Name";
              MODIFY;

              END;
        */
    end;

    trigger OnDelete()
    begin
        //ERROR(Text008);
    end;

    trigger OnRename()
    begin
        //IF (Status<>Status::Open) THEN
        //ERROR(Text010);
    end;
}
