table 70038 "Procurement Plan Entry1"
{
    Caption = 'Procurement Plan Entry';
    LookupPageId = "Procurement Plan Entries";
    DrillDownPageId = "Procurement Plan Entries";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Budget Name"; Code[10])
        {
            Caption = 'Budget Name';
        }
        field(3; "G/L Account No."; Code[20])
        {
            TableRelation = "G/L Account";
            Caption = 'G/L Account No.';

            trigger OnValidate()
            begin
                IF (xRec."G/L Account No." <> '') AND (xRec."G/L Account No." <> "G/L Account No.") THEN
                  VerifyNoRelatedAnalysisViewBudgetEntries(xRec);
            end;
        }
        field(4; Date; Date)
        {
            Caption = 'Date';
            ClosingDates = true;

            trigger OnValidate()
            begin
                IF (xRec.Date <> 0D) AND (xRec.Date <> Date) THEN
                  VerifyNoRelatedAnalysisViewBudgetEntries(xRec);
            end;
        }
        field(5; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            Caption = 'Global Dimension 1 Code';
            CaptionClass = '1,1,1';

            trigger OnValidate()
            begin
                IF "Global Dimension 1 Code" = xRec."Global Dimension 1 Code" THEN
                  EXIT;
                GetGLSetup;
                ValidateDimValue(GLSetup."Global Dimension 1 Code","Global Dimension 1 Code");
                UpdateDimensionSetId(GLSetup."Global Dimension 1 Code","Global Dimension 1 Code");
            end;
        }
        field(6; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            Caption = 'Global Dimension 2 Code';
            CaptionClass = '1,1,2';

            trigger OnValidate()
            begin
                IF "Global Dimension 2 Code" = xRec."Global Dimension 2 Code" THEN
                  EXIT;
                GetGLSetup;
                ValidateDimValue(GLSetup."Global Dimension 2 Code","Global Dimension 2 Code");
                UpdateDimensionSetId(GLSetup."Global Dimension 2 Code","Global Dimension 2 Code");
            end;
        }
        field(7; Amount; Decimal)
        {
            Caption = 'Amount';
            AutoFormatType = 1;

            trigger OnValidate()
            begin
                IF (xRec.Amount <> 0) AND (xRec.Amount <> Amount) THEN
                  VerifyNoRelatedAnalysisViewBudgetEntries(xRec);
            end;
        }
        field(9; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(10; "Business Unit Code"; Code[20])
        {
            TableRelation = "Business Unit";
            Caption = 'Business Unit Code';
        }
        field(11; "User ID"; Code[50])
        {
            TableRelation = User."User Name";
            TestTableRelation = false;
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'User ID';
            Editable = false;

            trigger OnLookup()
            var
                UserMgt: Codeunit "User Management";
            begin
                BC14Compatibility.LookupUserID("User ID");
            end;
        }
        field(12; "Budget Dimension 1 Code"; Code[20])
        {
            AccessByPermission = tabledata Dimension = R;
            Caption = 'Budget Dimension 1 Code';
            CaptionClass = GetCaptionClass(1);

            trigger OnValidate()
            begin
                IF "Budget Dimension 1 Code" = xRec."Budget Dimension 1 Code" THEN
                  EXIT;
                IF GLBudgetName.Name <> "Budget Name" THEN
                  GLBudgetName.GET("Budget Name");
                ValidateDimValue(GLBudgetName."Budget Dimension 1 Code","Budget Dimension 1 Code");
                UpdateDimensionSetId(GLBudgetName."Budget Dimension 1 Code","Budget Dimension 1 Code");
            end;

            trigger OnLookup()
            begin
                "Budget Dimension 1 Code" := OnLookupDimCode(2,"Budget Dimension 1 Code");
                ValidateDimValue(GLBudgetName."Budget Dimension 1 Code","Budget Dimension 1 Code");
                UpdateDimensionSetId(GLBudgetName."Budget Dimension 1 Code","Budget Dimension 1 Code");
            end;
        }
        field(13; "Budget Dimension 2 Code"; Code[20])
        {
            AccessByPermission = tabledata Dimension = R;
            Caption = 'Budget Dimension 2 Code';
            CaptionClass = GetCaptionClass(2);

            trigger OnValidate()
            begin
                IF "Budget Dimension 2 Code" = xRec."Budget Dimension 2 Code" THEN
                  EXIT;
                IF GLBudgetName.Name <> "Budget Name" THEN
                  GLBudgetName.GET("Budget Name");
                ValidateDimValue(GLBudgetName."Budget Dimension 2 Code","Budget Dimension 2 Code");
                UpdateDimensionSetId(GLBudgetName."Budget Dimension 2 Code","Budget Dimension 2 Code");
            end;

            trigger OnLookup()
            begin
                "Budget Dimension 2 Code" := OnLookupDimCode(3,"Budget Dimension 2 Code");
                ValidateDimValue(GLBudgetName."Budget Dimension 2 Code","Budget Dimension 2 Code");
                UpdateDimensionSetId(GLBudgetName."Budget Dimension 2 Code","Budget Dimension 2 Code");
            end;
        }
        field(14; "Budget Dimension 3 Code"; Code[20])
        {
            AccessByPermission = tabledata "Dimension Combination" = R;
            Caption = 'Budget Dimension 3 Code';
            CaptionClass = GetCaptionClass(3);

            trigger OnValidate()
            begin
                IF "Budget Dimension 3 Code" = xRec."Budget Dimension 3 Code" THEN
                  EXIT;
                IF GLBudgetName.Name <> "Budget Name" THEN
                  GLBudgetName.GET("Budget Name");
                ValidateDimValue(GLBudgetName."Budget Dimension 3 Code","Budget Dimension 3 Code");
                UpdateDimensionSetId(GLBudgetName."Budget Dimension 3 Code","Budget Dimension 3 Code");
            end;

            trigger OnLookup()
            begin
                "Budget Dimension 3 Code" := OnLookupDimCode(4,"Budget Dimension 3 Code");
                ValidateDimValue(GLBudgetName."Budget Dimension 3 Code","Budget Dimension 3 Code");
                UpdateDimensionSetId(GLBudgetName."Budget Dimension 3 Code","Budget Dimension 3 Code");
            end;
        }
        field(15; "Budget Dimension 4 Code"; Code[20])
        {
            AccessByPermission = tabledata "Dimension Combination" = R;
            Caption = 'Budget Dimension 4 Code';
            CaptionClass = GetCaptionClass(4);

            trigger OnValidate()
            begin
                IF "Budget Dimension 4 Code" = xRec."Budget Dimension 4 Code" THEN
                  EXIT;
                IF GLBudgetName.Name <> "Budget Name" THEN
                  GLBudgetName.GET("Budget Name");
                ValidateDimValue(GLBudgetName."Budget Dimension 4 Code","Budget Dimension 4 Code");
                UpdateDimensionSetId(GLBudgetName."Budget Dimension 4 Code","Budget Dimension 4 Code");
            end;

            trigger OnLookup()
            begin
                "Budget Dimension 4 Code" := OnLookupDimCode(5,"Budget Dimension 4 Code");
                ValidateDimValue(GLBudgetName."Budget Dimension 4 Code","Budget Dimension 4 Code");
                UpdateDimensionSetId(GLBudgetName."Budget Dimension 4 Code","Budget Dimension 4 Code");
            end;
        }
        field(16; "Last Date Modified"; Date)
        {
            Caption = 'Last Date Modified';
            Editable = false;
        }
        field(480; "Dimension Set ID"; Integer)
        {
            TableRelation = "Dimension Set Entry";
            Caption = 'Dimension Set ID';
            Editable = false;

            trigger OnValidate()
            begin
                IF NOT DimMgt.CheckDimIDComb("Dimension Set ID") THEN
                  ERROR(DimMgt.GetDimCombErr);
            end;

            trigger OnLookup()
            begin
                ShowDimensions;
            end;
        }
        field(5701; "Job ID"; Code[10])
        {
            TableRelation = Job."No.";
            DataClassification = ToBeClassified;
        }
        field(5702; "Job Task No."; Code[10])
        {
            TableRelation = "Job Task"."Job Task No." where("Job No." = field("Job ID"));
            DataClassification = ToBeClassified;
        }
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
        field(50003; "Procurement Item"; Code[20])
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
    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Budget Name", "G/L Account No.", Date)
        {
            SumIndexFields = Amount;
        }
        key(Key3; "Budget Name", "G/L Account No.", "Business Unit Code", "Global Dimension 1 Code", "Global Dimension 2 Code", "Budget Dimension 1 Code", "Budget Dimension 2 Code", "Budget Dimension 3 Code", "Budget Dimension 4 Code", Date)
        {
            SumIndexFields = Amount;
        }
        key(Key4; "Budget Name", "G/L Account No.", Description, Date)
        {
        }
        key(Key5; "G/L Account No.", Date, "Budget Name", "Dimension Set ID")
        {
            SumIndexFields = Amount;
        }
        key(Key6; "Last Date Modified", "Budget Name")
        {
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        Text000: Label 'The dimension value %1 has not been set up for dimension %2.';
        Text001: Label '1,5,,Budget Dimension 1 Code';
        Text002: Label '1,5,,Budget Dimension 2 Code';
        Text003: Label '1,5,,Budget Dimension 3 Code';
        Text004: Label '1,5,,Budget Dimension 4 Code';
        GLBudgetName: Record "G/L Budget Name";
        GLSetup: Record "General Ledger Setup";
        DimVal: Record "Dimension Value";
        DimMgt: Codeunit DimensionManagement;
        GLSetupRetrieved: Boolean;
        bCommitment: Record "Budget Commitment";
        totalCommitments: Decimal;
        Text57021: Label 'The budget line has commited entries and thefore cannot be deleted.';
        AnalysisViewBudgetEntryExistsErr: Label 'You cannot change the amount on this G/L budget entry because one or more related analysis view budget entries exist.\\You must make the change on the related entry in the G/L Budget window.';
        VoteheadRec: Record Voteheads;

    local procedure CheckIfBlocked()
    begin
        /*IF "Budget Name" = GLBudgetName.Name THEN
          EXIT;
        IF GLBudgetName.Name <> "Budget Name" THEN
          GLBudgetName.GET("Budget Name");
        GLBudgetName.TESTFIELD(Blocked,FALSE);*/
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

    local procedure GetGLSetup()
    begin
        IF NOT GLSetupRetrieved THEN BEGIN
          GLSetup.GET;
          GLSetupRetrieved := TRUE;
        END;
    end;

    local procedure OnLookupDimCode(DimOption: Option "Global Dimension 1","Global Dimension 2","Budget Dimension 1","Budget Dimension 2","Budget Dimension 3","Budget Dimension 4"; DefaultValue: Code[20]): Code[20]
    var
        DimValue: Record "Dimension Value";
        DimValueList: Page "Dimension Value List";
    begin
        IF DimOption IN [DimOption::"Global Dimension 1",DimOption::"Global Dimension 2"] THEN
          GetGLSetup
        ELSE
          IF GLBudgetName.Name <> "Budget Name" THEN
            GLBudgetName.GET("Budget Name");
        CASE DimOption OF
          DimOption::"Global Dimension 1":
            DimValue."Dimension Code" := GLSetup."Global Dimension 1 Code";
          DimOption::"Global Dimension 2":
            DimValue."Dimension Code" := GLSetup."Global Dimension 2 Code";
          DimOption::"Budget Dimension 1":
            DimValue."Dimension Code" := GLBudgetName."Budget Dimension 1 Code";
          DimOption::"Budget Dimension 2":
            DimValue."Dimension Code" := GLBudgetName."Budget Dimension 2 Code";
          DimOption::"Budget Dimension 3":
            DimValue."Dimension Code" := GLBudgetName."Budget Dimension 3 Code";
          DimOption::"Budget Dimension 4":
            DimValue."Dimension Code" := GLBudgetName."Budget Dimension 4 Code";
        END;
        DimValue.SETRANGE("Dimension Code",DimValue."Dimension Code");
        IF DimValue.GET(DimValue."Dimension Code",DefaultValue) THEN;
        DimValueList.SETTABLEVIEW(DimValue);
        DimValueList.SETRECORD(DimValue);
        DimValueList.LOOKUPMODE := TRUE;
        IF DimValueList.RUNMODAL = ACTION::LookupOK THEN BEGIN
          DimValueList.GETRECORD(DimValue);
          EXIT(DimValue.Code);
        END;
        EXIT(DefaultValue);
    end;

    local procedure GetNextEntryNo(): Integer
    var
        GLBudgetEntry: Record "Procurement Plan Entry1";
    begin
        GLBudgetEntry.SETCURRENTKEY("Entry No.");
        IF GLBudgetEntry.FINDLAST THEN
          EXIT(GLBudgetEntry."Entry No." + 1);

        EXIT(1);
    end;

    procedure GetCaptionClass(BudgetDimType: Integer): Text[250]
    begin
        IF GETFILTER("Budget Name") <> '' THEN BEGIN
          GLBudgetName.SETFILTER(Name,GETFILTER("Budget Name"));
          IF NOT GLBudgetName.FINDFIRST THEN
            CLEAR(GLBudgetName);
        END;
        CASE BudgetDimType OF
          1:
            BEGIN
              IF GLBudgetName."Budget Dimension 1 Code" <> '' THEN
                EXIT('1,5,' + GLBudgetName."Budget Dimension 1 Code");

              EXIT(Text001);
            END;
          2:
            BEGIN
              IF GLBudgetName."Budget Dimension 2 Code" <> '' THEN
                EXIT('1,5,' + GLBudgetName."Budget Dimension 2 Code");

              EXIT(Text002);
            END;
          3:
            BEGIN
              IF GLBudgetName."Budget Dimension 3 Code" <> '' THEN
                EXIT('1,5,' + GLBudgetName."Budget Dimension 3 Code");

              EXIT(Text003);
            END;
          4:
            BEGIN
              IF GLBudgetName."Budget Dimension 4 Code" <> '' THEN
                EXIT('1,5,' + GLBudgetName."Budget Dimension 4 Code");

              EXIT(Text004);
            END;
        END;
    end;

    procedure ShowDimensions()
    var
        DimSetEntry: Record "Dimension Set Entry";
        OldDimSetID: Integer;
    begin
        OldDimSetID := "Dimension Set ID";
        "Dimension Set ID" :=
          DimMgt.EditDimensionSet(
            "Dimension Set ID",STRSUBSTNO('%1 %2 %3',"Budget Name","G/L Account No.","Entry No."));

        IF OldDimSetID = "Dimension Set ID" THEN
          EXIT;

        GetGLSetup;
        GLBudgetName.GET("Budget Name");

        "Global Dimension 1 Code" := '';
        "Global Dimension 2 Code" := '';
        "Budget Dimension 1 Code" := '';
        "Budget Dimension 2 Code" := '';
        "Budget Dimension 3 Code" := '';
        "Budget Dimension 4 Code" := '';

        IF DimSetEntry.GET("Dimension Set ID",GLSetup."Global Dimension 1 Code") THEN
          "Global Dimension 1 Code" := DimSetEntry."Dimension Value Code";
        IF DimSetEntry.GET("Dimension Set ID",GLSetup."Global Dimension 2 Code") THEN
          "Global Dimension 2 Code" := DimSetEntry."Dimension Value Code";
        IF DimSetEntry.GET("Dimension Set ID",GLBudgetName."Budget Dimension 1 Code") THEN
          "Budget Dimension 1 Code" := DimSetEntry."Dimension Value Code";
        IF DimSetEntry.GET("Dimension Set ID",GLBudgetName."Budget Dimension 2 Code") THEN
          "Budget Dimension 2 Code" := DimSetEntry."Dimension Value Code";
        IF DimSetEntry.GET("Dimension Set ID",GLBudgetName."Budget Dimension 3 Code") THEN
          "Budget Dimension 3 Code" := DimSetEntry."Dimension Value Code";
        IF DimSetEntry.GET("Dimension Set ID",GLBudgetName."Budget Dimension 4 Code") THEN
          "Budget Dimension 4 Code" := DimSetEntry."Dimension Value Code";

        OnAfterShowDimensions(Rec);
    end;

    procedure UpdateDimSet(var TempDimSetEntry: Record "Dimension Set Entry" temporary; DimCode: Code[20]; DimValueCode: Code[20])
    begin
        IF DimCode = '' THEN
          EXIT;
        IF TempDimSetEntry.GET("Dimension Set ID",DimCode) THEN
          TempDimSetEntry.DELETE;
        IF DimValueCode = '' THEN
          DimVal.INIT
        ELSE
          DimVal.GET(DimCode,DimValueCode);
        TempDimSetEntry.INIT;
        TempDimSetEntry."Dimension Set ID" := "Dimension Set ID";
        TempDimSetEntry."Dimension Code" := DimCode;
        TempDimSetEntry."Dimension Value Code" := DimValueCode;
        TempDimSetEntry."Dimension Value ID" := DimVal."Dimension Value ID";
        TempDimSetEntry.INSERT;
    end;

    local procedure UpdateDimensionSetId(DimCode: Code[20]; DimValueCode: Code[20])
    var
        TempDimSetEntry: Record "Dimension Set Entry" temporary;
    begin
        DimMgt.GetDimensionSet(TempDimSetEntry,"Dimension Set ID");
        UpdateDimSet(TempDimSetEntry,DimCode,DimValueCode);
        OnAfterUpdateDimensionSetId(TempDimSetEntry,Rec,xRec);
        "Dimension Set ID" := DimMgt.GetDimensionSetID(TempDimSetEntry);
    end;

    local procedure DeleteAnalysisViewBudgetEntries()
    var
        AnalysisViewBudgetEntry: Record "Analysis View Budget Entry";
    begin
        AnalysisViewBudgetEntry.SETRANGE("Budget Name","Budget Name");
        AnalysisViewBudgetEntry.SETRANGE("Entry No.","Entry No.");
        AnalysisViewBudgetEntry.DELETEALL;
    end;

    local procedure VerifyNoRelatedAnalysisViewBudgetEntries(GLBudgetEntry: Record "Procurement Plan Entry1")
    var
        AnalysisViewBudgetEntry: Record "Analysis View Budget Entry";
    begin
        AnalysisViewBudgetEntry.SETRANGE("Budget Name",GLBudgetEntry."Budget Name");
        AnalysisViewBudgetEntry.SETRANGE("G/L Account No.",GLBudgetEntry."G/L Account No.");
        AnalysisViewBudgetEntry.SETRANGE("Posting Date",GLBudgetEntry.Date);
        AnalysisViewBudgetEntry.SETRANGE("Business Unit Code",GLBudgetEntry."Business Unit Code");
        IF NOT AnalysisViewBudgetEntry.ISEMPTY THEN
          ERROR(AnalysisViewBudgetEntryExistsErr);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterShowDimensions(var GLBudgetEntry: Record "Procurement Plan Entry1")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateDimensionSetId(var TempDimensionSetEntry: Record "Dimension Set Entry" temporary; var GLBudgetEntry: Record "Procurement Plan Entry1"; xGLBudgetEntry: Record "Procurement Plan Entry1")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertOnAfterUpdateDimSets(var TempDimensionSetEntry: Record "Dimension Set Entry" temporary; var GLBudgetEntry: Record "Procurement Plan Entry1")
    begin
    end;

    trigger OnInsert()
    var
        TempDimSetEntry: Record "Dimension Set Entry" temporary;
    begin
        CheckIfBlocked;
        TESTFIELD(Date);
        TESTFIELD("Budget Name");
        LOCKTABLE;
        "User ID" := USERID;
        "Last Date Modified" := TODAY;
        IF "Entry No." = 0 THEN
          "Entry No." := GetNextEntryNo;

        GetGLSetup;
        DimMgt.GetDimensionSet(TempDimSetEntry,"Dimension Set ID");
        UpdateDimSet(TempDimSetEntry,GLSetup."Global Dimension 1 Code","Global Dimension 1 Code");
        UpdateDimSet(TempDimSetEntry,GLSetup."Global Dimension 2 Code","Global Dimension 2 Code");
        UpdateDimSet(TempDimSetEntry,GLBudgetName."Budget Dimension 1 Code","Budget Dimension 1 Code");
        UpdateDimSet(TempDimSetEntry,GLBudgetName."Budget Dimension 2 Code","Budget Dimension 2 Code");
        UpdateDimSet(TempDimSetEntry,GLBudgetName."Budget Dimension 3 Code","Budget Dimension 3 Code");
        UpdateDimSet(TempDimSetEntry,GLBudgetName."Budget Dimension 4 Code","Budget Dimension 4 Code");
        OnInsertOnAfterUpdateDimSets(TempDimSetEntry,Rec);
        VALIDATE("Dimension Set ID",DimMgt.GetDimensionSetID(TempDimSetEntry));

         //Budget Commitment entries added by David 25-01-2018
            bCommitment.RESET;
            bCommitment."Entry No.":="Entry No.";
            bCommitment."Account No.":="G/L Account No.";
            bCommitment."Budget Name":="Budget Name";
            VALIDATE(Amount);
            bCommitment."Budgeted Amount":=Amount;
            bCommitment."Account Name":=Description;
            bCommitment."Budget Start Date":=Date;
            bCommitment.INSERT;
    end;

    trigger OnModify()
    begin
        CheckIfBlocked;
        "User ID" := USERID;
        "Last Date Modified" := TODAY;
         bCommitment.SETRANGE(bCommitment."Account No.","G/L Account No.");
         bCommitment.SETRANGE("Entry No.","Entry No.");
            IF bCommitment.FINDSET THEN
              BEGIN
                 VALIDATE(Amount);
                 bCommitment."Budgeted Amount":=Amount;
                 bCommitment."Account Name":=Description;
                 bCommitment.MODIFY;
                END;
    end;

    trigger OnDelete()
    begin
        CheckIfBlocked;

         bCommitment.SETRANGE(bCommitment."Account No.","G/L Account No.");
         bCommitment.SETRANGE("Entry No.","Entry No.");
            IF bCommitment.FINDSET THEN
              BEGIN
              bCommitment.CALCFIELDS("Commited Amount Imprest","Commited Amount Orders","Commited Amount PRN");
              totalCommitments:=(bCommitment."Commited Amount Imprest"+bCommitment."Commited Amount Orders"+bCommitment."Commited Amount PRN");
              IF totalCommitments<>0 THEN
                  ERROR(Text57021,totalCommitments)
              ELSE
                  bCommitment.DELETE;
              END;

        DeleteAnalysisViewBudgetEntries;
    end;
}
