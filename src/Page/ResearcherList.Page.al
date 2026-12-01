page 65035 "Researcher List"
{
    Editable = false;
    Caption = 'Researcher List';
    ApplicationArea = Jobs;
    SourceTable = Resource;
    SourceTableView = where("Researcher?" = filter(true));
    PageType = List;
    UsageCategory = Lists;
    CardPageId = "Researcher Card";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = Jobs;
                }
                field(Name; Name)
                {
                    ToolTip = 'Specifies a description of the resource.';
                    ApplicationArea = Jobs;
                }
                field(Type; Type)
                {
                    ToolTip = 'Specifies whether the resource is a person or a machine.';
                    ApplicationArea = Jobs;
                }
                field("Base Unit of Measure"; "Base Unit of Measure")
                {
                    ToolTip = 'Specifies the base unit used to measure the resource, such as hour, piece, or kilometer.';
                    ApplicationArea = Jobs;
                }
                field("Resource Group No."; "Resource Group No.")
                {
                    ToolTip = 'Specifies the resource group that this resource is assigned to.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Direct Unit Cost"; "Direct Unit Cost")
                {
                    ToolTip = 'Specifies the cost of one unit of the selected item or resource.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Indirect Cost %"; "Indirect Cost %")
                {
                    ToolTip = 'Specifies the percentage of the item''s last purchase cost that includes indirect costs, such as freight that is associated with the purchase of the item.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Unit Cost"; "Unit Cost")
                {
                    ToolTip = 'Specifies the cost of one unit of the item or resource on the line.';
                    ApplicationArea = Jobs;
                }
                field("Price/Profit Calculation"; "Price/Profit Calculation")
                {
                    ToolTip = 'Specifies the relationship between the Unit Cost, Unit Price, and Profit Percentage fields associated with this resource.';
                    ApplicationArea = Jobs;
                }
                field("Profit %"; "Profit %")
                {
                    ToolTip = 'Specifies the profit margin that you want to sell the resource at. You can enter a profit percentage manually or have it entered according to the Price/Profit Calculation field';
                    ApplicationArea = Jobs;
                }
                field("Unit Price"; "Unit Price")
                {
                    ToolTip = 'Specifies the price of one unit of the item or resource. You can enter a price manually or have it entered according to the Price/Profit Calculation field on the related card.';
                    ApplicationArea = Jobs;
                }
                field("Gen. Prod. Posting Group"; "Gen. Prod. Posting Group")
                {
                    ToolTip = 'Specifies the item''s product type to link transactions made for this item with the appropriate general ledger account according to the general posting setup.';
                    ApplicationArea = Jobs;
                }
                field("VAT Prod. Posting Group"; "VAT Prod. Posting Group")
                {
                    ToolTip = 'Specifies the VAT specification of the involved item or resource to link transactions made for this record with the appropriate general ledger account according to the VAT posting setup.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Privacy Blocked"; "Privacy Blocked")
                {
                    ToolTip = 'Specifies whether to limit access to data for the data subject during daily operations. This is useful, for example, when protecting data from changes while it is under privacy review.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Search Name"; "Search Name")
                {
                    ToolTip = 'Specifies an alternate name that you can use to search for the record in question when you cannot remember the value in the Name field.';
                    ApplicationArea = Jobs;
                }
                field("Default Deferral Template Code"; "Default Deferral Template Code")
                {
                    Caption = 'Default Deferral Template';
                    ToolTip = 'Specifies the default template that governs how to defer revenues and expenses to the periods when they occurred.';
                    ApplicationArea = Jobs;
                }
            }
        }
        area(FactBoxes)
        {
            part("Researcher Statistics FactBox"; "Researcher Statistics FactBox")
            {
                SubPageLink = "No." = field("No."), "Chargeable Filter" = field("Chargeable Filter"), "Service Zone Filter" = field("Service Zone Filter"), "Unit of Measure Filter" = field("Unit of Measure Filter");
                Caption = 'Researcher Statistics FactBox';
                ApplicationArea = Jobs;
                Visible = true;
            }
            part(Control1907012907; "Resource Details FactBox")
            {
                SubPageLink = "No." = field("No."), "Chargeable Filter" = field("Chargeable Filter"), "Service Zone Filter" = field("Service Zone Filter"), "Unit of Measure Filter" = field("Unit of Measure Filter");
                ApplicationArea = Jobs;
                Visible = true;
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action29)
            {
                Caption = '&Resource';
                Image = Resource;
                action(Action31)
                {
                    RunObject = page "Resource Statistics";
                    ShortcutKey = 'F7';
                    Caption = 'Statistics';
                    ToolTip = 'View statistical information, such as the value of posted entries, for the record.';
                    ApplicationArea = Jobs;
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    Visible = false;
                    Image = Statistics;
                    PromotedCategory = Process;
                }
                action(Action32)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    RunPageLink = "Table Name" = const(Resource), "No." = field("No.");
                    Image = ViewComments;
                }
                group(Action19)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    action(Action84)
                    {
                        RunObject = page "Default Dimensions";
                        ShortcutKey = 'Shift+Ctrl+D';
                        Caption = 'Dimensions-Single';
                        ToolTip = 'View or edit the single set of dimensions that are set up for the selected record.';
                        ApplicationArea = Dimensions;
                        RunPageLink = "Table ID" = const(156), "No." = field("No.");
                        Image = Dimensions;
                    }
                    action(Action18)
                    {
                        AccessByPermission = tabledata Dimension = R;
                        Caption = 'Dimensions-&Multiple';
                        ToolTip = 'View or edit dimensions for a group of records. You can assign dimension codes to transactions to distribute costs and analyze historical information.';
                        ApplicationArea = Dimensions;
                        Image = DimensionSets;

                        trigger OnAction()
                        var
                            Res: Record Resource;
                            DefaultDimMultiple: Page "Default Dimensions-Multiple";
                        begin
                            /*CurrPage.SETSELECTIONFILTER(Res);
                            DefaultDimMultiple.SetMultiResource(Res);
                            DefaultDimMultiple.RUNMODAL;*/
                        end;
                    }
                }
                action(Action50)
                {
                    RunObject = page "Resource Picture";
                    Caption = '&Picture';
                    ToolTip = 'View or add a picture of the resource or, for example, the company''s logo.';
                    ApplicationArea = Jobs;
                    RunPageLink = "No." = field("No.");
                    Image = Picture;
                }
                action(Action33)
                {
                    RunObject = page "Resource Ledger Entries";
                    ShortcutKey = 'Ctrl+F7';
                    Caption = 'Ledger E&ntries';
                    ToolTip = 'View the history of transactions that have been posted for the selected record.';
                    ApplicationArea = Jobs;
                    RunPageView = sorting("Resource No.") order(descending);
                    RunPageLink = "Resource No." = field("No.");
                    Promoted = false;
                    Image = ResourceLedger;
                    PromotedCategory = Process;
                }
                action(Action25)
                {
                    RunObject = page "Extended Text List";
                    Caption = 'E&xtended Texts';
                    ToolTip = 'View the extended description that is set up.';
                    ApplicationArea = Suite;
                    RunPageView = sorting("Table Name", "No.", "Language Code", "All Language Codes", "Starting Date", "Ending Date");
                    RunPageLink = "Table Name" = const(Resource), "No." = field("No.");
                    Image = Text;
                }
                action(Action21)
                {
                    RunObject = page "Resource Units of Measure";
                    Caption = 'Units of Measure';
                    ToolTip = 'View or edit the units of measure that are set up for the resource.';
                    ApplicationArea = Jobs;
                    RunPageLink = "Resource No." = field("No.");
                    Image = UnitOfMeasure;
                }
            }
            group(ActionGroupCRM)
            {
                Caption = 'Dynamics 365 for Sales';
                Visible = CRMIntegrationEnabled;
                action(CRMGoToProduct)
                {
                    Caption = 'Product';
                    ToolTip = 'Open the coupled Dynamics 365 for Sales product.';
                    ApplicationArea = Suite;
                    Image = CoupledItem;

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
                    ToolTip = 'Send updated data to Dynamics 365 for Sales.';
                    ApplicationArea = Suite;
                    Image = Refresh;

                    trigger OnAction()
                    var
                        Resource: Record Resource;
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                        ResourceRecordRef: RecordRef;
                    begin
                        CurrPage.SETSELECTIONFILTER(Resource);
                        Resource.NEXT;

                        IF Resource.COUNT = 1 THEN
                          CRMIntegrationManagement.UpdateOneNow(Resource.RECORDID)
                        ELSE BEGIN
                          ResourceRecordRef.GETTABLE(Resource);
                          CRMIntegrationManagement.UpdateMultipleNow(ResourceRecordRef);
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
                        ToolTip = 'Create or modify the coupling to a Dynamics 365 for Sales product.';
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
                        ToolTip = 'Delete the coupling to a Dynamics 365 for Sales product.';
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
                    ToolTip = 'View integration synchronization jobs for the resource table.';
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
            group(Action28)
            {
                Caption = '&Prices';
                Image = Price;
                action(Action34)
                {
                    RunObject = page "Resource Costs";
                    Caption = 'Costs';
                    ToolTip = 'View or change detailed information about costs for the resource.';
                    ApplicationArea = Jobs;
                    RunPageLink = Type = const(Resource), Code = field("No.");
                    Image = ResourceCosts;
                }
                action(Action35)
                {
                    RunObject = page "Resource Prices";
                    Caption = 'Prices';
                    ToolTip = 'View or edit prices for the resource.';
                    ApplicationArea = Jobs;
                    RunPageLink = Type = const(Resource), Code = field("No.");
                    Image = Price;
                }
            }
            group(Action27)
            {
                Caption = 'Plan&ning';
                Image = Planning;
                action(Action36)
                {
                    RunObject = page "Resource Capacity";
                    Caption = 'Resource &Capacity';
                    ToolTip = 'View this job''s resource capacity.';
                    ApplicationArea = Jobs;
                    RunPageOnRec = true;
                    Image = Capacity;
                }
                action(Action20)
                {
                    RunObject = page "Res. Alloc. per Service Order";
                    Caption = 'Resource Allocated per Service &Order';
                    ToolTip = 'View the service order allocations of the resource.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Resource Filter" = field("No.");
                    Image = ViewServiceOrder;
                }
                action(Action39)
                {
                    RunObject = page "Resource Availability";
                    Caption = 'Resource A&vailability';
                    ToolTip = 'View a summary of resource capacities, the quantity of resource hours allocated to jobs on order, the quantity allocated to service orders, the capacity assigned to jobs on quote, and the resource availability.';
                    ApplicationArea = Jobs;
                    RunPageLink = "No." = field("No."), "Unit of Measure Filter" = field("Unit of Measure Filter"), "Chargeable Filter" = field("Chargeable Filter");
                    Image = Calendar;
                }
            }
        }
        area(Creation)
        {
            action(Action1907665105)
            {
                RunObject = page "Resource Groups";
                Caption = 'New Resource Group';
                ToolTip = 'Create a new resource.';
                ApplicationArea = Jobs;
                Promoted = true;
                Image = NewResourceGroup;
                PromotedCategory = New;
                RunPageMode = Create;
            }
        }
        area(Reporting)
        {
            action(Action1902833306)
            {
                RunObject = report "Resource - List";
                Caption = 'Resource - List';
                ToolTip = 'View the list of resources.';
                ApplicationArea = Jobs;
                Promoted = false;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1901205806)
            {
                RunObject = report "Resource Statistics";
                Caption = 'Resource Statistics';
                ToolTip = 'View detailed, historical information for the resource.';
                ApplicationArea = Jobs;
                Promoted = true;
                Visible = false;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1907688806)
            {
                RunObject = report "Resource Usage";
                Caption = 'Resource Usage';
                ToolTip = 'View the resource utilization that has taken place. The report includes the resource capacity, quantity of usage, and the remaining balance.';
                ApplicationArea = Jobs;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1907042906)
            {
                RunObject = report "Resource - Cost Breakdown";
                Caption = 'Resource - Cost Breakdown';
                ToolTip = 'View the direct unit costs and the total direct costs for each resource. Only usage postings are considered in this report. Resource usage can be posted in the resource journal or the job journal.';
                ApplicationArea = Jobs;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1902197906)
            {
                RunObject = report "Resource - Price List";
                Caption = 'Resource - Price List';
                ToolTip = 'Specifies a list of unit prices for the selected resources. By default, a unit price is based on the price in the Resource Prices window. If there is no valid alternative price, then the unit price from the resource card is used. The report can be used by the company''s salespeople or sent to customers.';
                ApplicationArea = Jobs;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1900862106)
            {
                RunObject = report "Resource Register";
                Caption = 'Resource Register';
                ToolTip = 'View a list of all the resource registers. Every time a resource entry is posted, a register is created. Every register shows the first and last entry numbers of its entries. You can use the information in a resource register to document when entries were posted.';
                ApplicationArea = Jobs;
                Promoted = false;
                Image = Report;
                PromotedCategory = Report;
            }
        }
        area(Processing)
        {
            group(Action5)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(Action7)
                {
                    Ellipsis = true;
                    Caption = 'Create Time Sheets';
                    ToolTip = 'Create new time sheets for the selected resource.';
                    ApplicationArea = Jobs;
                    Image = NewTimesheet;

                    trigger OnAction()
                    begin
                        CreateTimeSheets;
                    end;
                }
            }
        }
    }

    var
        CRMIntegrationEnabled: Boolean;
        CRMIsCoupledToRecord: Boolean;

    procedure GetSelectionFilter(): Text
    var
        Resource: Record Resource;
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        CurrPage.SETSELECTIONFILTER(Resource);
        EXIT(SelectionFilterManagement.GetSelectionFilterForResource(Resource));
    end;

    procedure SetSelection(var Resource: Record Resource)
    begin
        CurrPage.SETSELECTIONFILTER(Resource);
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
        CRMIsCoupledToRecord :=
          CRMCouplingManagement.IsRecordCoupledToCRM(RECORDID) AND CRMIntegrationEnabled;
    end;
}
