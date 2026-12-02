tableextension 50018 "G/L Budget Entry Ext" extends "G/L Budget Entry"
{
    fields
    {
        field(50000; "Budget Dimension 5 Code"; Code[10])
        {

            trigger OnValidate()
            begin
                /*
                IF "Budget Dimension 5 Code" <> xRec."Budget Dimension 5 Code" THEN BEGIN
                  IF Dim.CheckIfDimUsed("Budget Dimension 5 Code",12,Name,'',0) THEN
                    ERROR(Text000,Dim.GetCheckDimErr);
                  MODIFY;
                  UpdateBudgetDim("Budget Dimension 5 Code",4);
                END;
                */
            end;
        }
        field(50001; "Budget Dimension 6 Code"; Code[20])
        {
            TableRelation = Dimension;
            Caption = 'Budget Dimension 4 Code';

            trigger OnValidate()
            begin
                /*
                IF "Budget Dimension 6 Code" <> xRec."Budget Dimension 6 Code" THEN BEGIN
                  IF Dim.CheckIfDimUsed("Budget Dimension 6 Code",12,Name,'',0) THEN
                    ERROR(Text000,Dim.GetCheckDimErr);
                  MODIFY;
                  UpdateBudgetDim("Budget Dimension 6 Code",5);
                END;
                */
            end;
        }
        field(50002; "Transferred from Item Budget"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'Added';
        }
        field(50003; WorkplanCode; Code[20])
        {
            DataClassification = ToBeClassified;
            Description = 'Added';
        }
        field(50004; Votehead; Code[20])
        {
            TableRelation = Voteheads.Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                VoteheadRec.RESET;
                VoteheadRec.SETRANGE(Code,Votehead);
                IF VoteheadRec.FIND('-') THEN BEGIN
                   VoteheadRec.TESTFIELD("G/L Account");
                   "G/L Account No.":=VoteheadRec."G/L Account";
                END;
            end;
        }
        field(50005; "Budgeted Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Amount:="Budgeted Amount";
            end;
        }
        field(50006; Quantity; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Budgeted Amount":="Unit Price"*Quantity;
                 VALIDATE("Budgeted Amount");

                "Revised Estimate":="Unit Price"*Quantity;
                 VALIDATE("Budgeted Amount");

                 "Budgeted Amount":="Unit Price"*Quantity;
                 VALIDATE("Budgeted Amount");

                "Revised Estimate":="Unit Price"*Quantity;
                 VALIDATE("Budgeted Amount");
            end;
        }
        field(50007; "Unit Price"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Budgeted Amount":="Unit Price"*Quantity;
                 VALIDATE("Budgeted Amount");
            end;
        }
        field(50008; "Revised Estimate"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Amount:="Budgeted Amount";
            end;
        }
        field(50009; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
            Caption = 'Date Filter';
        }
        field(50010; "Revised 2"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50011; "Amount 2"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50012; "Budgeted 2"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50013; "Global Dimension 1"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50014; "Global Dimension 2"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50015; "Budget Dimension 1"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50016; "Budget Dimension 2"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50017; "Budget Dimension 3"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50018; "Budget Dimension 4"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50019; "Sub Ledger Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Customer,Vendor';
            OptionMembers = " ",Customer,Vendor;
        }
        field(50020; "SL Code"; Code[20])
        {
            TableRelation = if ("Sub Ledger Type" = const(Customer)) Customer else if ("Sub Ledger Type" = const(Vendor)) Vendor;
            DataClassification = ToBeClassified;
        }
        field(50021; "Budget Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Approved,Revised,Suplimentary';
            OptionMembers = Approved,Revised,Suplimentary;
        }
        field(50022; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'New,Pending Approval,Approved,Rejected';
            OptionMembers = New,"Pending Approval",Approved,Rejected;
        }
        field(50023; "Shortcut Dimension 3 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
            DataClassification = ToBeClassified;
            Caption = 'Sub Department Code';
        }
        field(50024; "Shortcut Dimension 4 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4));
            DataClassification = ToBeClassified;
            Caption = 'Project Code';
        }
    }

    var
        VoteheadRec: Record Voteheads;
}
