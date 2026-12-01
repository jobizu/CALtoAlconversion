page 75001 "Procurement Officers"
{
    Editable = false;
    Caption = 'Procurement Officers';
    ApplicationArea = Basic, Suite;
    SourceTable = "Salesperson/Purchaser";
    SourceTableView = where("Role Type" = const("Procurement Officer"));
    PageType = List;
    UsageCategory = Lists;
    AdditionalSearchTerms = 'sales representative';
    CardPageId = "Procurement Officer Card";
    PromotedActionCategories = 'New,Process,Report,Salesperson';

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field(Code; Code)
                {
                    ToolTip = 'Specifies the code of the record.';
                    ApplicationArea = All;
                }
                field("Employee No"; "Employee No")
                {
                }
                field(Name; Name)
                {
                    ToolTip = 'Specifies the name of the record.';
                    ApplicationArea = Suite, RelationshipMgmt;
                }
                field("Job Title"; "Job Title")
                {
                }
                field("Phone No."; "Phone No.")
                {
                    ToolTip = 'Specifies the salesperson''s or purchaser''s telephone number.';
                    ApplicationArea = Suite, RelationshipMgmt;
                }
                field("E-Mail"; "E-Mail")
                {
                }
                field("Directorate Code"; "Directorate Code")
                {
                }
                field("Department Code"; "Department Code")
                {
                }
                field(Region; Region)
                {
                }
                field("Role Type"; "Role Type")
                {
                }
                field("Employee Status"; "Employee Status")
                {
                }
                field(Blocked; Blocked)
                {
                }
                field("Privacy Blocked"; "Privacy Blocked")
                {
                    ToolTip = 'Specifies whether to limit access to data for the data subject during daily operations. This is useful, for example, when protecting data from changes while it is under privacy review.';
                    ApplicationArea = Suite, RelationshipMgmt;
                    Importance = Additional;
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
            group(Action11)
            {
                Caption = '&Salesperson';
                Image = SalesPerson;
                action(Action14)
                {
                    RunObject = page "Salesperson Teams";
                    Caption = 'Tea&ms';
                    ToolTip = 'View or edit any teams that the salesperson/purchaser is a member of.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Salesperson Code");
                    RunPageLink = "Salesperson Code" = field(Code);
                    Image = TeamSales;
                }
                action(Action15)
                {
                    RunObject = page "Contact List";
                    Caption = 'Con&tacts';
                    ToolTip = 'View a list of contacts that are associated with the salesperson/purchaser.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Salesperson Code");
                    RunPageLink = "Salesperson Code" = field(Code);
                    Image = CustomerContact;
                }
                group(Action26)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    action(Action18)
                    {
                        RunObject = page "Default Dimensions";
                        ShortcutKey = 'Shift+Ctrl+D';
                        Caption = 'Dimensions-Single';
                        ToolTip = 'View or edit the single set of dimensions that are set up for the selected record.';
                        ApplicationArea = Dimensions;
                        RunPageLink = "Table ID" = const(13), "No." = field(Code);
                        Promoted = true;
                        Image = Dimensions;
                        PromotedCategory = Category4;
                    }
                    action(Action27)
                    {
                        AccessByPermission = tabledata Dimension = R;
                        Caption = 'Dimensions-&Multiple';
                        ToolTip = 'View or edit dimensions for a group of records. You can assign dimension codes to transactions to distribute costs and analyze historical information.';
                        ApplicationArea = Dimensions;
                        Promoted = true;
                        Image = DimensionSets;
                        PromotedCategory = Category4;

                        trigger OnAction()
                        var
                            SalespersonPurchaser: Record "Salesperson/Purchaser";
                            DefaultDimMultiple: Page "Default Dimensions-Multiple";
                        begin
                            CurrPage.SETSELECTIONFILTER(SalespersonPurchaser);
                            DefaultDimMultiple.SetMultiRecord(SalespersonPurchaser,FIELDNO(Code));
                            DefaultDimMultiple.RUNMODAL;
                        end;
                    }
                }
                action(Action19)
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
                    PromotedCategory = Category4;
                }
                action(Action20)
                {
                    RunObject = page "Campaign List";
                    Caption = 'C&ampaigns';
                    ToolTip = 'View or edit any campaigns that the salesperson/purchaser is assigned to.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Salesperson Code");
                    RunPageLink = "Salesperson Code" = field(Code);
                    Image = Campaign;
                }
                action(Action21)
                {
                    RunObject = page "Segment List";
                    Caption = 'S&egments';
                    ToolTip = 'View a list of all segments.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Salesperson Code");
                    RunPageLink = "Salesperson Code" = field(Code);
                    Image = Segment;
                }
                separator(Action22)
                {
                    Caption = '';
                }
                action(Action23)
                {
                    RunObject = page "Interaction Log Entries";
                    ShortcutKey = 'Ctrl+F7';
                    Caption = 'Interaction Log E&ntries';
                    ToolTip = 'View a list of the interactions that you have logged, for example, when you create an interaction, print a cover sheet, a sales order, and so on.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Salesperson Code");
                    RunPageLink = "Salesperson Code" = field(Code);
                    Image = InteractionLog;
                }
                action(Action29)
                {
                    RunObject = page "Postponed Interactions";
                    Caption = 'Postponed &Interactions';
                    ToolTip = 'View postponed interactions for the salesperson/purchaser.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Salesperson Code");
                    RunPageLink = "Salesperson Code" = field(Code);
                    Image = PostponedInteractions;
                }
                action(Action24)
                {
                    RunObject = page "Task List";
                    Caption = 'T&asks';
                    ToolTip = 'View tasks for the salesperson/purchaser.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Salesperson Code");
                    RunPageLink = "Salesperson Code" = field(Code), "System To-do Type" = filter(Organizer | "Salesperson Attendee");
                    Image = TaskList;
                }
                action(Action25)
                {
                    RunObject = page "Opportunity List";
                    Caption = 'Oppo&rtunities';
                    ToolTip = 'View opportunities for the salesperson/purchaser.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Salesperson Code");
                    RunPageLink = "Salesperson Code" = field(Code);
                    Image = OpportunitiesList;
                }
            }
            group(ActionGroupCRM)
            {
                Caption = 'Dynamics 365 for Sales';
                Visible = CRMIntegrationEnabled;
                action(CRMGotoSystemUser)
                {
                    Caption = 'User';
                    ToolTip = 'Open the coupled Dynamics 365 for Sales system user.';
                    ApplicationArea = Suite;
                    Image = CoupledUser;

                    trigger OnAction()
                    var
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                    begin
                        CRMIntegrationManagement.ShowCRMEntityFromRecordID(RECORDID);
                    end;
                }
                action(CRMSynchronizeNow)
                {
                    AccessByPermission = tabledata "CRM Integration Record" = IM;
                    Caption = 'Synchronize';
                    ToolTip = 'Send or get updated data to or from Dynamics 365 for Sales.';
                    ApplicationArea = Suite;
                    Image = Refresh;

                    trigger OnAction()
                    var
                        SalespersonPurchaser: Record "Salesperson/Purchaser";
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                        SalespersonPurchaserRecordRef: RecordRef;
                    begin
                        CurrPage.SETSELECTIONFILTER(SalespersonPurchaser);
                        SalespersonPurchaser.NEXT;

                        IF SalespersonPurchaser.COUNT = 1 THEN
                          CRMIntegrationManagement.UpdateOneNow(SalespersonPurchaser.RECORDID)
                        ELSE BEGIN
                          SalespersonPurchaserRecordRef.GETTABLE(SalespersonPurchaser);
                          CRMIntegrationManagement.UpdateMultipleNow(SalespersonPurchaserRecordRef);
                        END
                    end;
                }
                group(Coupling)
                {
                    Caption = 'Coupling';
                    ToolTip = 'Create, change, or delete a coupling between the Business Central record and a Dynamics 365 for Sales record.';
                    Image = LinkAccount;
                    action(ManageCRMCoupling)
                    {
                        AccessByPermission = tabledata "CRM Integration Record" = IM;
                        Caption = 'Set Up Coupling';
                        ToolTip = 'Create or modify the coupling to a Dynamics 365 for Sales user.';
                        ApplicationArea = Suite;
                        Image = LinkAccount;

                        trigger OnAction()
                        var
                            CRMIntegrationManagement: Codeunit "CRM Integration Management";
                        begin
                            CRMIntegrationManagement.DefineCoupling(RECORDID);
                        end;
                    }
                    action(DeleteCRMCoupling)
                    {
                        AccessByPermission = tabledata "CRM Integration Record" = IM;
                        Caption = 'Delete Coupling';
                        ToolTip = 'Delete the coupling to a Dynamics 365 for Sales user.';
                        ApplicationArea = Suite;
                        Enabled = CRMIsCoupledToRecord;
                        Image = UnLinkAccount;

                        trigger OnAction()
                        var
                            CRMCouplingManagement: Codeunit "CRM Coupling Management";
                        begin
                            CRMCouplingManagement.RemoveCoupling(RECORDID);
                        end;
                    }
                }
                action(ShowLog)
                {
                    Caption = 'Synchronization Log';
                    ToolTip = 'View integration synchronization jobs for the salesperson/purchaser table.';
                    ApplicationArea = Suite;
                    Image = Log;

                    trigger OnAction()
                    var
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                    begin
                        CRMIntegrationManagement.ShowLog(RECORDID);
                    end;
                }
            }
        }
        area(Processing)
        {
            action(CreateInteraction)
            {
                AccessByPermission = tabledata Attachment = R;
                Ellipsis = true;
                Caption = 'Create &Interaction';
                ToolTip = 'Use a batch job to help you create interactions for the involved salespeople or purchasers.';
                ApplicationArea = All;
                Promoted = true;
                Visible = CreateInteractionVisible;
                Image = CreateInteraction;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    CreateInteraction;
                end;
            }
        }
    }

    var
        CreateInteractionVisible: Boolean;
        CRMIntegrationEnabled: Boolean;
        CRMIsCoupledToRecord: Boolean;

    procedure GetSelectionFilter(): Text
    var
        SalespersonPurchaser: Record "Salesperson/Purchaser";
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        CurrPage.SETSELECTIONFILTER(SalespersonPurchaser);
        EXIT(SelectionFilterManagement.GetSelectionFilterForSalesPersonPurchaser(SalespersonPurchaser));
    end;

    trigger OnInit()
    var
        SegmentLine: Record "Segment Line";
    begin
        CreateInteractionVisible := SegmentLine.READPERMISSION;
    end;

    trigger OnOpenPage()
    var
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
    begin
        CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
    end;

    trigger OnAfterGetCurrRecord()
    var
        CRMCouplingManagement: Codeunit "CRM Coupling Management";
    begin
        IF CRMIntegrationEnabled THEN
          CRMIsCoupledToRecord := CRMCouplingManagement.IsRecordCoupledToCRM(RECORDID);
    end;
}
