page 70064 "Procurement Plan Entries"
{
    Caption = 'Procurement Plan Entries';
    ApplicationArea = Suite;
    SourceTable = "Procurement Plan Entry1";
    DelayedInsert = true;
    DataCaptionFields = "G/L Account No.", "Budget Name";
    PageType = List;
    UsageCategory = History;
    AdditionalSearchTerms = 'general ledger budget entries';

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Budget Name"; "Budget Name")
                {
                    ToolTip = 'Specifies the name of the G/L budget that the entry belongs to.';
                    ApplicationArea = Suite;
                    Editable = false;
                }
                field(Date; Date)
                {
                    ToolTip = 'Specifies the date of the budget entry.';
                    ApplicationArea = Suite;
                }
                field("G/L Account No."; "G/L Account No.")
                {
                    ToolTip = 'Specifies the number of the G/L account that the budget entry applies to, or, the account on the line where the budget figure has been entered.';
                    ApplicationArea = Suite;
                }
                field(Description; Description)
                {
                    ToolTip = 'Specifies a description of the budget figure.';
                    ApplicationArea = Suite;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    ToolTip = 'Specifies the code for the global dimension that is linked to the record or entry for analysis purposes. Two global dimensions, typically for the company''s most important activities, are available on all cards, documents, reports, and lists.';
                    ApplicationArea = Dimensions;
                    Visible = GlobalDimension1CodeVisible;
                    Enabled = GlobalDimension1CodeEnable;
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    ToolTip = 'Specifies the code for the global dimension that is linked to the record or entry for analysis purposes. Two global dimensions, typically for the company''s most important activities, are available on all cards, documents, reports, and lists.';
                    ApplicationArea = Dimensions;
                    Visible = GlobalDimension2CodeVisible;
                    Enabled = GlobalDimension2CodeEnable;
                }
                field("Budget Dimension 1 Code"; "Budget Dimension 1 Code")
                {
                    ToolTip = 'Specifies the dimension value code for the Budget Dimension 1 Code the budget entry is linked to.';
                    ApplicationArea = Dimensions;
                    Visible = BudgetDimension1CodeVisible;
                    Enabled = BudgetDimension1CodeEnable;
                }
                field("Budget Dimension 2 Code"; "Budget Dimension 2 Code")
                {
                    ToolTip = 'Specifies the dimension value code for the Budget Dimension 2 Code the budget entry is linked to.';
                    ApplicationArea = Dimensions;
                    Visible = BudgetDimension2CodeVisible;
                    Enabled = BudgetDimension2CodeEnable;
                }
                field("Budget Dimension 3 Code"; "Budget Dimension 3 Code")
                {
                    ToolTip = 'Specifies the dimension value code for the Budget Dimension 3 Code the budget entry is linked to.';
                    ApplicationArea = Dimensions;
                    Visible = BudgetDimension3CodeVisible;
                    Enabled = BudgetDimension3CodeEnable;
                }
                field("Budget Dimension 4 Code"; "Budget Dimension 4 Code")
                {
                    ToolTip = 'Specifies the dimension value code for the Budget Dimension 4 Code the budget entry is linked to.';
                    ApplicationArea = Dimensions;
                    Visible = BudgetDimension4CodeVisible;
                    Enabled = BudgetDimension4CodeEnable;
                }
                field("Business Unit Code"; "Business Unit Code")
                {
                    ToolTip = 'Specifies the code for the business unit that the budget entry is linked to.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field(Amount; Amount)
                {
                    ToolTip = 'Specifies the amount of the budget entry.';
                    ApplicationArea = Suite;
                }
                field("Budget Type"; "Budget Type")
                {
                }
                field("Entry No."; "Entry No.")
                {
                    ToolTip = 'Specifies the number of the entry, as assigned from the specified number series when the entry was created.';
                    ApplicationArea = Suite;
                    Editable = false;
                }
                field("Dimension Set ID"; "Dimension Set ID")
                {
                    ToolTip = 'Specifies a reference to a combination of dimension values. The actual values are stored in the Dimension Set Entry table.';
                    ApplicationArea = Dimensions;
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action23)
            {
                Caption = 'Ent&ry';
                Image = Entry;
                action(Action24)
                {
                    AccessByPermission = tabledata Dimension = R;
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Dimensions;
                    Image = Dimensions;

                    trigger OnAction()
                    begin
                        ShowDimensions;
                        CurrPage.SAVERECORD;
                    end;
                }
                action(SetDimensionFilter)
                {
                    Ellipsis = true;
                    Caption = 'Set Dimension Filter';
                    ToolTip = 'Limit the entries according to the dimension filters that you specify. NOTE: If you use a high number of dimension combinations, this function may not work and can result in a message that the SQL server only supports a maximum of 2100 parameters.';
                    ApplicationArea = Dimensions;
                    Image = Filter;

                    trigger OnAction()
                    begin
                        SETFILTER("Dimension Set ID",DimensionSetIDFilter.LookupFilter);
                    end;
                }
            }
        }
    }

    var
        GLSetup: Record "General Ledger Setup";
        GLBudgetName: Record "Procurement Header";
        DimensionSetIDFilter: Page "Dimension Set ID Filter";
        LowestModifiedEntryNo: Integer;
        GlobalDimension1CodeVisible: Boolean;
        GlobalDimension2CodeVisible: Boolean;
        BudgetDimension1CodeVisible: Boolean;
        BudgetDimension2CodeVisible: Boolean;
        BudgetDimension3CodeVisible: Boolean;
        BudgetDimension4CodeVisible: Boolean;
        GlobalDimension1CodeEnable: Boolean;
        GlobalDimension2CodeEnable: Boolean;
        BudgetDimension1CodeEnable: Boolean;
        BudgetDimension2CodeEnable: Boolean;
        BudgetDimension3CodeEnable: Boolean;
        BudgetDimension4CodeEnable: Boolean;
        IsEditable: Boolean;

    local procedure GetFirstGLAcc(GLAccFilter: Text[250]): Code[20]
    var
        GLAcc: Record "G/L Account";
    begin
        WITH GLAcc DO BEGIN
          SETFILTER("No.",GLAccFilter);
          IF FINDFIRST THEN
            EXIT("No.");

          EXIT('');
        END;
    end;

    local procedure GetFirstDate(DateFilter: Text[250]): Date
    var
        Period: Record Date;
    begin
        IF DateFilter = '' THEN
          EXIT(0D);
        WITH Period DO BEGIN
          SETRANGE("Period Type","Period Type"::Date);
          SETFILTER("Period Start",DateFilter);
          IF FINDFIRST THEN
            EXIT("Period Start");

          EXIT(0D);
        END;
    end;

    local procedure GetFirstDimValue(DimCode: Code[20]; DimValFilter: Text[250]): Code[20]
    var
        DimVal: Record "Dimension Value";
    begin
        IF (DimCode = '') OR (DimValFilter = '') THEN
          EXIT('');
        WITH DimVal DO BEGIN
          SETRANGE("Dimension Code",DimCode);
          SETFILTER(Code,DimValFilter);
          IF FINDFIRST THEN
            EXIT(Code);

          EXIT('');
        END;
    end;

    local procedure GetFirstBusUnit(BusUnitFilter: Text[250]): Code[20]
    var
        BusUnit: Record "Business Unit";
    begin
        WITH BusUnit DO BEGIN
          SETFILTER(Code,BusUnitFilter);
          IF FINDFIRST THEN
            EXIT(Code);

          EXIT('');
        END;
    end;

    procedure SetEditable(NewIsEditable: Boolean)
    begin
        IsEditable := NewIsEditable;
    end;

    trigger OnInit()
    begin
        BudgetDimension4CodeEnable := TRUE;
        BudgetDimension3CodeEnable := TRUE;
        BudgetDimension2CodeEnable := TRUE;
        BudgetDimension1CodeEnable := TRUE;
        GlobalDimension2CodeEnable := TRUE;
        GlobalDimension1CodeEnable := TRUE;
        BudgetDimension4CodeVisible := TRUE;
        BudgetDimension3CodeVisible := TRUE;
        BudgetDimension2CodeVisible := TRUE;
        BudgetDimension1CodeVisible := TRUE;
        GlobalDimension2CodeVisible := TRUE;
        GlobalDimension1CodeVisible := TRUE;
        LowestModifiedEntryNo := 2147483647;
    end;

    trigger OnOpenPage()
    var
        GLBudgetName: Record "Procurement Header";
    begin
        IF GETFILTER("Budget Name") = '' THEN
          GLBudgetName.INIT
        ELSE BEGIN
          COPYFILTER("Budget Name",GLBudgetName.No);
          GLBudgetName.FINDFIRST;
        END;
        CurrPage.EDITABLE := NOT  IsEditable;
        GLSetup.GET;
        GlobalDimension1CodeEnable := GLSetup."Global Dimension 1 Code" <> '';
        GlobalDimension2CodeEnable := GLSetup."Global Dimension 2 Code" <> '';
        /*BudgetDimension1CodeEnable := GLBudgetName."Budget Dimension 1 Code" <> '';
        BudgetDimension2CodeEnable := GLBudgetName."Budget Dimension 2 Code" <> '';
        BudgetDimension3CodeEnable := GLBudgetName."Budget Dimension 3 Code" <> '';
        BudgetDimension4CodeEnable := GLBudgetName."Budget Dimension 4 Code" <> '';
        GlobalDimension1CodeVisible := GLSetup."Global Dimension 1 Code" <> '';
        GlobalDimension2CodeVisible := GLSetup."Global Dimension 2 Code" <> '';
        BudgetDimension1CodeVisible := GLBudgetName."Budget Dimension 1 Code" <> '';
        BudgetDimension2CodeVisible := GLBudgetName."Budget Dimension 2 Code" <> '';
        BudgetDimension3CodeVisible := GLBudgetName."Budget Dimension 3 Code" <> '';
        BudgetDimension4CodeVisible := GLBudgetName."Budget Dimension 4 Code" <> '';*/
    end;

    trigger OnClosePage()
    var
        UpdateAnalysisView: Codeunit "Update Analysis View";
    begin
        IF LowestModifiedEntryNo < 2147483647 THEN
          UpdateAnalysisView.SetLastBudgetEntryNo(LowestModifiedEntryNo - 1);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        IF GETFILTER("Budget Name") <> '' THEN
          "Budget Name" := GETRANGEMIN("Budget Name");
        IF GLBudgetName.No <> "Budget Name" THEN
          GLBudgetName.GET("Budget Name");
        IF GETFILTER("G/L Account No.") <> '' THEN
          "G/L Account No." := GetFirstGLAcc(GETFILTER("G/L Account No."));
        Date := GetFirstDate(GETFILTER(Date));
        "User ID" := USERID;

        IF GETFILTER("Global Dimension 1 Code") <> '' THEN
          "Global Dimension 1 Code" :=
            GetFirstDimValue(GLSetup."Global Dimension 1 Code",GETFILTER("Global Dimension 1 Code"));

        IF GETFILTER("Global Dimension 2 Code") <> '' THEN
          "Global Dimension 2 Code" :=
            GetFirstDimValue(GLSetup."Global Dimension 2 Code",GETFILTER("Global Dimension 2 Code"));
            /*
        IF GETFILTER("Budget Dimension 1 Code") <> '' THEN
          "Budget Dimension 1 Code" :=
            GetFirstDimValue(GLBudgetName."Budget Dimension 1 Code",GETFILTER("Budget Dimension 1 Code"));

        IF GETFILTER("Budget Dimension 2 Code") <> '' THEN
          "Budget Dimension 2 Code" :=
            GetFirstDimValue(GLBudgetName."Budget Dimension 2 Code",GETFILTER("Budget Dimension 2 Code"));

        IF GETFILTER("Budget Dimension 3 Code") <> '' THEN
          "Budget Dimension 3 Code" :=
            GetFirstDimValue(GLBudgetName."Budget Dimension 3 Code",GETFILTER("Budget Dimension 3 Code"));

        IF GETFILTER("Budget Dimension 4 Code") <> '' THEN
          "Budget Dimension 4 Code" :=
            GetFirstDimValue(GLBudgetName."Budget Dimension 4 Code",GETFILTER("Budget Dimension 4 Code"));
            */
        IF GETFILTER("Business Unit Code") <> '' THEN
          "Business Unit Code" := GetFirstBusUnit(GETFILTER("Business Unit Code"));
    end;

    trigger OnModifyRecord(): Boolean
    begin
        IF "Entry No." < LowestModifiedEntryNo THEN
          LowestModifiedEntryNo := "Entry No.";
        EXIT(TRUE);
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        IF "Entry No." < LowestModifiedEntryNo THEN
          LowestModifiedEntryNo := "Entry No.";
        EXIT(IsEditable);
    end;
}
