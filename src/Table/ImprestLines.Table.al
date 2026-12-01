table 57001 "Imprest Lines"
{
    LookupPageId = "Imprest Lines";
    DrillDownPageId = "Imprest Lines";

    fields
    {
        field(1; No; Code[20])
        {
            TableRelation = Payments;
        }
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(3; "Account Type"; Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Employee';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Employee;
        }
        field(4; "Account No."; Code[20])
        {
            TableRelation = if ("Account Type" = const("G/L Account")) "G/L Account" else if ("Account Type" = const("Fixed Asset")) "Fixed Asset" else if ("Account Type" = const(Customer)) Customer else if ("Account Type" = const("Bank Account")) "Bank Account Ledger Entry" else if ("Account Type" = const(Vendor)) Vendor;

            trigger OnValidate()
            begin
                CASE "Account Type" OF
                 "Account Type"::"G/L Account":
                    BEGIN
                     GLAccount.GET("Account No.");
                     GLAccount.TESTFIELD("Direct Posting",TRUE);
                     "Account Name":=GLAccount.Name;
                    END;
                 "Account Type"::Vendor:
                   BEGIN
                    Vendor.GET("Account No.");
                    "Account Name":=Vendor.Name;
                   END;
                  "Account Type"::Customer:
                    BEGIN
                     Customer.GET("Account No.");
                     "Account Name":=Customer.Name;
                    END;
                  "Account Type"::"Bank Account":
                     BEGIN
                       Bank.GET("Account No.");
                       "Account Name":=Bank.Name;
                     END;
                  "Account Type"::"Fixed Asset":
                    BEGIN
                      FixedAsset.GET("Account No.");
                      "Account Name":=FixedAsset.Description;
                    END;
                END;
                VALIDATE(Amount);
            end;
        }
        field(5; "Account Name"; Text[100])
        {
        }
        field(6; Description; Text[200])
        {
        }
        field(7; Amount; Decimal)
        {

            trigger OnValidate()
            var
                GLAccount: Record "G/L Account";
                GenLedSetup: Record "General Ledger Setup";
                BudgetAmount: Decimal;
                Expenses: Decimal;
                BudgetAvailable: Decimal;
                Committments: Record "Committment Entries";
                CommittedAmount: Decimal;
                CommitmentEntries: Record "Committment Entries";
                ImprestHeader: Record Payments;
                TotalCommittedAmount: Decimal;
            begin
                CashMgt.GET;
                IF CashMgt."Check for Committment" THEN BEGIN
                       //Confirm the Amount to be issued does not exceed the budget and amount Committed
                        //Get Budget for the G/L
                        CashMgt.GET;
                        GLAccount.SETFILTER(GLAccount."Budget Filter",CashMgt."Current Budget");
                        GLAccount.SETRANGE(GLAccount."No.","Account No.");
                       //Get budget amount avaliable
                       GLAccount.SETRANGE(GLAccount."Date Filter",CashMgt."Current Budget Start Date",CashMgt."Current Budget End Date");
                        IF GLAccount.FIND('-') THEN BEGIN
                         GLAccount.CALCFIELDS(GLAccount."Budgeted Amount",GLAccount."Net Change");
                         BudgetAmount:=GLAccount."Budgeted Amount";
                         Expenses:=GLAccount."Net Change";
                         BudgetAvailable:=GLAccount."Budgeted Amount"-GLAccount."Net Change";
                        END;
                     //Get committed Amount
                     CommittedAmount:=0;
                     CommitmentEntries.RESET;
                     CommitmentEntries.SETCURRENTKEY(CommitmentEntries.Account);
                     CommitmentEntries.SETRANGE(CommitmentEntries.Account,"Account No.");

                      ImprestHeader.RESET;
                      ImprestHeader.SETRANGE(ImprestHeader."No.",No);
                      IF ImprestHeader.FIND('-')THEN BEGIN
                       IF ImprestHeader.Date=0D THEN
                        ERROR(Text000);
                        CommitmentEntries.SETRANGE(CommitmentEntries."Commitment Date",CashMgt."Current Budget Start Date",
                                                  ImprestHeader.Date);
                        CommitmentEntries.CALCSUMS(CommitmentEntries."Committed Amount");
                        CommittedAmount:=CommitmentEntries."Committed Amount";

                        /*IF LineBudget(No,"Account No.","Line No")THEN
                           MESSAGE('Line No %1 has been included in the Budget',"Line No")
                        ELSE*/
                        /*
                     IF Rec."Account Type" = "Account Type"::"G/L Account" THEN
                         IF CommittedAmount + Amount>BudgetAvailable THEN
                             ERROR(Text001,"Account No.",ABS(BudgetAvailable - (CommittedAmount+Amount)),BudgetAvailable,CommittedAmount);
                    END;*/
                 END;
                 END;
                 "Remaining Amount":=Amount-"Actual Spent"-"Cash Receipt Amount";
            end;
        }
        field(8; "Applies- to Doc. No."; Code[20])
        {
        }
        field(9; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';
        }
        field(10; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';
        }
        field(11; "Actual Spent"; Decimal)
        {

            trigger OnValidate()
            begin
                 //"Remaining Amount":=Amount-"Actual Spent"-"Cash Receipt Amount";
                //IF "Remaining Amount"<0 THEN
                 // ERROR('Remaining amount must not be less than 0');
                // IF "Remaining Amount"<0 THEN
                //  "Fully Allocated":=TRUE;
                VALIDATE(Amount);
            end;
        }
        field(12; "Remaining Amount"; Decimal)
        {
        }
        field(13; Committed; Boolean)
        {
        }
        field(14; "Advance Type"; Code[20])
        {
            TableRelation = "Receipts and Payment Types1" where("Appear on Imprest?" = filter(true));

            trigger OnValidate()
            begin
                IF TransType.GET("Advance Type") THEN BEGIN
                   "Account Type":=TransType."Account Type";
                   "Account No.":=TransType."G/L Account";
                   VALIDATE("Account No.");
                   Description:=TransType."Transation Remarks";
                   END;
                VALIDATE(Amount);
            end;
        }
        field(15; "Currency Code"; Code[20])
        {
            TableRelation = Currency;
        }
        field(16; "Currency Factor"; Decimal)
        {
        }
        field(17; "Amount LCY"; Decimal)
        {
        }
        field(18; "Expense Type"; Option)
        {
            OptionCaption = 'Accountable Expenses,Non-Accountable Expenses';
            OptionMembers = "Accountable Expenses","Non-Accountable Expenses";
        }
        field(19; "Work Type"; Code[20])
        {
            TableRelation = "Work Type";
        }
        field(20; "Resource No."; Code[20])
        {
            TableRelation = Resource;
        }
        field(21; "Task No."; Code[20])
        {
            TableRelation = "Job Task"."Job Task No." where("Job Task Type" = const(Posting), "Job No." = field(Project));
        }
        field(22; Project; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Payments.Project where("No." = field(No)));
        }
        field(23; "Due Date"; Date)
        {
        }
        field(24; "Imprest Holder"; Code[20])
        {
            TableRelation = Customer."No.";
            Editable = false;

            trigger OnValidate()
            begin
                /*
                ImprestHeader.RESET;
                ImprestHeader.SETRANGE(ImprestHeader."No.",No);
                IF ImprestHeader.FIND('-') THEN
                REPEAT
                "Imprest Holder":=ImprestHeader."Account No.";
                  UNTIL ImprestLines.NEXT=0;
                  */
            end;
        }
        field(42; "Job No."; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Payments.Project where("No." = field(No)));
            TableRelation = Job;
        }
        field(54; Purpose; Text[250])
        {
            NotBlank = true;
        }
        field(79; "Budgetary Control A/C"; Boolean)
        {
        }
        field(88; Destination; Code[20])
        {
            TableRelation = Destinations;

            trigger OnValidate()
            begin
                /*
                IF Master.GET(No) AND Subsistence THEN
                IF Cust.GET(Master."Account No.") THEN
                IF HREmp.GET(Cust."Staff No.") THEN BEGIN
                LocalT.GET(Destination);
                CASE HREmp.Grade OF
                 LocalT.FIELDNAME(LocalT."1"):
                      "Daily Rate":=LocalT."1";
                 LocalT.FIELDNAME(LocalT."2"):
                       "Daily Rate":=LocalT."2";
                 LocalT.FIELDNAME(LocalT."3"):
                       "Daily Rate":=LocalT."3";
                 LocalT.FIELDNAME(LocalT."4"):
                       "Daily Rate":=LocalT."4";
                 LocalT.FIELDNAME(LocalT."5"):
                       "Daily Rate":=LocalT."5";
                 LocalT.FIELDNAME(LocalT."6"):
                       "Daily Rate":=LocalT."6";
                 LocalT.FIELDNAME(LocalT."7"):
                       "Daily Rate":=LocalT."7";
                 LocalT.FIELDNAME(LocalT."8"):
                       "Daily Rate":=LocalT."8";
                 LocalT.FIELDNAME(LocalT."9"):
                       "Daily Rate":=LocalT."9";
                 LocalT.FIELDNAME(LocalT."10"):
                       "Daily Rate":=LocalT."10";
                 LocalT.FIELDNAME(LocalT."11"):
                       "Daily Rate":=LocalT."11";
                 LocalT.FIELDNAME(LocalT."12"):
                       "Daily Rate":=LocalT."12";
                 LocalT.FIELDNAME(LocalT.A):
                       "Daily Rate":=LocalT.A;
                 LocalT.FIELDNAME(LocalT.B):
                       "Daily Rate":=LocalT.B;
                 LocalT.FIELDNAME(LocalT.C):
                       "Daily Rate":=LocalT.C;
                 LocalT.FIELDNAME(LocalT.D):
                       "Daily Rate":=LocalT.D;
                 LocalT.FIELDNAME(LocalT.E):
                       "Daily Rate":=LocalT.E;
                 LocalT.FIELDNAME(LocalT.F):
                       "Daily Rate":=LocalT.F;
                 LocalT.FIELDNAME(LocalT.G):
                       "Daily Rate":=LocalT.G;
                 LocalT.FIELDNAME(LocalT.H):
                       "Daily Rate":=LocalT.H;
                 LocalT.FIELDNAME(LocalT.I):
                       "Daily Rate":=LocalT.I;
                 LocalT.FIELDNAME(LocalT.J):
                       "Daily Rate":=LocalT.J;
                 LocalT.FIELDNAME(LocalT.K):
                      "Daily Rate":=LocalT.K;
                 LocalT.FIELDNAME(LocalT.L):
                       "Daily Rate":=LocalT.L;
                 LocalT.FIELDNAME(LocalT.M):
                       "Daily Rate":=LocalT.M;
                 LocalT.FIELDNAME(LocalT.N):
                       "Daily Rate":=LocalT.N;
                 LocalT.FIELDNAME(LocalT.O):
                       "Daily Rate":=LocalT.O;
                 LocalT.FIELDNAME(LocalT.P):
                       "Daily Rate":=LocalT.P;
                 LocalT.FIELDNAME(LocalT.Q):
                       "Daily Rate":=LocalT.Q;
                 LocalT.FIELDNAME(LocalT.R):
                      "Daily Rate":=LocalT.R;
                 LocalT.FIELDNAME(LocalT.S):
                      "Daily Rate":=LocalT.S;
                 LocalT.FIELDNAME(LocalT.T):
                       "Daily Rate":=LocalT.T;
                END;
                //MODIFY;
                END;
                */
            end;
        }
        field(89; "Daily Rate"; Decimal)
        {
        }
        field(90; "No. of Days"; Integer)
        {

            trigger OnValidate()
            begin
                /*
                Amount:="No. of Days"*"Daily Rate";
                VALIDATE(Amount);
                */
            end;
        }
        field(91; Subsistence; Boolean)
        {
        }
        field(92; "Cash Receipt Amount"; Decimal)
        {

            trigger OnValidate()
            begin
                VALIDATE("Actual Spent");
                "Remaining Amount":=Amount-"Actual Spent"-"Cash Receipt Amount";
                // IF "Remaining Amount"<0 THEN
                //  ReceiptRec."Fully Allocated Imprest":=TRUE;
            end;
        }
        field(93; "Receipt No."; Code[20])
        {
            TableRelation = "Receipts Header1" where("Fully Allocated Imprest" = filter(false | true), Posted = const(true), "Fully Allocated" = const(false));

            trigger OnValidate()
            begin
                ReceiptRec.RESET;
                ReceiptRec.SETRANGE("No.","Receipt No.");
                 IF ReceiptRec.FINDFIRST THEN
                   ReceiptRec.CALCFIELDS(Amount);
                "Cash Receipt Amount":=ReceiptRec.Amount;
                "Fully Allocated":=TRUE;
                VALIDATE("Cash Receipt Amount");
                //"Remaining Amount":=Amount-"Actual Spent"-"Cash Receipt Amount";
            end;
        }
        field(94; "Fully Allocated"; Boolean)
        {
        }
        field(1001; "Job Task No."; Code[20])
        {
            TableRelation = "Job Task"."Job Task No." where("Job No." = field("Job No."));
            Caption = 'Job Task No.';

            trigger OnValidate()
            begin
                /*IF "Job Task No." <> xRec."Job Task No." THEN
                  VALIDATE("Job Planning Line No.",0);
                IF "Job Task No." = '' THEN BEGIN
                  "Job Quantity" := 0;
                  "Job Currency Factor" := 0;
                  "Job Currency Code" := '';
                  "Job Unit Price" := 0;
                  "Job Total Price" := 0;
                  "Job Line Amount" := 0;
                  "Job Line Discount Amount" := 0;
                  "Job Unit Cost" := 0;
                  "Job Total Cost" := 0;
                  "Job Line Discount %" := 0;

                  "Job Unit Price (LCY)" := 0;
                  "Job Total Price (LCY)" := 0;
                  "Job Line Amount (LCY)" := 0;
                  "Job Line Disc. Amount (LCY)" := 0;
                  "Job Unit Cost (LCY)" := 0;
                  "Job Total Cost (LCY)" := 0;
                  EXIT;
                END;

                IF JobTaskIsSet THEN BEGIN
                  CreateTempJobJnlLine;
                  CopyDimensionsFromJobTaskLine;
                  UpdatePricesFromJobJnlLine;
                END;
                */
            end;
        }
        field(1004; "Job Quantity"; Decimal)
        {
            AccessByPermission = tabledata Job = R;
            Caption = 'Job Quantity';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                /*IF JobTaskIsSet THEN BEGIN
                  IF "Job Planning Line No." <> 0 THEN
                    VALIDATE("Job Planning Line No.");
                  CreateTempJobJnlLine;
                  UpdatePricesFromJobJnlLine;
                END;
                */
            end;
        }
        field(50000; Status; Option)
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Payments.Status where("No." = field(No)));
            OptionCaption = 'Open,Pending Approval,Pending Prepayment,Released,Rejected,,Closed';
            OptionMembers = Open,"Pending Approval","Pending Prepayment",Released,Rejected,Closed;
            Editable = true;
        }
        field(50001; "Job Task Description"; Text[250])
        {
            Caption = 'Job Task Description';
            Editable = false;
        }
        field(50002; "Payment Type"; Option)
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Payments."Payment Type" where("No." = field(No)));
            OptionCaption = 'Payment Voucher,Imprest,Staff Claim,Imprest Surrender,Petty Cash,Bank Transfer,Petty Cash Surrender,Surrender,Standing Imprest,Warrant Voucher';
            OptionMembers = "Payment Voucher",Imprest,"Staff Claim","Imprest Surrender","Petty Cash","Bank Transfer","Petty Cash Surrender",Surrender,"Standing Imprest","Warrant Voucher";
        }
        field(50003; "Imprest Subsistence"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Imprest Transport"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Imprest Other Costs"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; No, "Line No")
        {
            Clustered = true;
        }
    }

    var
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        Vendor: Record Vendor;
        Bank: Record "Bank Account";
        FixedAsset: Record "Fixed Asset";
        CustLedger: Record "Cust. Ledger Entry";
        CustLedger1: Record "Cust. Ledger Entry";
        Amt: Decimal;
        ImprestHeader: Record Payments;
        TransType: Record "Receipts and Payment Types1";
        CashMgt: Record "Cash Management Setup";
        Text000: Label 'Please insert the imprest date';
        Text001: Label 'You have Exceeded Budget for G/L Account No %1 By %2 Budget Available %3 CommittedAmount %4';
        ReceiptRec: Record "Receipts Header1";
        Text002: Label 'You cannot delete this document! Document number No. %1 Is already approved or pending approval.';
        PVHeader: Record Payments;
        ImprestLines: Record "Imprest Lines";

    procedure UpdateEntries(ImpLines: Record "Imprest Lines")
    var
        ProjectMembers: Record "Project Members";
        LineNo: Integer;
        ProjectMembers2: Record "Project Members";
        Casuals: Record Casuals;
        OtherCosts: Record "Other Costs";
        PaymentRec: Record Payments;
    begin
        IF PaymentRec.GET(ImpLines.No) THEN;
        //Fetch Imprest Line based on Employee
         ProjectMembers.RESET;
         ProjectMembers.SETRANGE("No.",PaymentRec."Account No.");
         ProjectMembers.SETRANGE(Posted,TRUE);
         ProjectMembers.SETRANGE(Linked,TRUE);
          IF ProjectMembers.FIND('-') THEN
            BEGIN
             REPEAT
               IF NOT ProjectMembers."Project Lead" THEN//Check whether Project lead or not
                BEGIN
                 IF (ProjectMembers."Work Type"=ImpLines."Work Type") AND (ProjectMembers."No."=ImpLines."Resource No.") THEN
                   BEGIN
                    ProjectMembers.Linked:=FALSE;
                    //ProjectMembers.MODIFY;
                   END;
                END ELSE
                BEGIN

                  //Insert Machinery Costs
                  ProjectMembers2.RESET;
                  ProjectMembers2.SETRANGE(Type,ProjectMembers2.Type::Machine);
                  ProjectMembers2.SETRANGE(Posted,TRUE);
                  ProjectMembers2.SETRANGE(Linked,TRUE);
                   IF ProjectMembers2.FIND('-') THEN
                     REPEAT
                      IF (ProjectMembers."Work Type"=ImpLines."Work Type") AND (ProjectMembers2."No."=ImpLines."Resource No.")THEN
                        BEGIN
                         ProjectMembers2.Linked:=FALSE;
                         ProjectMembers2.MODIFY;
                        END;
                     UNTIL ProjectMembers2.NEXT=0;

                  //Insert Casuals
                  Casuals.RESET;
                  Casuals.SETRANGE("Imprest Memo No.",ProjectMembers."Imprest Memo No.");
                  Casuals.SETRANGE(Posted,TRUE);
                  Casuals.SETRANGE(Linked,TRUE);
                   IF Casuals.FIND('-') THEN
                      REPEAT
                        IF (Casuals."Work Type"=ImpLines."Work Type") AND (Casuals."Resource No."=ImpLines."Resource No.") THEN
                          BEGIN
                           Casuals.Linked:=FALSE;
                           Casuals.MODIFY;
                          END;
                      UNTIL Casuals.NEXT=0;
                  //

                  //Insert Other Costs
                  OtherCosts.RESET;
                  OtherCosts.SETRANGE("Imprest Memo No.",ProjectMembers."Imprest Memo No.");
                  OtherCosts.SETRANGE(Posted,TRUE);
                  OtherCosts.SETRANGE(Linked,TRUE);
                   IF OtherCosts.FIND('-') THEN
                      REPEAT
                        IF OtherCosts."No."=ImpLines."Account No." THEN
                          BEGIN
                           OtherCosts.Linked:=FALSE;
                           OtherCosts.MODIFY;
                          END;
                      UNTIL OtherCosts.NEXT=0;
                  //
                END;
                IF (ProjectMembers."Work Type"=ImpLines."Work Type") AND (ProjectMembers."No."=ImpLines."Resource No.") THEN
                  BEGIN
                   ProjectMembers.Linked:=FALSE;
                   ProjectMembers.MODIFY;
                  END;
                UNTIL ProjectMembers.NEXT=0;
            END;
    end;

    trigger OnModify()
    begin
        //Ushindi...Only modify lines if Imprest is OPEN
        // IF ImprestHeader.GET(No) THEN BEGIN
        //   IF ImprestHeader.Status=ImprestHeader.Status::"Pending Approval"
        //     THEN ERROR('%1 is Pending Approval, You are not allowed to modify it!',No);
        // END;
    end;

    trigger OnDelete()
    begin
        //RESTRICT DELETE OF APPROVED LINES ON IMPREST DAVID
        TESTFIELD(Status,Status::Open);
        UpdateEntries(Rec);
    end;
}
