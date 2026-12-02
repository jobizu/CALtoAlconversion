page 65034 "Researcher Card"
{
    Caption = 'Researcher Card';
    SourceTable = Resource;
    SourceTableView = where("Researcher?" = filter(true));
    PageType = Card;
    RefreshOnActivate = true;

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                    Importance = Additional;
                    Visible = NoFieldVisible;

                    trigger OnAssistEdit()
                    begin
                        IF AssistEdit(xRec) THEN
                          CurrPage.UPDATE;
                    end;
                }
                field(Name; Name)
                {
                    ToolTip = 'Specifies a description of the resource.';
                    ApplicationArea = Jobs;
                }
                field("Employee No"; "Employee No")
                {
                }
                field(Type; Type)
                {
                    ToolTip = 'Specifies whether the resource is a person or a machine.';
                    ApplicationArea = Jobs;
                    Importance = Promoted;
                }
                field("Base Unit of Measure"; "Base Unit of Measure")
                {
                    ToolTip = 'Specifies the base unit used to measure the resource, such as hour, piece, or kilometer.';
                    ApplicationArea = Jobs;
                    Importance = Promoted;
                }
                field("Search Name"; "Search Name")
                {
                    ToolTip = 'Specifies an alternate name that you can use to search for the record in question when you cannot remember the value in the Name field.';
                    ApplicationArea = Jobs;
                }
                field("Resource Group No."; "Resource Group No.")
                {
                    ToolTip = 'Specifies the resource group that this resource is assigned to.';
                    ApplicationArea = Jobs;
                    Importance = Promoted;
                }
                field(Blocked; Blocked)
                {
                    ToolTip = 'Specifies that the related record is blocked from being posted in transactions, for example a customer that is declared insolvent or an item that is placed in quarantine.';
                    ApplicationArea = Jobs;
                }
                field("Privacy Blocked"; "Privacy Blocked")
                {
                    ToolTip = 'Specifies whether to limit access to data for the data subject during daily operations. This is useful, for example, when protecting data from changes while it is under privacy review.';
                    ApplicationArea = Jobs;
                    Importance = Additional;
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                    ToolTip = 'Specifies the date of the most recent change of information in the Resource Card window.';
                    ApplicationArea = Jobs;
                }
                field("Use Time Sheet"; "Use Time Sheet")
                {
                    ToolTip = 'Specifies if a resource uses a time sheet to record time allocated to various tasks.';
                    ApplicationArea = Jobs;
                }
                field("Time Sheet Owner User ID"; "Time Sheet Owner User ID")
                {
                    ToolTip = 'Specifies the name of the owner of the time sheet.';
                    ApplicationArea = Jobs;
                }
                field("Time Sheet Approver User ID"; "Time Sheet Approver User ID")
                {
                    ToolTip = 'Specifies the ID of the approver of the time sheet.';
                    ApplicationArea = Jobs;
                }
                field("Researcher?"; "Researcher?")
                {
                    Editable = false;
                }
                field("External Consultant"; "External Consultant")
                {
                }
                field("Researcher's Major"; "Researcher's Major")
                {
                    MultiLine = true;
                }
                field("Researcher Biography"; "Researcher Biography")
                {
                    MultiLine = true;
                }
            }
            group(Control1905885101)
            {
                Caption = 'Invoicing';
                field("Direct Unit Cost"; "Direct Unit Cost")
                {
                    ToolTip = 'Specifies the cost of one unit of the selected item or resource.';
                    ApplicationArea = Jobs;
                }
                field("Indirect Cost %"; "Indirect Cost %")
                {
                    ToolTip = 'Specifies the percentage of the item''s last purchase cost that includes indirect costs, such as freight that is associated with the purchase of the item.';
                    ApplicationArea = Jobs;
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
                    Importance = Promoted;
                }
                field("VAT Prod. Posting Group"; "VAT Prod. Posting Group")
                {
                    ToolTip = 'Specifies the VAT specification of the involved item or resource to link transactions made for this record with the appropriate general ledger account according to the VAT posting setup.';
                    ApplicationArea = Jobs;
                    Importance = Promoted;
                }
                field("Default Deferral Template Code"; "Default Deferral Template Code")
                {
                    Caption = 'Default Deferral Template';
                    ToolTip = 'Specifies the default template that governs how to defer revenues and expenses to the periods when they occurred.';
                    ApplicationArea = Jobs;
                }
                field("Automatic Ext. Texts"; "Automatic Ext. Texts")
                {
                    ToolTip = 'Specifies that an Extended Text Header will be added on sales or purchase documents for this resource.';
                    ApplicationArea = Jobs;
                }
                field("IC Partner Purch. G/L Acc. No."; "IC Partner Purch. G/L Acc. No.")
                {
                    ToolTip = 'Specifies the intercompany g/l account number in your partner''s company that the amount for this resource is posted to.';
                    ApplicationArea = Jobs;
                }
            }
            group(Control1904603601)
            {
                Caption = 'Personal Data';
                field("Job Title"; "Job Title")
                {
                    ToolTip = 'Specifies the person''s job title.';
                    ApplicationArea = Jobs;
                }
                field(Address; Address)
                {
                    ToolTip = 'Specifies the address or location of the resource, if applicable.';
                    ApplicationArea = Jobs;
                }
                field("Address 2"; "Address 2")
                {
                    ToolTip = 'Specifies additional address information.';
                    ApplicationArea = Jobs;
                }
                field(City; City)
                {
                    ToolTip = 'Specifies the city of the resource''s address.';
                    ApplicationArea = Jobs;
                }
                group(Control47)
                {
                    Visible = IsCountyVisible;
                    field(County; County)
                    {
                        ToolTip = 'Specifies a special region, to which the resource belongs.';
                        ApplicationArea = Jobs;
                    }
                }
                field("Post Code"; "Post Code")
                {
                    ToolTip = 'Specifies the postal code.';
                    ApplicationArea = Jobs;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                    ApplicationArea = Jobs;

                    trigger OnValidate()
                    begin
                        IsCountyVisible := FormatAddress.UseCounty("Country/Region Code");
                    end;
                }
                field("Social Security No."; "Social Security No.")
                {
                    ToolTip = 'Specifies the person''s social security number or the machine''s serial number.';
                    ApplicationArea = Jobs;
                }
                field(Education; Education)
                {
                    ToolTip = 'Specifies the training, education, or certification level of the person.';
                    ApplicationArea = Jobs;
                }
                field("Contract Class"; "Contract Class")
                {
                    ToolTip = 'Specifies the contract class for the person.';
                    ApplicationArea = Jobs;
                }
                field("Employment Date"; "Employment Date")
                {
                    ToolTip = 'Specifies the date when the person began working for you or the date when the machine was placed in service.';
                    ApplicationArea = Jobs;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control39; "Resource Picture")
            {
                SubPageLink = "No." = field("No.");
                ApplicationArea = Jobs;
            }
            part("Researcher Statistics FactBox"; "Researcher Statistics FactBox")
            {
                SubPageLink = "No." = field("No."), "Unit of Measure Filter" = field("Unit of Measure Filter"), "Chargeable Filter" = field("Chargeable Filter"), "Service Zone Filter" = field("Service Zone Filter");
                Caption = 'Researcher Statistics FactBox';
                ApplicationArea = Jobs;
                Visible = true;
            }
            part("Attached Documents"; "Doc. Attachment List Factbox")
            {
                SubPageLink = "Table ID" = const(156), "No." = field("No.");
                Caption = 'Attachments';
                ApplicationArea = All;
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
            group(Action56)
            {
                Caption = '&Resource';
                Image = Resource;
                action(Action37)
                {
                    RunObject = page "Resource Locations";
                    Caption = 'Resource L&ocations';
                    ToolTip = 'View where resources are located or assign resources to locations.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = sorting("Resource No.");
                    RunPageLink = "Resource No." = field("No.");
                    Image = Resource;
                }
                action(Action59)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    RunPageLink = "Table Name" = const(Resource), "No." = field("No.");
                    Image = ViewComments;
                }
                action(Attachments)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    Image = Attach;
                    PromotedCategory = Process;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        DocumentAttachmentDetails: Page "Document Attachment Details";
                        RecRef: RecordRef;
                    begin
                        RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUNMODAL;
                    end;
                }
                action(Action80)
                {
                    Caption = 'Online Map';
                    ToolTip = 'View the address on an online map.';
                    ApplicationArea = Jobs;
                    Image = Map;

                    trigger OnAction()
                    begin
                        DisplayMap;
                    end;
                }
                separator(Action69)
                {
                }
            }
            group(Action51)
            {
                Caption = '&Prices';
                Image = Price;
                action(Action61)
                {
                    RunObject = page "Resource Costs";
                    Caption = 'Costs';
                    ToolTip = 'View or change detailed information about costs for the resource.';
                    ApplicationArea = Jobs;
                    RunPageLink = Type = const(Resource), Code = field("No.");
                    Promoted = true;
                    Image = ResourceCosts;
                    PromotedCategory = Process;
                }
                action(Action62)
                {
                    RunObject = page "Resource Prices";
                    Caption = 'Prices';
                    ToolTip = 'View or edit prices for the resource.';
                    ApplicationArea = Jobs;
                    RunPageLink = Type = const(Resource), Code = field("No.");
                    Promoted = true;
                    Image = Price;
                    PromotedCategory = Process;
                }
                action(Action22)
                {
                    RunObject = page "Resource Skills";
                    Caption = 'S&kills';
                    ToolTip = 'View the assignment of skills to the resource. You can use skill codes to allocate skilled resources to service items or items that need special skills for servicing.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = Type = const(Resource), "No." = field("No.");
                    Promoted = true;
                    Image = Skills;
                    PromotedCategory = Category4;
                }
            }
            group(Action50)
            {
                Caption = 'Plan&ning';
                Image = Planning;
                action(Action63)
                {
                    RunObject = page "Resource Capacity";
                    Caption = 'Resource &Capacity';
                    ToolTip = 'View this job''s resource capacity.';
                    ApplicationArea = Jobs;
                    RunPageOnRec = true;
                    Image = Capacity;
                }
                action(Action64)
                {
                    RunObject = page "Resource Allocated per Job";
                    Caption = 'Resource &Allocated per Job';
                    ToolTip = 'View this job''s resource allocation.';
                    ApplicationArea = Jobs;
                    RunPageLink = "Resource Filter" = field("No.");
                    Image = ViewJob;
                }
                action(Action76)
                {
                    RunObject = page "Res. Alloc. per Service Order";
                    Caption = 'Resource Allocated per Service &Order';
                    ToolTip = 'View the service order allocations of the resource.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Resource Filter" = field("No.");
                    Image = ViewServiceOrder;
                }
                action(Action66)
                {
                    RunObject = page "Resource Availability";
                    Caption = 'Resource A&vailability';
                    ToolTip = 'View a summary of resource capacities, the quantity of resource hours allocated to jobs on order, the quantity allocated to service orders, the capacity assigned to jobs on quote, and the resource availability.';
                    ApplicationArea = Jobs;
                    RunPageLink = "No." = field("No."), "Base Unit of Measure" = field("Base Unit of Measure"), "Chargeable Filter" = field("Chargeable Filter");
                    Image = Calendar;
                }
            }
            group(Action19)
            {
                Caption = 'Service';
                Image = ServiceZone;
                action(Action35)
                {
                    RunObject = page "Resource Service Zones";
                    Caption = 'Service &Zones';
                    ToolTip = 'View the different service zones that you can assign to customers and resources. When you allocate a resource to a service task that is to be performed at the customer site, you can select a resource that is located in the same service zone as the customer.';
                    ApplicationArea = Service;
                    RunPageLink = "Resource No." = field("No.");
                    Image = ServiceZone;
                }
            }
            group(Action17)
            {
                Caption = 'History';
                Image = History;
                action(Action60)
                {
                    RunObject = page "Resource Ledger Entries";
                    ShortcutKey = 'Ctrl+F7';
                    Caption = 'Ledger E&ntries';
                    ToolTip = 'View the history of transactions that have been posted for the selected record.';
                    ApplicationArea = Jobs;
                    RunPageView = sorting("Resource No.") order(descending);
                    RunPageLink = "Resource No." = field("No.");
                    Promoted = true;
                    Image = ResourceLedger;
                    PromotedCategory = Process;
                }
            }
        }
        area(Reporting)
        {
            action(Action1901205806)
            {
                RunObject = report "Resource Statistics";
                Caption = 'Resource Statistics';
                ToolTip = 'View detailed, historical information for the resource.';
                ApplicationArea = Jobs;
                Promoted = true;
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
        }
        area(Processing)
        {
            group(Action13)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(CreateTimeSheets)
                {
                    Ellipsis = true;
                    Caption = 'Create Time Sheets';
                    ToolTip = 'Create new time sheets for the resource.';
                    ApplicationArea = Jobs;
                    Image = NewTimesheet;

                    trigger OnAction()
                    begin
                        CreateTimeSheets;
                    end;
                }
                action("Researcher Profile")
                {
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Category6;

                    trigger OnAction()
                    begin
                        SETRANGE("No.","No.");
                        REPORT.RUN(65022,TRUE,TRUE,Rec)
                    end;
                }
                action("Grants Profile")
                {
                    RunObject = page "Grant Funding Application List";
                    RunPageLink = "Principal Investigator" = field("No.");
                    Promoted = true;
                    Image = Grid;
                    PromotedCategory = Process;
                }
                action("Projects Profile")
                {
                    RunObject = page Projects;
                    RunPageLink = "Person Responsible" = field("No.");
                    Promoted = true;
                    Image = Job;
                    PromotedCategory = Process;
                }
                action("Researcher Output")
                {
                    RunObject = page "Research Output Register List";
                    RunPageLink = "Principle Investigator" = field("No.");
                    Promoted = true;
                    Image = Trace;
                    PromotedCategory = Process;
                }
                action("Researcher Statistics")
                {
                    RunObject = page "Researcher Statistics";
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    PromotedIsBig = false;
                    Image = Statistics;
                    PromotedCategory = Process;
                }
            }
        }
    }

    var
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
        FormatAddress: Codeunit "Format Address";
        CRMIntegrationEnabled: Boolean;
        CRMIsCoupledToRecord: Boolean;
        NoFieldVisible: Boolean;
        IsCountyVisible: Boolean;
        InStr: InStream;
        OutStr: OutStream;
        BinaryReader: DotNet "System.IO.BinaryReader";
        BinaryWriter: DotNet "System.IO.BinaryWriter";
        Encoding: DotNet "System.Text.Encoding";
        MyText: Text;
        NewText: Text;

    local procedure SetNoFieldVisible()
    var
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
    begin
        NoFieldVisible := DocumentNoVisibility.ResourceNoIsVisible;
    end;

    trigger OnOpenPage()
    begin
        CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
        SetNoFieldVisible;
        IsCountyVisible := FormatAddress.UseCounty("Country/Region Code");
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Researcher?":=TRUE;
        "Resource Type":="Resource Type"::Researcher;
    end;

    trigger OnAfterGetCurrRecord()
    var
        CRMCouplingManagement: Codeunit "CRM Coupling Management";
    begin
        IF CRMIntegrationEnabled THEN BEGIN
          CRMIsCoupledToRecord := CRMCouplingManagement.IsRecordCoupledToCRM(RECORDID);
          IF "No." <> xRec."No." THEN
            CRMIntegrationManagement.SendResultNotification(Rec);
        END;
    end;
}
