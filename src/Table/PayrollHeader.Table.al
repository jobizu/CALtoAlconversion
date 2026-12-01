table 69030 "Payroll Header"
{
    LookupPageId = "Payroll Processing List";
    DrillDownPageId = "Payroll Processing List";

    fields
    {
        field(1; "No."; Code[30])
        {
            Editable = false;

            trigger OnValidate()
            begin


                IF "No."<> xRec."No." THEN BEGIN
                NoSetup.GET;
                NoSeriesMgt.TestManual(NoSetup."Salary Voucher Nos");
                "No. Series" := '';
                END;
            end;
        }
        field(2; "Document Date"; Date)
        {
        }
        field(3; "Payroll Period"; Date)
        {
            TableRelation = "Payroll PeriodX"."Starting Date";
            Editable = true;

            trigger OnValidate()
            begin
                IF PayPeriod.GET("Payroll Period") THEN
                  "payroll Month":=PayPeriod.Name;
            end;
        }
        field(4; "Account Type"; Option)
        {
            OptionCaption = 'Sponsor';
            OptionMembers = Customer;
        }
        field(5; "Account No."; Code[30])
        {

            trigger OnValidate()
            begin
                IF CUST.GET("Account No.") THEN BEGIN
                "Receivable Account Name":=CUST.Name;
                END;
            end;
        }
        field(6; "Receivable Account Name"; Text[50])
        {
            Editable = false;
        }
        field(7; "Gross Pay"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Payroll Lines"."Gross Pay" where("Payroll Header" = field("No.")));
            Editable = false;
        }
        field(8; "Net Pay"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Payroll Lines".Netpay where("Payroll Header" = field("No.")));
            Editable = false;
        }
        field(9; Posted; Boolean)
        {
            Editable = false;
        }
        field(10; "No. Series"; Code[20])
        {
            Description = 'Stores the number series in the database';
        }
        field(11; "Pension Administrator"; Code[30])
        {
            TableRelation = "User Setup";
            Editable = false;
        }
        field(13; Status; Option)
        {
            OptionCaption = 'Open,Pending Approval,Pending Prepayment,Released,Rejected';
            OptionMembers = Open,"Pending Approval","Pending Prepayment",Released,Rejected;
            Editable = true;

            trigger OnValidate()
            begin
                // IF Status=Status::Released THEN BEGIN
                // IF ("Document Type"="Document Type"::Payroll) THEN BEGIN
                //  Commitment.LPOCommittment(Rec);
                // END;
                // END;
            end;
        }
        field(14; "Posted By"; Code[100])
        {
        }
        field(15; "Time Posted"; Time)
        {
        }
        field(16; Description; Text[50])
        {
        }
        field(20; "Total Deductions"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Payroll Lines"."Total Deduction" where("Payroll Header" = field("No.")));
            Editable = false;
        }
        field(21; Authorize; Boolean)
        {
        }
        field(38; "payroll Month"; Text[30])
        {
            Editable = false;
        }
        field(39; "Acitvity Code"; Code[10])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            Editable = false;
        }
        field(40; "Branch Code"; Code[10])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            Editable = false;
        }
        field(41; "Cheque Date"; Date)
        {
        }
        field(42; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';
        }
        field(43; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';
        }
        field(44; "Shortcut Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            Caption = 'Shortcut Dimension 1 Code';
            CaptionClass = '1,2,1';

            trigger OnValidate()
            begin
                TESTFIELD(Status,Status::Open);
                ValidateShortcutDimCode(1,"Shortcut Dimension 1 Code");
            end;
        }
        field(45; "Shortcut Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            Caption = 'Shortcut Dimension 2 Code';
            CaptionClass = '1,2,2';

            trigger OnValidate()
            begin
                TESTFIELD(Status,Status::Open);
                ValidateShortcutDimCode(2,"Shortcut Dimension 2 Code");
                  //loans.setCurrentKey("Shortcut Dimension 2 Code");
                  //loans.GET("Shortcut Dimension 2 Code");
                  //custno:=loans."Client Code";
                 // message('%1',custno);
                // message('%1',"Loan No.");
                TESTFIELD(Status,Status::Open);
            end;
        }
        field(480; "Dimension Set ID"; Integer)
        {
            TableRelation = "Dimension Set Entry";
            Caption = 'Dimension Set ID';
            Editable = false;

            trigger OnLookup()
            begin
                //ShowDimensions;

                ShowDocDim;
            end;
        }
        field(481; "Document Type"; Option)
        {
            OptionCaption = 'Contribution,Transfer-Ins,Interest,Payroll';
            OptionMembers = Contribution,"Transfer-Ins",Interest,Payroll;
        }
        field(482; "Channel ID"; Code[30])
        {
            TableRelation = "Salesperson/Purchaser".Code;
        }
        field(483; "Allocation Period"; Date)
        {
            TableRelation = "Accounting Period"."Starting Date";
        }
        field(484; Currency; Code[30])
        {
            TableRelation = Currency;
        }
        field(485; "Created By"; Code[30])
        {
        }
        field(486; "Date Created"; Date)
        {
        }
        field(487; "Time Created"; Time)
        {
        }
        field(488; "Interest Amount"; Decimal)
        {
            Editable = false;
        }
        field(489; Reversed; Boolean)
        {
        }
        field(490; "Department Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Global Dimension 1 Code")));
            Editable = false;
        }
        field(491; "Project Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Global Dimension 2 Code")));
            Editable = false;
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
        CUST: Record Customer;
        Receipt: Record "Receipts Header1";
        NoSeriesMgt: Codeunit "No. Series";
        UserSetup: Record "User Setup";
        NoSetup: Record "Human Resources Setup";
        DimMgt: Codeunit DimensionManagement;
        GenLedgerSetup: Record "General Ledger Setup";
        PayPeriod: Record "Payroll PeriodX";
        Commitment: Codeunit "Procurement Processing";

    procedure ShowDocDim()
    var
        OldDimSetID: Integer;
    begin

        OldDimSetID := "Dimension Set ID";
        "Dimension Set ID" :=
          DimMgt.EditDimensionSet2(
            "Dimension Set ID",STRSUBSTNO('%1 %2',"Document Type","No."),
            "Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");
        IF OldDimSetID <> "Dimension Set ID" THEN BEGIN
          MODIFY;
          IF PurchLinesExist THEN
            UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;
    end;

    local procedure UpdateAllLineDim(NewParentDimSetID: Integer; OldParentDimSetID: Integer)
    var
        NewDimSetID: Integer;
    begin
        /*// Update all lines with changed dimensions.

        IF NewParentDimSetID = OldParentDimSetID THEN
          EXIT;
        IF NOT CONFIRM(Text051) THEN
          EXIT;

        PurchLine.RESET;
        PurchLine.SETRANGE("Document Type","Document Type");
        PurchLine.SETRANGE("No.","No.");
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
          */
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

    procedure PurchLinesExist(): Boolean
    begin
        /*PurchLine.RESET;
        PurchLine.SETRANGE("Document Type","Document Type");
        PurchLine.SETRANGE("No.","No.");
        EXIT(PurchLine.FINDFIRST);
        */
    end;

    trigger OnInsert()
    begin


        IF "No." = '' THEN BEGIN
          NoSetup.GET;
          NoSetup.TESTFIELD(NoSetup."Salary Voucher Nos");
          if "No." = '' then begin
              "No. Series" := NoSetup."Salary Voucher Nos";
              if NoSeriesMgt.AreRelated(NoSetup."Salary Voucher Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(NoSetup."Salary Voucher Nos");
        END;


         GenLedgerSetup.GET;
        "Shortcut Dimension 1 Code":=GenLedgerSetup."Global Dimension 1 Code";
        "Shortcut Dimension 2 Code":=GenLedgerSetup."Global Dimension 2 Code";
        "Document Type":="Document Type"::Payroll;
        "Pension Administrator":=USERID;
        "Document Date":=TODAY;
        "Created By":=USERID;
        "Date Created":=TODAY;
        "Time Created":=TIME;
    end;
}
