page 80018 "Department List"
{
    Editable = false;
    Caption = 'Department List';
    ApplicationArea = Location;
    SourceTable = "Responsibility Center";
    SourceTableView = where("Operating Unit Type" = const(Department), "Research Center?" = const(false));
    PageType = List;
    UsageCategory = Lists;
    AdditionalSearchTerms = 'department,office,location,site';
    CardPageId = "Department Card";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field(Code; Code)
                {
                    ToolTip = 'Specifies the responsibility center list code.';
                    ApplicationArea = Location;
                }
                field(Name; Name)
                {
                    ToolTip = 'Specifies the name.';
                    ApplicationArea = Location;
                }
                field("Location Code"; "Location Code")
                {
                    ToolTip = 'Specifies the location of the responsibility center.';
                    ApplicationArea = Location;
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
            group(Action15)
            {
                Caption = '&Resp. Ctr.';
                Image = Dimensions;
                group(Action6)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    action(Action7)
                    {
                        RunObject = page "Default Dimensions";
                        ShortcutKey = 'Shift+Ctrl+D';
                        Caption = 'Dimensions-Single';
                        ToolTip = 'View or edit the single set of dimensions that are set up for the selected record.';
                        ApplicationArea = Dimensions;
                        RunPageLink = "Table ID" = const(5714), "No." = field(Code);
                        Image = Dimensions;
                    }
                    action(Action8)
                    {
                        AccessByPermission = tabledata Dimension = R;
                        Caption = 'Dimensions-&Multiple';
                        ToolTip = 'View or edit dimensions for a group of records. You can assign dimension codes to transactions to distribute costs and analyze historical information.';
                        ApplicationArea = Dimensions;
                        Image = DimensionSets;

                        trigger OnAction()
                        var
                            RespCenter: Record "Responsibility Center";
                            DefaultDimMultiple: Page "Default Dimensions-Multiple";
                        begin
                            CurrPage.SETSELECTIONFILTER(RespCenter);
                            DefaultDimMultiple.SetMultiRecord(RespCenter,FIELDNO(Code));
                            DefaultDimMultiple.RUNMODAL;
                        end;
                    }
                }
            }
        }
    }

    procedure GetSelectionFilter(): Text
    var
        ResponsibilityCenter: Record "Responsibility Center";
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        CurrPage.SETSELECTIONFILTER(ResponsibilityCenter);
        EXIT(SelectionFilterManagement.GetSelectionFilterForResponsibilityCenter(ResponsibilityCenter));
    end;
}
