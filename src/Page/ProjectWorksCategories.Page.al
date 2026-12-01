page 75099 "Project Works Categories"
{
    Caption = 'Project Works Categories';
    ApplicationArea = Basic, Suite;
    InsertAllowed = false;
    SourceTable = "Works Category";
    SourceTableView = sorting("Presentation Order");
    PageType = List;
    UsageCategory = Administration;
    CardPageId = "Item Category Card";
    RefreshOnActivate = true;
    ShowFilter = false;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                IndentationColumn = Indentation;
                IndentationControls = ControlCode;
                ShowAsTree = true;
                field(Code; Code)
                {
                    ToolTip = 'Specifies the code for the item category.';
                    ApplicationArea = Basic, Suite;
                    StyleExpr = StyleTxt;

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE(FALSE);
                        CurrPage.ItemAttributesFactbox.PAGE.LoadCategoryAttributesData(Code);
                    end;
                }
                field(Description; Description)
                {
                    ToolTip = 'Specifies a description of the item category.';
                    ApplicationArea = Basic, Suite;
                }
            }
        }
        area(FactBoxes)
        {
            part(ItemAttributesFactbox; "Item Attributes Factbox")
            {
                Caption = 'Attributes';
                ApplicationArea = Basic, Suite;
            }
        }
    }

    actions
    {
        area(Creation)
        {
        }
    }

    var
        StyleTxt: Text;

    procedure GetSelectionFilter(): Text
    var
        ItemCategory: Record "Works Category";
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        CurrPage.SETSELECTIONFILTER(ItemCategory);
        //EXIT(SelectionFilterManagement.GetSelectionFilterForWorksCategory(ItemCategory));
    end;

    procedure SetSelection(var ItemCategory: Record "Works Category")
    begin
        CurrPage.SETSELECTIONFILTER(ItemCategory);
    end;

    trigger OnOpenPage()
    var
        ItemCategoryManagement: Codeunit "Item Category Management";
    begin
        ItemCategoryManagement.UpdatePresentationOrder;
    end;

    trigger OnAfterGetRecord()
    begin
        StyleTxt := GetStyleText;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        StyleTxt := GetStyleText;
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        StyleTxt := GetStyleText;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        StyleTxt := GetStyleText;
        CurrPage.ItemAttributesFactbox.PAGE.LoadCategoryAttributesData(Code);
    end;
}
