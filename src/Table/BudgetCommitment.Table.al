table 57021 "Budget Commitment"
{

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Editable = false;
        }
        field(2; "Account No."; Code[10])
        {
            TableRelation = "G/L Account"."No.";
            Editable = false;

            trigger OnValidate()
            begin
                GLAccount.RESET;
                GLAccount.SETRANGE("No.","Account No.");
                IF GLAccount.FINDFIRST THEN BEGIN
                  "Account Name":=GLAccount.Name;

                END
            end;
        }
        field(3; "Account Name"; Text[100])
        {
            Editable = false;
        }
        field(4; "Budgeted Amount"; Decimal)
        {
            Editable = false;
        }
        field(5; "Commited Amount PRN"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line".Amount where("Document Type" = const("Purchase Requisition"), "Vote Item" = field("Account No."), Status = const(Released), Ordered = const(false)));
            Editable = false;
        }
        field(6; "Commited Amount Imprest"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Imprest Lines".Amount where("Account No." = field("Account No."), Status = const(Released), "Payment Type" = filter(<> "Imprest Surrender")));
            Editable = false;
        }
        field(7; "Commited Amount Orders"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line"."Line Amount" where("Document Type" = const("Order"), "Vote Item" = field("Account No."), Status = const(Released)));
            Editable = false;
        }
        field(8; "Budget Name"; Code[10])
        {
            Editable = false;

            trigger OnValidate()
            begin
                CashManagementSetup.GET();
                IF "Budget Name"=CashManagementSetup."Current Budget" THEN
                  BEGIN
                    "Budget Start Date":=CashManagementSetup."Current Budget Start Date";
                  END;


                GLBudgetEntry.RESET;
                GLBudgetEntry.SETRANGE(GLBudgetEntry."Budget Name",Rec."Budget Name");
                GLBudgetEntry.SETRANGE(GLBudgetEntry."Date Filter",CashManagementSetup."Current Budget Start Date",CashManagementSetup."Current Budget End Date");
                GLBudgetEntry.CALCSUMS(Amount);
            end;
        }
        field(9; "Budget Start Date"; Date)
        {
            Editable = false;
        }
        field(10; "Actual Amount"; Decimal)
        {
        }
        field(11; "Committed Invoices"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line"."Line Amount" where("Document Type" = const(Invoice), Status = const(Released), "Vote Item" = field("Account No.")));
        }
        field(12; "Committment Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Salary Voucher,Purchase Requisition,Purchase Order,Imprest Requisition,Staff Claim,Imprest Memo';
            OptionMembers = " ","Salary Voucher","Purchase Requisition","Purchase Order","Imprest Requisition","Staff Claim","Imprest Memo";
        }
        field(14; Decommit; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry No.", "Account No.", "Budget Name")
        {
            Clustered = true;
        }
    }

    var
        GLSetupRetrieved: Boolean;
        GLSetup: Record "General Ledger Setup";
        DimVal: Record "Dimension Value";
        DimMgt: Codeunit DimensionManagement;
        Text000: Label 'The dimension value %1 has not been set up for dimension %2.';
        GLAccount: Record "G/L Account";
        CashManagementSetup: Record "Cash Management Setup";
        GLBudgetEntry: Record "G/L Budget Entry";
        GLEntry: Record "G/L Entry";

    local procedure GetGLSetup()
    begin
        IF NOT GLSetupRetrieved THEN BEGIN
          GLSetup.GET;
          GLSetupRetrieved := TRUE;
        END;
    end;

    local procedure ValidateDimValue(DimCode: Code[20]; var DimValueCode: Code[20])
    var
        DimValue: Record "Dimension Value";
    begin
        IF DimValueCode = '' THEN
          EXIT;

        DimValue."Dimension Code" := DimCode;
        DimValue.Code := DimValueCode;
        DimValue.FIND('=><');
        IF DimValueCode <> COPYSTR(DimValue.Code,1,STRLEN(DimValueCode)) THEN
          ERROR(Text000,DimValueCode,DimCode);
        DimValueCode := DimValue.Code;
    end;

    procedure UpdateDimSet(var TempDimSetEntry: Record "Dimension Set Entry" temporary; DimCode: Code[20]; DimValueCode: Code[20])
    begin
        // /
    end;
}
