page 75002 "Procurement Officer Card"
{
    Caption = 'Salesperson/Purchaser Card';
    SourceTable = "Salesperson/Purchaser";
    PageType = Card;
    PromotedActionCategories = 'New,Process,Report,Navigate,Salesperson';

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                field(Code; Code)
                {
                    ToolTip = 'Specifies a code for the salesperson or purchaser.';
                    ApplicationArea = All;
                }
                field("Employee No"; "Employee No")
                {
                }
                field(Name; Name)
                {
                    ToolTip = 'Specifies the name of the salesperson or purchaser.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Job Title"; "Job Title")
                {
                    ToolTip = 'Specifies the salesperson''s job title.';
                    ApplicationArea = RelationshipMgmt;
                    Editable = false;
                }
                field("Directorate Code"; "Directorate Code")
                {
                    Editable = false;
                }
                field("Department Code"; "Department Code")
                {
                    Editable = false;
                }
                field(Division; Division)
                {
                    Editable = false;
                }
                field(Region; Region)
                {
                    Editable = false;
                }
                field("Employee Status"; "Employee Status")
                {
                    Editable = false;
                }
                field("Phone No."; "Phone No.")
                {
                    ToolTip = 'Specifies the salesperson''s telephone number.';
                    ApplicationArea = RelationshipMgmt;
                    Editable = false;
                }
                field("E-Mail"; "E-Mail")
                {
                    ExtendedDatatype = EMail;
                    ToolTip = 'Specifies the salesperson''s email address.';
                    ApplicationArea = RelationshipMgmt;
                    Editable = false;
                }
            }
            group(Control1905885101)
            {
                Caption = 'Invoicing';
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    ToolTip = 'Specifies the code for the global dimension that is linked to the record or entry for analysis purposes. Two global dimensions, typically for the company''s most important activities, are available on all cards, documents, reports, and lists.';
                    ApplicationArea = Dimensions;
                    Editable = false;
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    ToolTip = 'Specifies the code for the global dimension that is linked to the record or entry for analysis purposes. Two global dimensions, typically for the company''s most important activities, are available on all cards, documents, reports, and lists.';
                    ApplicationArea = Dimensions;
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control3; "Salesperson/Purchaser Picture")
            {
                SubPageLink = Code = field(Code);
                ApplicationArea = Basic, Suite;
            }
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
            group(Action19)
            {
                Caption = '&Salesperson';
                Image = SalesPerson;
                action("Assigned RFIs")
                {
                    RunObject = page "Request For Information";
                    RunPageLink = "Assigned Procurement Officer" = field(Code);
                    Promoted = true;
                    Image = Info;
                    PromotedCategory = Category4;
                }
                action("Assigned Invitation For Supply")
                {
                    RunObject = page "Draft Invitation For Supply";
                    RunPageLink = "Assigned Procurement Officer" = field(Code);
                    Promoted = true;
                    Image = InwardEntry;
                    PromotedCategory = Category4;
                }
                action("Assigned Quotes")
                {
                    RunObject = page "Purchase Quotes";
                    RunPageLink = "Purchaser Code" = field(Code);
                    Promoted = true;
                    Image = Quote;
                    PromotedCategory = Category4;
                }
                action("Assigned Purchase Orders")
                {
                    RunObject = page "Purchase Order List";
                    RunPageLink = "Purchaser Code" = field(Code);
                    Promoted = true;
                    Image = Order;
                    PromotedCategory = Category4;
                }
                action("Assigned Purchase Agreements")
                {
                    RunObject = page "Blanket Purchase Orders";
                    RunPageLink = "Purchaser Code" = field(Code);
                    Promoted = true;
                    Image = BlanketOrder;
                    PromotedCategory = Category4;
                }
                action(Action23)
                {
                    RunObject = page "Default Dimensions";
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Dimensions;
                    RunPageLink = "Table ID" = const(13), "No." = field(Code);
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Dimensions;
                    PromotedCategory = Category5;
                }
                action(Action21)
                {
                    RunObject = page "Salesperson Statistics";
                    ShortcutKey = 'F7';
                    Caption = 'Statistics';
                    ToolTip = 'View statistical information, such as the value of posted entries, for the record.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageLink = Code = field(Code);
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Statistics;
                    PromotedCategory = Category5;
                }
            }
        }
    }

    var
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
        CRMIntegrationEnabled: Boolean;
        CRMIsCoupledToRecord: Boolean;

    trigger OnOpenPage()
    begin
        CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Role Type":="Role Type"::"Procurement Officer";
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        IF xRec.Code = '' THEN
          RESET;
    end;

    trigger OnAfterGetCurrRecord()
    var
        CRMCouplingManagement: Codeunit "CRM Coupling Management";
    begin
        IF CRMIntegrationEnabled THEN BEGIN
          CRMIsCoupledToRecord := CRMCouplingManagement.IsRecordCoupledToCRM(RECORDID);
          IF Code <> xRec.Code THEN
            CRMIntegrationManagement.SendResultNotification(Rec);
        END;
    end;
}
