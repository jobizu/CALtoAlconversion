table 70101 "Procurement Plan Entry"
{
    Caption = 'Procurement Plan Entry';
    LookupPageId = "Procurement Plan Entry";
    DrillDownPageId = "Procurement Plan Entry";

    fields
    {
        field(1; "Procurement Plan ID"; Code[20])
        {
            TableRelation = "Procurement Plan".Code;
            Caption = 'Procurement Plan ID';
        }
        field(2; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
        }
        field(3; "Planning Category"; Code[50])
        {
            TableRelation = "Procurement Category".Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                ProcurementCategories.RESET;
                ProcurementCategories.SETRANGE(Code,"Planning Category");
                IF ProcurementCategories.FINDSET THEN BEGIN
                  "Procurement Type":=ProcurementCategories."Procurement Type";
                  Description:=ProcurementCategories.Description;
                  //"Funding Source ID":=ProcurementCategories.
                  Region:=ProcurementCategories."Applicable Location";
                  END;
            end;
        }
        field(4; "Work Plan Project ID"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(5; Description; Text[250])
        {
            Caption = 'Description';
        }
        field(6; "Procurement Type"; Code[20])
        {
            TableRelation = "Procurement Types".Code;
            Caption = 'Procurement Type';

            trigger OnValidate()
            begin
                IF "Procurement Type"='GOODS' THEN
                  "Requisition Product Group":="Requisition Product Group"::Goods;
                IF "Procurement Type"='SERVICES' THEN
                  "Requisition Product Group":="Requisition Product Group"::Services;
                IF "Procurement Type"='WORKS' THEN
                  "Requisition Product Group":="Requisition Product Group"::Works;
                IF "Procurement Type"='ASSETS' THEN
                  "Requisition Product Group":="Requisition Product Group"::Assets;
            end;
        }
        field(7; "Solicitation Type"; Code[50])
        {
            TableRelation = "Solicitation Type".Code;
            DataClassification = ToBeClassified;
        }
        field(8; "Procurement Method"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Open Tender,RFQ,RFP,Two-Stage Tender,Design Competition Tender,Restricted Tender,Direct Procurement,Low Value Procurement,Force Account,Framework Agreement,Reverse Auction';
            OptionMembers = " ","Open Tender",RFQ,RFP,"Two-Stage Tender","Design Competition Tender","Restricted Tender","Direct Procurement","Low Value Procurement","Force Account","Framework Agreement","Reverse Auction";
        }
        field(9; "Preference/Reservation Code"; Code[30])
        {
            TableRelation = "Special Vendor Category".Code;
            DataClassification = ToBeClassified;
        }
        field(10; "Funding Source ID"; Code[50])
        {
            TableRelation = "Funding Source".Code;
            DataClassification = ToBeClassified;
        }
        field(11; "Planning Date"; Date)
        {
            Caption = 'Date';
            ClosingDates = true;
        }
        field(12; Quantity; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Line Budget Cost":=Quantity*"Unit Cost";
            end;
        }
        field(13; "Unit Cost"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                VALIDATE(Quantity);
            end;
        }
        field(14; "Line Budget Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(15; Region; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Region));
            DataClassification = ToBeClassified;
        }
        field(16; Directorate; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Directorate));
            DataClassification = ToBeClassified;
        }
        field(17; Department; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Department), "Direct Reports To" = field(Directorate));
            DataClassification = ToBeClassified;
        }
        field(18; Constituency; Code[30])
        {
            TableRelation = Constituency.Code;
            DataClassification = ToBeClassified;
        }
        field(19; "Road No."; Code[20])
        {
            TableRelation = "Road Inventory"."Road Code";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                /*IF Roadinv.GET("Road No.") THEN
                  "Road Name":=Roadinv."Link Name";*/
            end;
        }
        field(20; "Road Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            Caption = 'Global Dimension 1 Code';
            CaptionClass = '1,1,1';

            trigger OnValidate()
            begin

                GetGLSetup;
                ValidateDimValue(GLSetup."Global Dimension 1 Code","Global Dimension 1 Code");
                UpdateDimensionSetId(GLSetup."Global Dimension 1 Code","Global Dimension 1 Code");
            end;
        }
        field(22; "Global Dimension 2 Code"; Code[20])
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
        field(23; "Procurement Start Date"; Date)
        {
            Caption = 'Procurement Start Date';
            AutoFormatType = 1;
        }
        field(24; "Procurement End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(26; "Procurement Duration (Days)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(27; "Business Unit Code"; Code[20])
        {
            TableRelation = "Business Unit";
            Caption = 'Business Unit Code';
        }
        field(28; "User ID"; Code[50])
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
        field(29; "Last Date Modified"; Date)
        {
            Caption = 'Last Date Modified';
            Editable = false;
        }
        field(30; "Workplan Task No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(31; "Project_Combined Proc Budget"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'This is a lookup field that is populated from the Job Table (Job.Combine Procurement Budget). When the Project has combined procurement budget, the system shall not allow for specification of the Task Nos. If the Project does not combine the procurement budget i.e. Procurement planning is done per Task No, then the PP Entries must be mapped to a Task No.';
        }
        field(33; "Requisition Product Group"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Goods,Services,Works,Assets';
            OptionMembers = Goods,Services,Works,Assets;
            Description = 'New field used to categorize the Items further into Goods, Works, Services and Assets. NB: In most organizations, the Works, Services and Assets shall be setup under TYPE:SERVICE';
        }
        field(34; "Procurement Use"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Standard (Internal Use),Project-Specific Use';
            OptionMembers = "Standard (Internal Use)","Project-Specific Use";
        }
        field(35; "Total PRN Commitments"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line".Amount where("Document Type" = const("Purchase Requisition"), Status = const(Released), Comment = const('No'), "Procurement Plan ID" = field("Procurement Plan ID"), "Procurement Plan Entry No" = field("Entry No.")));
        }
        field(36; "Total Contract Commitments"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line".Amount where("Document Type" = const("Blanket Order"), Status = const(Released), "Procurement Plan ID" = field("Procurement Plan ID"), "Procurement Plan Entry No" = field("Entry No.")));
        }
        field(37; "Total PO Commitments"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line".Amount where("Document Type" = const("Order"), Status = const(Released), "Procurement Plan ID" = field("Procurement Plan ID"), "Procurement Plan Entry No" = field("Entry No.")));
        }
        field(38; "Total Purchase Commitments"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line".Amount where("Document Type" = filter("Purchase Requisition" | "Order" | "Blanket Order"), Status = const(Released), "Procurement Plan ID" = field("Procurement Plan ID"), "Procurement Plan Entry No" = field("Entry No.")));
        }
        field(39; "Total Purchase Invoices"; Decimal)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field70015'
            // CalcFormula = sum("Purch. Inv. Line".Amount where(Field70015 = field(Department), Field70016 = field(Directorate)));
        }
        field(40; "Total Purchase Credit Memos"; Decimal)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field70015'
            // CalcFormula = sum("Purch. Cr. Memo Line".Amount where(Field70015 = field("Procurement Plan ID"), Field70016 = field("Entry No.")));
        }
        field(41; "Total Actual Costs"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(42; "Available Procurement Budget"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(43; "Invitation Notice Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Single  Stage Tender,Two Stage Tender,RFQ,Low Value Procurement';
            OptionMembers = " ","Single  Stage Tender","Two Stage Tender",RFQ,"Low Value Procurement";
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
        field(5701; "Budget Control Job No"; Code[20])
        {
            TableRelation = Job."No.";
            DataClassification = ToBeClassified;
        }
        field(5702; "Budget Control Job Task No."; Code[20])
        {
            TableRelation = "Job Task"."Job Task No." where("Job No." = field("Budget Control Job No"));
            DataClassification = ToBeClassified;
        }
        field(50002; "Transferred from Item Budget"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'Added';
        }
        field(50022; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'New,Pending Approval,Approved,Rejected';
            OptionMembers = New,"Pending Approval",Approved,Rejected;
        }
        field(50023; "Start Chainage(Km)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50024; "End Chainage(Km)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50025; "Section Length(Km)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50026; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Procurement Plan ID", "Entry No.")
        {
            Clustered = true;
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
        ProcurementCategories: Record "Procurement Category";
        Roads: Record "Fixed Asset";
        ProcurementLines: Record "Procurement Plan Lines";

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
        /*IF DimOption IN [DimOption::"Global Dimension 1",DimOption::"Global Dimension 2"] THEN
          GetGLSetup
        ELSE
          IF GLBudgetName.Procurement Plan ID <> "Entry No." THEN
            GLBudgetName.GET("Entry No.");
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
        */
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
        IF GETFILTER("Entry No.") <> '' THEN BEGIN
          GLBudgetName.SETFILTER(Name,GETFILTER("Entry No."));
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
            "Dimension Set ID",STRSUBSTNO('%1 %2 %3',"Entry No.","Planning Category","Procurement Plan ID"));

        IF OldDimSetID = "Dimension Set ID" THEN
          EXIT;

        GetGLSetup;
        GLBudgetName.GET("Entry No.");
        /*
        Description := '';
        "Procurement Type" := '';
        Quantity := '';
        "Unit Cost" := '';
        "Line Budget Cost" := '';
        Region := '';*/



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
        /*AnalysisViewBudgetEntry.SETRANGE("Budget Name","Entry No.");
        AnalysisViewBudgetEntry.SETRANGE("Entry No.","Procurement Plan ID");
        AnalysisViewBudgetEntry.DELETEALL;*/
    end;

    local procedure VerifyNoRelatedAnalysisViewBudgetEntries(GLBudgetEntry: Record "Procurement Plan Entry")
    var
        AnalysisViewBudgetEntry: Record "Analysis View Budget Entry";
    begin
        /*AnalysisViewBudgetEntry.SETRANGE("Budget Name",GLBudgetEntry."Entry No.");
        AnalysisViewBudgetEntry.SETRANGE("G/L Account No.",GLBudgetEntry."Planning Category");
        AnalysisViewBudgetEntry.SETRANGE("Posting Date",GLBudgetEntry."Work Plan Project ID");
        AnalysisViewBudgetEntry.SETRANGE("Business Unit Code",GLBudgetEntry."Funding Source ID");
        IF NOT AnalysisViewBudgetEntry.ISEMPTY THEN
          ERROR(AnalysisViewBudgetEntryExistsErr);
          */
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterShowDimensions(var GLBudgetEntry: Record "Procurement Plan Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateDimensionSetId(var TempDimensionSetEntry: Record "Dimension Set Entry" temporary; var GLBudgetEntry: Record "Procurement Plan Entry"; xGLBudgetEntry: Record "Procurement Plan Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertOnAfterUpdateDimSets(var TempDimensionSetEntry: Record "Dimension Set Entry" temporary; var GLBudgetEntry: Record "Procurement Plan Entry")
    begin
    end;

    trigger OnInsert()
    var
        TempDimSetEntry: Record "Dimension Set Entry" temporary;
    begin
        CheckIfBlocked;
        //TESTFIELD("Work Plan Project ID");
        //TESTFIELD("Entry No.");
        LOCKTABLE;
        "User ID" := USERID;


        /*
        GetGLSetup;
        DimMgt.GetDimensionSet(TempDimSetEntry,"Dimension Set ID");
        UpdateDimSet(TempDimSetEntry,GLSetup."Global Dimension 1 Code",Description);
        UpdateDimSet(TempDimSetEntry,GLSetup."Global Dimension 2 Code","Procurement Type");
        OnInsertOnAfterUpdateDimSets(TempDimSetEntry,Rec);
        VALIDATE("Dimension Set ID",DimMgt.GetDimensionSetID(TempDimSetEntry));*/

         //Budget Commitment entries added by David 25-01-2018
            /*bCommitment.RESET;
            bCommitment."Entry No.":="Entry No.";
            bCommitment."Account No.":="G/L Account No.";
            bCommitment."Budget Name":="Budget Name";
            VALIDATE(Amount);
            bCommitment."Budgeted Amount":=Amount;
            bCommitment."Account Name":=Description;
            bCommitment."Budget Start Date":=Date;
            bCommitment.INSERT;*/
    end;

    trigger OnModify()
    begin
        CheckIfBlocked;
        "User ID" := USERID;

         /*bCommitment.SETRANGE(bCommitment."Account No.","G/L Account No.");
         bCommitment.SETRANGE("Entry No.","Entry No.");
            IF bCommitment.FINDSET THEN
              BEGIN
                 VALIDATE(Amount);
                 bCommitment."Budgeted Amount":=Amount;
                 bCommitment."Account Name":=Description;
                 bCommitment.MODIFY;
                END;
                */
    end;

    trigger OnDelete()
    begin
        CheckIfBlocked;

        /* bCommitment.SETRANGE(bCommitment."Account No.","G/L Account No.");
         bCommitment.SETRANGE("Entry No.","Entry No.");
            IF bCommitment.FINDSET THEN
              BEGIN
              bCommitment.CALCFIELDS("Commited Amount Imprest","Commited Amount Orders","Commited Amount PRN");
              totalCommitments:=(bCommitment."Commited Amount Imprest"+bCommitment."Commited Amount Orders"+bCommitment."Commited Amount PRN");
              IF totalCommitments<>0 THEN
                  ERROR(Text57021,totalCommitments)
              ELSE
                  bCommitment.DELETE;
              END;*/

        DeleteAnalysisViewBudgetEntries;
    end;
}
