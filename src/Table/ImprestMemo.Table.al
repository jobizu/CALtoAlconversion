table 57008 "Imprest Memo"
{
    LookupPageId = "All Imprest Memos";
    DrillDownPageId = "All Imprest Memos";

    fields
    {
        field(1; "No."; Code[20])
        {
            NotBlank = false;
            Editable = false;

            trigger OnValidate()
            begin

                /*IF "No."<>xRec."No." THEN
                    NoSeriesMgt.TestManual(CashMgt."Imprest Memo Nos");*/
                     IF "Document Type"="Document Type"::"Imprest Memo" THEN BEGIN
                IF "No."<>xRec."No." THEN
                     NoSeriesMgt.TestManual(CashMgt."Imprest Memo Nos");
                END;

                IF "Document Type"="Document Type"::"Imprest Surr Memo" THEN BEGIN
                IF "No."<>xRec."No." THEN
                    NoSeriesMgt.TestManual(CashMgt."Imprest Surr Memo Nos");

                END;

                IF "Document Type"="Document Type"::"Standing Imprest" THEN BEGIN
                IF "No."<>xRec."No." THEN
                    NoSeriesMgt.TestManual(CashMgt."Standing Imprest Nos");

                END;
            end;
        }
        field(2; Date; Date)
        {
        }
        field(3; Project; Code[20])
        {
            TableRelation = Job;

            trigger OnValidate()
            begin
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
                 "Global Dimension 2 Code":=Project;
                 VALIDATE("Global Dimension 2 Code");
                END;
            end;
        }
        field(4; "Project Description"; Text[250])
        {
        }
        field(5; Objective; Blob)
        {
            Subtype = UserDefined;
        }
        field(6; "Terms of Reference"; Blob)
        {
            Subtype = Memo;
        }
        field(7; Requestor; Code[30])
        {
            TableRelation = Resource where(Type = const(Person), Blocked = const(false));
            Editable = true;

            trigger OnValidate()
            begin

                ResourceRec.RESET;
                ResourceRec.SETRANGE("No.",Requestor);
                IF ResourceRec.FIND('-') THEN BEGIN
                 "Requestor Name":=ResourceRec.Name;
                END;

                Emp.RESET;
                Emp.SETRANGE("No.",Requestor);
                IF Emp.FIND('-') THEN BEGIN
                 "Global Dimension 1 Code":=Emp."Global Dimension 1 Code";
                  HOD := Emp.HOD;
                  "Directorate Code":=Emp."Directorate Code";
                  "Global Dimension 1 Code":=Emp."Department Code";
                  VALIDATE("Global Dimension 1 Code");
                  "Global Dimension 2 Code":=Emp."Global Dimension 2 Code";
                  VALIDATE("Global Dimension 2 Code");
                  "Department Code":=Emp."Department Code";
                  Division:=Emp.Division;
                  "Shortcut Dimension 1 Code":=Emp."Department Code";
                  "Shortcut Dimension 4 Code":=Emp."Directorate Code";
                  VALIDATE("Shortcut Dimension 4 Code");

                END;
            end;
        }
        field(8; "Requestor Name"; Text[50])
        {
            Editable = false;
        }
        field(9; "Total Subsistence Allowance"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Project Members"."Entitlement" where("Imprest Memo No." = field("No."), "Work Type" = field("Work Type Filter")));
            Editable = false;
        }
        field(10; "Total Casuals Cost"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum(Casuals.Amount where("Imprest Memo No." = field("No."), "Work Type" = field("Work Type Filter")));
            Editable = false;
        }
        field(11; "Total Other Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Other Costs"."Line Amount" where("Imprest Memo No." = field("No."), "Work Type" = field("Work Type Filter")));
            Editable = false;
        }
        field(12; Status; Option)
        {
            OptionCaption = 'Open,Pending Approval,Released,Rejected';
            OptionMembers = Open,"Pending Approval",Released,Rejected;
            Editable = true;

            trigger OnValidate()
            begin
                IF Status=Status::"Pending Approval" THEN BEGIN

                    Commitment.ImprestmemoCommittment(Rec);
                END;

                IF Status=Status::Open THEN BEGIN

                    Commitment.ImprestMemoUnCommittment(Rec);


                END
            end;
        }
        field(13; Posted; Boolean)
        {
            Editable = true;
        }
        field(14; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1,"Global Dimension 1 Code");
            end;
        }
        field(15; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2,"Global Dimension 2 Code");
            end;
        }
        field(16; "Datetime Posted"; DateTime)
        {
        }
        field(17; "Posted By"; Code[50])
        {
            FieldClass = Normal;
            Editable = true;
        }
        field(18; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(19; "Currency Code"; Code[20])
        {
            TableRelation = Currency.Code;
            Editable = true;

            trigger OnValidate()
            begin
                IF "Currency Code" <> '' THEN BEGIN
                  getCurrency;
                  IF ("Currency Code" <> xRec."Currency Code") OR
                     (Date <> xRec.Date) OR
                     (CurrFieldNo = FIELDNO("Currency Code")) OR
                    ("Currency Factor" = 0)
                  THEN
                    "Currency Factor" :=
                      CurrExchRate.ExchangeRate(Date,"Currency Code");
                END ELSE
                  "Currency Factor" := 0;
                VALIDATE("Currency Factor");

                //IF (("Currency Code" <> xRec."Currency Code") AND (Amount <> 0)) THEN
                //  PaymentToleranceMgt.PmtTolGenJnl(Rec);
                safTeam.RESET;
                //safTeam.SETRANGE(safTeam."Document Type","Document Type");
                safTeam.SETRANGE(safTeam."No.","No.");
                IF safTeam.FINDFIRST THEN BEGIN
                REPEAT
                safTeam."Currency Code":="Currency Code";
                safTeam.VALIDATE(safTeam."Currency Code");
                safTeam.VALIDATE(safTeam."Currency Factor");
                safTeam.MODIFY;
                UNTIL safTeam.NEXT=0;
                END;
            end;
        }
        field(20; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(21; "Work Type Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Currency.Code;
        }
        field(22; "Project Task"; Code[20])
        {
            TableRelation = "Job Task"."Job Task No." where("Job Task Type" = const(Posting));

            trigger OnValidate()
            begin
                IF TaskRec.GET(Project,"Project Task") THEN;
                 "Project Task Description":=TaskRec.Description;
            end;
        }
        field(23; "Project Task Description"; Text[250])
        {
        }
        field(24; "Project Maintenance Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Project Members"."Expected Maintenance Cost" where("Imprest Memo No." = field("No.")));
            Editable = false;
        }
        field(25; "Project Lead Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Project Members"."Entitlement" where("Imprest Memo No." = field("No."), Type = const(Machine)));
            Editable = false;
        }
        field(26; "Project Budget"; Decimal)
        {
            FieldClass = Normal;
            Caption = 'Total Project Budget';
            Editable = false;
        }
        field(27; "Total Fuel Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Project Members"."Expected Maintenance Cost" where("Imprest Memo No." = field("No."), "Expense Type" = const(Fuel), "Work Type" = field("Work Type Filter")));
            Editable = false;
        }
        field(28; "Total Maintenance Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Project Members"."Expected Maintenance Cost" where("Imprest Memo No." = field("No."), "Expense Type" = const(Maintenance), "Work Type" = field("Work Type Filter")));
            Editable = false;
        }
        field(29; "Actual Project Costs"; Decimal)
        {
            Editable = false;
        }
        field(94; "Shortcut Dimension 3 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
            CaptionClass = '1,2,3';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(3,"Shortcut Dimension 3 Code");
            end;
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
        field(101; "Shortcut Dimension 5 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5));
        }
        field(102; "Imprest Memo Doc. No."; Code[20])
        {
            TableRelation = "Imprest Memo" where(Posted = const(true));

            trigger OnValidate()
            begin
                IF ImprestMemo.GET("Imprest Memo Doc. No.") THEN;
                UpdateSurrender(Rec,ImprestMemo);
            end;
        }
        field(103; "Actual Subsistence Allowance"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Project Members"."Actual Spent" where("Imprest Memo No." = field("No."), "Work Type" = field("Work Type Filter")));
            Editable = false;
        }
        field(104; "Actual Casuals Cost"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum(Casuals."Actual Amount" where("Imprest Memo No." = field("No."), "Work Type" = field("Work Type Filter")));
            Editable = false;
        }
        field(105; "Actual Other Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Other Costs"."Actual Line Amount" where("Imprest Memo No." = field("No."), "Work Type" = field("Work Type Filter")));
            Editable = false;
        }
        field(106; "Actual Fuel Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Project Members"."Actual Maintanance Costs" where("Imprest Memo No." = field("No."), "Expense Type" = const(Fuel), "Work Type" = field("Work Type Filter")));
            Editable = false;
        }
        field(107; "Actual Maintenance Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Project Members"."Actual Maintanance Costs" where("Imprest Memo No." = field("No."), "Expense Type" = const(Maintenance), "Work Type" = field("Work Type Filter")));
            Editable = false;
        }
        field(108; "Total Transport Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Project Members"."Transport Costs" where("Imprest Memo No." = field("No."), "Work Type" = field("Work Type Filter")));
        }
        field(50014; "Department Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Global Dimension 1 Code")));
            Editable = false;
        }
        field(50015; "Project Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Global Dimension 2 Code")));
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
        field(50018; "Destination Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Shortcut Dimension 5 Code")));
        }
        field(50020; "Vote Item"; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Project Members"."Vote Item" where("Imprest Memo No." = field("No.")));
            TableRelation = "G/L Account"."No.";
            Editable = false;

            trigger OnValidate()
            begin
                //  GLBudgetEntry.RESET;
                //             GLBudgetEntry.SETRANGE("G/L Account No.","Vote Item");
                //             GLBudgetEntry.SETRANGE("Budget Name",CashMgt."Current Budget");
                //               GLBudgetEntry.CALCSUMS(GLBudgetEntry.Amount);
                //              "Vote Amount" := GLBudgetEntry.Amount;
                //          IF CashMgt.GET() THEN BEGIN
                //            GLBudgetEntry.RESET;
                //            GLBudgetEntry.SETRANGE("G/L Account No.","Vote Item");
                //            GLBudgetEntry.SETRANGE("Budget Name",CashMgt."Current Budget");
                //            GLBudgetEntry.CALCSUMS(GLBudgetEntry.Amount);
                //            "Vote Amount" := GLBudgetEntry.Amount;
                //            END;
            end;
        }
        field(50021; "Vote Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("G/L Budget Entry".Amount where("G/L Account No." = field("Vote Item"), "Budget Name" = field(Budget)));
            Editable = false;

            trigger OnValidate()
            begin
                // GLBudgetEntry.RESET;
                // GLBudgetEntry.SETRANGE("G/L Account No.","Vote Item");
                // IF GLBudgetEntry.FINDSET THEN
                //  BEGIN
                //    "Vote Amount":=GLBudgetEntry.Amount;
                //    END;
            end;
        }
        field(50022; "Actual to Date"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = average("Project Members"."Actual to Date" where("Imprest Memo No." = field("No.")));
            Editable = false;
        }
        field(50023; Commitments; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Commitment Entries1".Amount where(Job = field(Job), "Job Task No" = field("Job  Task"), Type = const(Committed)));
            Editable = false;
        }
        field(50024; "Vote Item Desc."; Text[200])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("G/L Account".Name where("No." = field("Vote Item")));
            Editable = false;
        }
        field(57001; "PO Commitments"; Decimal)
        {
            FieldClass = Normal;
            Caption = 'Purchase Order Commitments';
            Editable = false;
        }
        field(57002; "PRN Commitments"; Decimal)
        {
            FieldClass = Normal;
            Caption = 'Purchase Requisition(PRN) Commitments';
            Editable = false;
        }
        field(57003; "Store Requisition Commitments"; Decimal)
        {
            FieldClass = Normal;
            Caption = 'Store Requisition(S11) Commitments';
            Editable = false;
        }
        field(57004; "Imprest Application Commitment"; Decimal)
        {
            FieldClass = Normal;
            Caption = 'Imprest Applications Commitments';
            Editable = false;
        }
        field(57005; "Total Budget Commitments"; Decimal)
        {
            Editable = false;
        }
        field(57006; "Available Funds"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = average("Project Members"."Available Funds" where("Imprest Memo No." = field("No.")));
            Editable = false;
        }
        field(57007; "User ID"; Code[50])
        {
            TableRelation = "User Setup"."User ID";
            Caption = 'User ID';
            NotBlank = true;

            trigger OnValidate()
            var
                UserMgt: Codeunit "User Management";
            begin
                //BC14Compatibility.ValidateUserID("User ID");
            end;

            trigger OnLookup()
            var
                UserMgt: Codeunit "User Management";
            begin
                BC14Compatibility.LookupUserID("User ID");
            end;
        }
        field(57008; "Document Type"; Option)
        {
            OptionCaption = 'Imprest Memo,Imprest Surr Memo,Standing Imprest';
            OptionMembers = "Imprest Memo","Imprest Surr Memo","Standing Imprest";
        }
        field(57009; "No. Printed"; Integer)
        {
        }
        field(57010; Surrendered; Boolean)
        {
        }
        field(57011; "Total memo costs"; Decimal)
        {
        }
        field(57012; "Approved No. days"; Integer)
        {
        }
        field(57013; "Reason to Reopen"; Text[100])
        {
        }
        field(57014; "Frequency of Reopen"; Integer)
        {
        }
        field(57015; "Reopened by"; Code[100])
        {
        }
        field(57016; "Reopened Date"; DateTime)
        {
        }
        field(57017; "Imprest Naration"; Text[100])
        {
            Caption = 'Destination Narations';
        }
        field(57018; "Imprest No."; Code[50])
        {
        }
        field(57019; Subject; Code[100])
        {
        }
        field(57020; "Start Date"; Date)
        {

            trigger OnValidate()
            begin
                /*
                IF "Start Date"=0D THEN BEGIN
                "Return Date":=0D;
                EXIT;
                END ELSE BEGIN
                  VALIDATE("No. of days");
                END;
                */
            end;
        }
        field(57021; "End Date"; Date)
        {
            Editable = false;
        }
        field(57022; "No. of days"; Decimal)
        {

            trigger OnValidate()
            begin
                //CALCULATE THE END DATE AND RETURN DATE
                IF "No. of days" < 0 THEN
                ERROR(Text008);
                BEGIN
                IF ("No. of days" <> 0) AND ("Start Date" <> 0D) THEN
                "Return Date" := DetermineImprestReturnDate("Start Date","No. of days");
                "End Date" := DeterminethisImprestEndDate("Return Date");
                MODIFY;
                END;
                /*
                "Due Date":=CALCDATE('2WD',"Return Date");
                VarDate:="Due Date";
                Weekend:=DetermineIfIsNonWorking("Due Date");;

                IF Weekend = TRUE THEN
                BEGIN
                  REPEAT
                    VarDate:=CALCDATE('1D',VarDate);
                    Weekend:=DetermineIfIsNonWorking(VarDate);
                    "Due Date":=VarDate;

                  UNTIL Weekend= FALSE;
                END;*/

                //testing
                //"End Date" := CALCDATE("No. of days","Start Date");
                /*
                "Return Date":= CALCDATE('2WD',"End Date");
                HRSetup.GET;
                REPEAT
                NonWorking := BC14Compatibility.CheckDateStatus(HRSetup."Base Calendar","Return Date",DateDscr);
                IF NonWorking THEN
                "Return Date"  := CALCDATE('-1D',"Return Date");
                UNTIL NOT NonWorking;
                */
                "Due Date":= CALCDATE('2WD',"Return Date");
                HRSetup.GET;
                REPEAT
                NonWorking := BC14Compatibility.CheckDateStatus(HRSetup."Base Calender Code","Due Date",DateDscr);
                IF NonWorking THEN
                "Due Date"  := CALCDATE('-1D',"Due Date");
                UNTIL NOT NonWorking;


                //MESSAGE('"Return Date"%1 "Start Date"%2 "End Date"%3 "Due Date"%4',"Return Date","Start Date","End Date","Due Date");
            end;
        }
        field(57023; "Return Date"; Date)
        {
            Editable = false;
        }
        field(57024; "Due Date"; Date)
        {
            Editable = false;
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
        field(69022; "Currency Factor"; Integer)
        {
        }
        field(69023; Job; Code[50])
        {
            TableRelation = Job;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF JobRec.GET(Job) THEN
                  "Job Name":=JobRec.Description;
            end;
        }
        field(69024; "Job  Task"; Code[50])
        {
            TableRelation = "Job Task"."Job Task No." where("Job No." = field(Job), "Job Task Type" = const(Posting), "Department Code" = field("Department Code"), "Directorate Code" = field("Directorate Code"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin

                TaskRec.RESET;
                TaskRec.SETRANGE("Job No.",Job);
                TaskRec.SETRANGE("Job Task No.","Job  Task");
                IF TaskRec.FIND('-') THEN BEGIN
                  TaskRec.CALCFIELDS("Schedule (Total Cost)","Remaining (Total Cost)","Usage (Total Cost)",Commitments);
                  "Job Task Name":=TaskRec.Description;
                  "Job Task Budget":=TaskRec."Schedule (Total Cost)";
                    "Job Task Remaining Amount":=TaskRec."Schedule (Total Cost)"-(TaskRec."Usage (Total Cost)");
                END;
                // Update Payment Table
            end;
        }
        field(69025; "Job Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(69026; "Job Task Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(69027; "Job Task Budget"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(69028; "Job Task Remaining Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(69029; "Paying Bank Account"; Code[20])
        {
            TableRelation = if ("Payment Type" = const("Payment Voucher")) "Bank Account" where(Type = const(Bank)) else if ("Payment Type" = const(Imprest)) "Bank Account" where(Type = filter(Bank | "Petty Cash")) else if ("Payment Type" = const("Petty Cash")) "Bank Account" where(Type = filter("Petty Cash")) else if ("Payment Type" = const("Bank Transfer")) "Bank Account" where(Type = filter(Bank | "Petty Cash"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF Bank.GET("Paying Bank Account") THEN
                  "Bank Name":=Bank.Name;
            end;
        }
        field(69030; "Payment Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Payment Voucher,Imprest,Staff Claim,Imprest Surrender,Petty Cash,Bank Transfer,Petty Cash Surrender,Surrender';
            OptionMembers = "Payment Voucher",Imprest,"Staff Claim","Imprest Surrender","Petty Cash","Bank Transfer","Petty Cash Surrender",Surrender;
        }
        field(69031; Currency; Code[20])
        {
            TableRelation = Currency.Code;
            DataClassification = ToBeClassified;
        }
        field(69032; Cashier; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(69033; "Cheque Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ","Computer Check","Manual Check";
        }
        field(69034; "Payment Narration"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(69035; "Bank Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(69036; "Pay Mode"; Code[20])
        {
            TableRelation = "Pay Mode";
            DataClassification = ToBeClassified;
        }
        field(69037; "Cheque No"; Code[20])
        {
            DataClassification = ToBeClassified;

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
        field(69038; "Cheque Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(69039; "Responsibility Center"; Code[100])
        {
            TableRelation = "Responsibility Center";
            DataClassification = ToBeClassified;
        }
        field(69040; "Dimension Set ID"; Integer)
        {
            TableRelation = "Dimension Set Entry";
            DataClassification = ToBeClassified;
            Caption = 'Dimension Set ID';
            Editable = false;
        }
        field(69041; "Shortcut Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1), Blocked = const(false));
            DataClassification = ToBeClassified;
            Caption = 'Shortcut Dimension 1 Code';
            CaptionClass = '1,2,1';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1,"Shortcut Dimension 1 Code");
            end;
        }
        field(69042; "Shortcut Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2), Blocked = const(false));
            DataClassification = ToBeClassified;
            Caption = 'Shortcut Dimension 2 Code';
            CaptionClass = '1,2,2';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2,"Shortcut Dimension 2 Code");
            end;
        }
        field(69043; From; Code[150])
        {
            DataClassification = ToBeClassified;
        }
        field(69044; Destination; Code[150])
        {
            DataClassification = ToBeClassified;
        }
        field(69045; "Time Out"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(69046; "Journey Route"; Code[150])
        {
            DataClassification = ToBeClassified;
        }
        field(69047; HOD; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = true;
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
        field(70020; Budget; Code[30])
        {
            TableRelation = "G/L Budget Name";
            DataClassification = ToBeClassified;
        }
        field(70021; "Archive Document"; Boolean)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF CONFIRM('Are you sure you want to archive this Imprest Memo No. '+"No."+' ?')=TRUE THEN BEGIN
                  MESSAGE('Document archived successfully');
                  END;
            end;
        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", Project, "Project Description", Date, Requestor, "Requestor Name")
        {
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        NoSeriesMgt: Codeunit "No. Series";
        CashMgt: Record "Cash Management Setup";
        Text000: Label 'Cash management setup does''nt exist';
        Text001: Label 'Create an Imprest A/C for Employee No. %1 under the Employee Card \Please contact system Administrator';
        Text002: Label 'Cheque No. already exists';
        JobRec: Record Job;
        ResourceRec: Record Resource;
        TaskRec: Record "Job Task";
        UserSetup: Record "User Setup";
        ImprestMemo: Record "Imprest Memo";
        Text003: Label 'Another Project Imprest Memo No %1 you created is still Open, Please check or reuse it!';
        Text004: Label 'Deleting Imprest memo No. %1 Will create a gap in number series for Imprest memos which will Raise Audit Queries. ';
        Text005: Label 'You are currently not allowed to Apply for Imprest, Kindly seek advice from Accounts and Finance office.';
        Text006: Label 'Another Project Imprest Surrender Memo No %1 you created is still Open, Please check or reuse it!';
        CustRec: Record Customer;
        Text007: Label 'You have an Outstanding Imprest Amounting to %1 that you need to clear before raising another imprest. Kindly clear with Finance.';
        varDaysApplied: Integer;
        ReturnDateLoop: Boolean;
        mWeekDay: Integer;
        mMinDays: Integer;
        HRSetup: Record "Human Resources Setup";
        BaseCalendarChange: Record "Base Calendar Change";
        Text008: Label 'Days Applied For cannot be negative';
        Weekend: Boolean;
        VarDate: Date;
        test: Integer;
        TargetDate: Date;
        SourceDate: Date;
        CalendarMgt: Codeunit "Calendar Management";
        NonWorking: Boolean;
        DateDscr: Text[30];
        CurrencyCode: Code[10];
        Currency: Record Currency;
        CurrExchRate: Record "Currency Exchange Rate";
        safTeam: Record "Project Members";
        others: Record "Other Costs";
        Bank: Record "Bank Account";
        Text051: Label 'You may have changed a dimension.\\Do you want to update the lines?';
        DimMgt: Codeunit DimensionManagement;
        PurchLine: Record "Receipt Lines1";
        Emp: Record Employee;
        TotalImprestAmount: Decimal;
        Commitment: Codeunit "Procurement Processing";
        Committments: Record "Commitment Entries1";
        GLBudgetEntry: Record "G/L Budget Entry";
        Payments: Record Payments;

    local procedure InsertTOR()
    var
        Instr: InStream;
        TOR: BigText;
        Outstr: OutStream;
        TermsText: Text;
    begin
        TOR.ADDTEXT(TermsText);
        "Terms of Reference".CREATEOUTSTREAM(Outstr);
        TOR.WRITE(Outstr);
        INSERT;
    end;

    local procedure UpdateSurrender(var CurrRec: Record "Imprest Memo"; ImpMemo: Record "Imprest Memo")
    var
        ProjectMembers: Record "Project Members";
        NewProjectMembers: Record "Project Members";
        Casuals: Record Casuals;
        NewCasuals: Record Casuals;
        OtherCosts: Record "Other Costs";
        NewOtherCosts: Record "Other Costs";
        ExecPlan: Record "Execution Plan";
        NewExecPlan: Record "Execution Plan";
    begin
        CurrRec.TRANSFERFIELDS(ImpMemo,FALSE);
        CurrRec."Document Type":=CurrRec."Document Type"::"Imprest Surr Memo";
        CurrRec."Imprest Memo Doc. No.":=ImpMemo."No.";
        ImpMemo.CALCFIELDS("Terms of Reference",Objective);
        CALCFIELDS("Terms of Reference",Objective);
        CurrRec."Terms of Reference":=ImpMemo."Terms of Reference";
        CurrRec.Objective:=ImpMemo.Objective;
        CurrRec.Status:=CurrRec.Status::Open;
        CurrRec.Posted:=FALSE;
        CurrRec."Posted By":='';
        CurrRec.MODIFY;

        NewProjectMembers.RESET;
        NewProjectMembers.SETRANGE("Imprest Memo No.",CurrRec."No.");
        NewProjectMembers.DELETEALL;

        ProjectMembers.RESET;
        ProjectMembers.SETRANGE("Imprest Memo No.",ImpMemo."No.");
          IF ProjectMembers.FIND('-') THEN
            REPEAT
              NewProjectMembers.INIT;
              NewProjectMembers.TRANSFERFIELDS(ProjectMembers);
              NewProjectMembers."Imprest Memo No.":=CurrRec."No.";
              NewProjectMembers.Posted:=FALSE;
              IF NOT NewProjectMembers.GET(NewProjectMembers."Imprest Memo No.",NewProjectMembers."No.",
                NewProjectMembers."Work Type") THEN
              NewProjectMembers.INSERT;
            UNTIL ProjectMembers.NEXT=0;


         NewCasuals.RESET;
         NewCasuals.SETRANGE("Imprest Memo No.",CurrRec."No.");
         NewCasuals.DELETEALL;

         Casuals.RESET;
         Casuals.SETRANGE("Imprest Memo No.",ImpMemo."No.");
          IF Casuals.FIND('-') THEN
            REPEAT
              NewCasuals.INIT;
              NewCasuals.TRANSFERFIELDS(Casuals);
              NewCasuals."Imprest Memo No.":=CurrRec."No.";
              NewCasuals.Posted:=FALSE;
              IF NOT NewCasuals.GET(NewCasuals."Imprest Memo No.",NewCasuals.Type,NewCasuals."Resource No.") THEN
              NewCasuals.INSERT;
            UNTIL Casuals.NEXT=0;
        //

        //Loop Through the Miscelleneous Costs

         NewOtherCosts.RESET;
         NewOtherCosts.SETRANGE("Imprest Memo No.",CurrRec."No.");
         NewOtherCosts.DELETEALL;

         OtherCosts.RESET;
         OtherCosts.SETRANGE("Imprest Memo No.",ImpMemo."No.");
          IF OtherCosts.FIND('-') THEN
            REPEAT
              NewOtherCosts.TRANSFERFIELDS(OtherCosts);
              NewOtherCosts."Imprest Memo No.":=CurrRec."No.";
              NewOtherCosts.Posted:=FALSE;
              IF NOT NewOtherCosts.GET(NewOtherCosts."Imprest Memo No.",NewOtherCosts."Line No.") THEN
              NewOtherCosts.INSERT;
            UNTIL OtherCosts.NEXT=0;
        //

        NewExecPlan.RESET;
        NewExecPlan.SETRANGE("Imprest Memo No.",CurrRec."No.");
        NewExecPlan.DELETEALL;

        ExecPlan.RESET;
        ExecPlan.SETRANGE("Imprest Memo No.",ImpMemo."No.");
         IF ExecPlan.FIND('-') THEN
            REPEAT
             NewExecPlan.INIT;
             NewExecPlan.TRANSFERFIELDS(ExecPlan);
             NewExecPlan."Imprest Memo No.":=CurrRec."No.";
             IF NOT NewExecPlan.GET(NewExecPlan."Imprest Memo No.",NewExecPlan.Period) THEN
             NewExecPlan.INSERT;
            UNTIL ExecPlan.NEXT=0;
    end;

    procedure DetermineImprestReturnDate(var fBeginDate: Date; var fDays: Decimal) fReturnDate: Date
    begin
        varDaysApplied := fDays;
        fReturnDate := fBeginDate;
        /*REPEAT
         BEGIN
            fReturnDate := CALCDATE('1D', fReturnDate);
            varDaysApplied := varDaysApplied - 1;
          END;
          //MESSAGE('varDaysApplied,%1,%2',varDaysApplied,fReturnDate);
        UNTIL varDaysApplied = 0;

        //If Date to return is saturday add 2 days to returen on monday
         mWeekDay := DATE2DWY(fReturnDate, 1);
         IF mWeekDay=6 THEN
          fReturnDate := CALCDATE('+2D', fReturnDate)
         ELSE IF mWeekDay=7 THEN
          fReturnDate := CALCDATE('+1D', fReturnDate);

         EXIT(fReturnDate);
         */

        //Added by Morris

        fReturnDate:=CALCDATE(FORMAT(fDays)+'D',fBeginDate);
    end;

    procedure DeterminethisImprestEndDate(var fDate: Date) fEndDate: Date
    begin
        ReturnDateLoop := TRUE;
        fEndDate := fDate;
        IF fEndDate <> 0D THEN BEGIN
          fEndDate := CALCDATE('-1D', fEndDate);
          WHILE (ReturnDateLoop) DO BEGIN
          IF DetermineIfIsNonWorking(fEndDate) THEN
            fEndDate := CALCDATE('-1D', fEndDate)
           ELSE
            ReturnDateLoop := FALSE;
          END
          END;
        EXIT(fEndDate);
         MESSAGE('fEndDate,%1',fEndDate);
    end;

    procedure DetermineIfIsNonWorking(var bcDate: Date) Isnonworking: Boolean
    begin
        HRSetup.FIND('-');
        HRSetup.TESTFIELD(HRSetup."Base Calendar");
        BaseCalendarChange.SETFILTER(BaseCalendarChange."Base Calendar Code",HRSetup."Base Calendar");
        BaseCalendarChange.SETRANGE(BaseCalendarChange.Date,bcDate);
        IF BaseCalendarChange.FIND('-') THEN BEGIN
        IF BaseCalendarChange.Nonworking = FALSE THEN
        MESSAGE('Start date can only be a Working Day Date');
        EXIT(TRUE);
        END;

        /*
        Customized.RESET;
        Customized.SETRANGE(Customized.Date,bcDate);
        IF Customized.FIND('-') THEN BEGIN
            IF Customized."Non Working" = TRUE THEN
            EXIT(TRUE)
            ELSE
            EXIT(FALSE);
        END;
         */
    end;

    local procedure getCurrency()
    begin
        /*CurrencyCode :="Currency Code";
        IF CurrencyCode='' THEN
          BEGIN
            CLEAR(Currency);
            Currency.InitRoundingPrecision
           END ELSE
            IF CurrencyCode<>Currency.Code THEN BEGIN
              Currency.GET("Currency Code");
              Currency.TESTFIELD("Amount Rounding Precision");
              END;
              */
    end;

    local procedure UpdateAllLineDim(NewParentDimSetID: Integer; OldParentDimSetID: Integer)
    var
        NewDimSetID: Integer;
        ReceivedShippedItemLineDimChangeConfirmed: Boolean;
    begin
        // Update all lines with changed dimensions.

        IF NewParentDimSetID = OldParentDimSetID THEN
          EXIT;
        IF NOT CONFIRM(Text051) THEN
          EXIT;

        PurchLine.RESET;
        //PurchLine.SETRANGE("Document Type","Document Type");
        PurchLine.SETRANGE("Receipt No.","No.");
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

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateDimTableIDs(var ReceiptHeader: Record "Receipts Header1"; FieldNo: Integer; var TableID: array[10] of Integer; var No: array[10] of Code[20])
    begin
    end;

    procedure PurchLinesExist(): Boolean
    begin
        PurchLine.RESET;
        //PurchLine.SETRANGE("Document Type","Document Type");
        PurchLine.SETRANGE("Receipt No.","No.");
        EXIT(PurchLine.FINDFIRST);
    end;

    procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    var
        OldDimSetID: Integer;
    begin
        OldDimSetID := "Dimension Set ID";
        DimMgt.ValidateShortcutDimValues(FieldNumber,ShortcutDimCode,"Dimension Set ID");
        IF "No." <> '' THEN
          MODIFY;

        IF OldDimSetID <> "Dimension Set ID" THEN BEGIN
          MODIFY;
          IF PurchLinesExist THEN
            UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;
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

        IF OldDimSetID <> "Dimension Set ID" THEN BEGIN
          MODIFY;
          IF PurchLinesExist THEN
            UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;
    end;

    trigger OnInsert()
    begin
        CashMgt.GET();

        IF "Document Type"="Document Type"::"Imprest Memo" THEN BEGIN
          //David to control Imprest application process
          IF (CashMgt."Lock Imprest Application"=TRUE) AND (UserSetup."Accounts User"=FALSE) THEN
          BEGIN
          ERROR(Text005);
          END;

        IF "Document Type"="Document Type"::"Imprest Memo" THEN
          BEGIN
              CustRec.RESET;
              CustRec.SETRANGE("No.",Requestor);
               IF CustRec.FIND('-') THEN
                 BEGIN
                   CustRec.CALCFIELDS("Balance (LCY)",Balance);
                   IF CustRec."Balance (LCY)">0 THEN
                     ERROR(Text007,CustRec."Balance (LCY)");
                 END;

          END;

          CashMgt.TESTFIELD("Imprest Memo Nos");
          IF "No."='' THEN
          if "No." = '' then begin
              "No. Series" := CashMgt."Imprest Memo Nos";
              if NoSeriesMgt.AreRelated(CashMgt."Imprest Memo Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(CashMgt."Imprest Memo Nos");
        END;
        IF "Document Type"="Document Type"::"Imprest Surr Memo" THEN BEGIN
          CashMgt.TESTFIELD("Imprest Surr Memo Nos");
          IF "No."='' THEN
          if "No." = '' then begin
              "No. Series" := CashMgt."Imprest Surr Memo Nos";
              if NoSeriesMgt.AreRelated(CashMgt."Imprest Surr Memo Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(CashMgt."Imprest Surr Memo Nos");
        END;

        IF "Document Type"="Document Type"::"Standing Imprest" THEN BEGIN
          CashMgt.TESTFIELD("Standing Imprest Nos");
          IF "No."='' THEN
          if "No." = '' then begin
              "No. Series" := CashMgt."Standing Imprest Nos";
              if NoSeriesMgt.AreRelated(CashMgt."Standing Imprest Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(CashMgt."Standing Imprest Nos");
        END;


        /*CashMgt.GET();
          CashMgt.TESTFIELD("Imprest Memo Nos");
          IF "No."='' THEN
          NoSeriesMgt.InitSeries(CashMgt."Imprest Memo Nos",xRec."No. Series",0D,"No.","No. Series");*/
          /*
             //Assign Customer Account
            IF UserSetup.GET(USERID) THEN BEGIN
               UserSetup.TESTFIELD(Picture);

             IF Customer.GET(UserSetup.Picture) THEN BEGIN
                "Account No.":=Customer."No.";
                "Account Name":=Customer.Name;
                Payee:=Customer.Name;
                END
                ELSE
                ERROR(Text001,UserSetup.Picture);
               END;
        */
        //Ushindi
        //Confirm if any open Memo exists and force reuse
            ImprestMemo.RESET;
            ImprestMemo.SETRANGE(ImprestMemo.Status,ImprestMemo.Status::Open);
            ImprestMemo.SETRANGE(ImprestMemo."User ID",USERID);
            ImprestMemo.SETRANGE(ImprestMemo."Document Type","Document Type");
            ImprestMemo.SETFILTER("No.",'<>%1',"No.");
        /*IF ImprestMemo.FIND('-') THEN
        IF "Document Type"="Document Type"::"Imprest Memo" THEN
        BEGIN
        ERROR(Text003,ImprestMemo."No.");
        END;
        */


        //Insert User ID and Resource No/Mapping
        /*UserSetup.RESET;
        IF NOT UserSetup.GET(USERID) THEN
        ERROR('%1 is not defined under the User Setup, Please check!',USERID);
        IF UserSetup.GET(USERID)  THEN BEGIN
        UserSetup.TESTFIELD(UserSetup."Resource No");
        UserSetup.TESTFIELD(UserSetup."Employee No.");
        //UserSetup.TESTFIELD(UserSetup."Imprest Account");
        //UserSetup.TESTFIELD(UserSetup."Employee Name");
        "User ID":=USERID;
        Requestor:=UserSetup."Resource No";
        "Requestor Name":=UserSetup."Employee Name";
        END;*/
        //Insert Today Date as default
        Date:=TODAY;
        "User ID":=USERID;
          //Ushindi

        //added on 28/06/2019 to add HOD
        IF Emp.GET(Requestor) THEN BEGIN
        HOD := Emp.HOD;
        "Global Dimension 1 Code":=Emp."Global Dimension 1 Code";
        "Global Dimension 2 Code":=Emp."Global Dimension 2 Code";
        "Shortcut Dimension 1 Code":=Emp."Global Dimension 1 Code";
        "Directorate Code":=Emp."Directorate Code";
        "Department Code":=Emp."Department Code";
        Division:=Emp.Division;
        END;
        Budget:=CashMgt."Current Budget";
        // MESSAGE('%1', CashMgt."Current Budget");
    end;

    trigger OnDelete()
    begin
        ERROR(Text004);
    end;
}
