page 75167 "Request for Registration"
{
    Editable = false;
    Caption = 'Request for Registration';
    ApplicationArea = Basic, Suite, Service;
    DeleteAllowed = false;
    SourceTable = Contact;
    SourceTableView = sorting("Company Name", "Company No.", Type, Name) where("Portal Request" = const(true), UserVerified = filter(false));
    DataCaptionFields = "Company No.";
    PageType = List;
    UsageCategory = Lists;
    CardPageId = "Vendor Registration Request";
    PromotedActionCategories = 'New,Process,Report,Contact';

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = StyleIsStrong;
                }
                field(Name; Name)
                {
                    ToolTip = 'Specifies the name of the contact. If the contact is a person, you can click the field to see the Name Details window.';
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = StyleIsStrong;
                }
                field("Company Name"; "Company Name")
                {
                    ToolTip = 'Specifies the name of the company. If the contact is a person, Specifies the name of the company for which this contact works. This field is not editable.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Date of Last Interaction"; "Date of Last Interaction")
                {
                    Caption = 'Date Created';
                }
                field("Post Code"; "Post Code")
                {
                    ToolTip = 'Specifies the postal code.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                    ToolTip = 'Specifies the country/region of the address.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Phone No."; "Phone No.")
                {
                    ToolTip = 'Specifies the contact''s phone number.';
                    ApplicationArea = Basic, Suite;
                }
                field("Mobile Phone No."; "Mobile Phone No.")
                {
                    ToolTip = 'Specifies the contact''s mobile telephone number.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("E-Mail"; "E-Mail")
                {
                    ExtendedDatatype = EMail;
                    ToolTip = 'Specifies the contact''s email.';
                    ApplicationArea = Basic, Suite;
                }
                field("Fax No."; "Fax No.")
                {
                    ToolTip = 'Specifies the contact''s fax number.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Salesperson Code"; "Salesperson Code")
                {
                    Caption = 'Principle Investigator';
                    ToolTip = 'Specifies the code of the salesperson who normally handles this contact.';
                    ApplicationArea = Suite;
                }
                field("Territory Code"; "Territory Code")
                {
                    ToolTip = 'Specifies the territory code for the contact.';
                    ApplicationArea = RelationshipMgmt;
                }
                field("Currency Code"; "Currency Code")
                {
                    ToolTip = 'Specifies the currency code for the contact.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Language Code"; "Language Code")
                {
                    ToolTip = 'Specifies the language that is used when translating specified text on documents to foreign business partner, such as an item description on an order confirmation.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Search Name"; "Search Name")
                {
                    ToolTip = 'Specifies an alternate name that you can use to search for the record in question when you cannot remember the value in the Name field.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                }
                field("Privacy Blocked"; "Privacy Blocked")
                {
                    ToolTip = 'Specifies whether to limit access to data for the data subject during daily operations. This is useful, for example, when protecting data from changes while it is under privacy review.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                    Visible = false;
                }
                field(Minor; Minor)
                {
                    ToolTip = 'Specifies that the person''s age is below the definition of adulthood as recognized by law. Data for minors is blocked until a parent or guardian of the minor provides parental consent. You unblock the data by selecting the Parental Consent Received check box.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                    Visible = false;
                }
                field(UserVerified; UserVerified)
                {
                }
                field("Parental Consent Received"; "Parental Consent Received")
                {
                    ToolTip = 'Specifies that a parent or guardian of the minor has provided their consent to allow the minor to use this service. When this check box is selected, data for the minor can be processed.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control128; "Contact Statistics FactBox")
            {
                SubPageLink = "No." = field("No."), "Date Filter" = field("Date Filter");
                ApplicationArea = RelationshipMgmt;
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action29)
            {
                Caption = 'C&ontact';
                Image = ContactPerson;
                group(Action34)
                {
                    Caption = 'Comp&any';
                    Enabled = CompanyGroupEnabled;
                    Image = Company;
                    action(Action35)
                    {
                        RunObject = page "Contact Business Relations";
                        Caption = 'Business Relations';
                        ToolTip = 'View or edit the contact''s business relations, such as customers, vendors, banks, lawyers, consultants, competitors, and so on.';
                        ApplicationArea = RelationshipMgmt;
                        RunPageLink = "Contact No." = field("Company No.");
                        Image = BusinessRelation;
                    }
                    action(Action36)
                    {
                        RunObject = page "Contact Industry Groups";
                        Caption = 'Industry Groups';
                        ToolTip = 'View or edit the industry groups, such as Retail or Automobile, that the contact belongs to.';
                        ApplicationArea = RelationshipMgmt;
                        RunPageLink = "Contact No." = field("Company No.");
                        Image = IndustryGroups;
                    }
                    action(Action37)
                    {
                        RunObject = page "Contact Web Sources";
                        Caption = 'Web Sources';
                        ToolTip = 'View a list of the web sites with information about the contacts.';
                        ApplicationArea = RelationshipMgmt;
                        RunPageLink = "Contact No." = field("Company No.");
                        Image = Web;
                    }
                }
                group(Action38)
                {
                    Caption = 'P&erson';
                    Enabled = PersonGroupEnabled;
                    Image = User;
                    action(Action39)
                    {
                        Caption = 'Job Responsibilities';
                        ToolTip = 'View or edit the contact''s job responsibilities.';
                        ApplicationArea = RelationshipMgmt;
                        Image = Job;

                        trigger OnAction()
                        var
                            ContJobResp: Record "Contact Job Responsibility";
                        begin
                            TESTFIELD(Type,Type::Person);
                            ContJobResp.SETRANGE("Contact No.","No.");
                            PAGE.RUNMODAL(PAGE::"Contact Job Responsibilities",ContJobResp);
                        end;
                    }
                }
                action(Action41)
                {
                    Caption = 'Pro&files';
                    ToolTip = 'Open the Profile Questionnaires window.';
                    ApplicationArea = RelationshipMgmt;
                    Image = Answers;

                    trigger OnAction()
                    var
                        ProfileManagement: Codeunit ProfileManagement;
                    begin
                        ProfileManagement.ShowContactQuestionnaireCard(Rec,'',0);
                    end;
                }
                action(Action43)
                {
                    RunObject = page "Contact Picture";
                    Caption = '&Picture';
                    ToolTip = 'View or add a picture of the contact person or, for example, the company''s logo.';
                    ApplicationArea = Suite, RelationshipMgmt;
                    RunPageLink = "No." = field("No.");
                    Visible = ActionVisible;
                    Image = Picture;
                }
                action(Action44)
                {
                    RunObject = page "Rlshp. Mgt. Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    RunPageLink = "Table Name" = const(Contact), "No." = field("No."), "Sub No." = const(0);
                    Promoted = true;
                    Image = ViewComments;
                    PromotedCategory = Category4;
                }
                group(Action45)
                {
                    Caption = 'Alternati&ve Address';
                    Image = Addresses;
                    action(Action46)
                    {
                        RunObject = page "Contact Alt. Address List";
                        Caption = 'Card';
                        ToolTip = 'View or change detailed information about the contact.';
                        ApplicationArea = Basic, Suite;
                        RunPageLink = "Contact No." = field("No.");
                        Image = EditLines;
                    }
                    action(Action47)
                    {
                        RunObject = page "Contact Alt. Addr. Date Ranges";
                        Caption = 'Date Ranges';
                        ToolTip = 'Specify date ranges that apply to the contact''s alternate address.';
                        ApplicationArea = Basic, Suite;
                        RunPageLink = "Contact No." = field("No.");
                        Image = DateRange;
                    }
                }
            }
            group(ActionGroupCRM)
            {
                Caption = 'Dynamics 365 for Sales';
                Visible = CRMIntegrationEnabled;
                action(CRMGotoContact)
                {
                    Caption = 'Contact';
                    ToolTip = 'Open the coupled Dynamics 365 for Sales contact.';
                    ApplicationArea = Suite;
                    Enabled = (Type <> Type::Company) AND ("Company No." <> '');
                    Image = CoupledContactPerson;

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
                    Enabled = (Type <> Type::Company) AND ("Company No." <> '');
                    Image = Refresh;

                    trigger OnAction()
                    var
                        Contact: Record Contact;
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                        ContactRecordRef: RecordRef;
                    begin
                        CurrPage.SETSELECTIONFILTER(Contact);
                        Contact.NEXT;

                        IF Contact.COUNT = 1 THEN
                          CRMIntegrationManagement.UpdateOneNow(Contact.RECORDID)
                        ELSE BEGIN
                          ContactRecordRef.GETTABLE(Contact);
                          CRMIntegrationManagement.UpdateMultipleNow(ContactRecordRef);
                        END
                    end;
                }
                group(Coupling)
                {
                    Caption = 'Coupling';
                    ToolTip = 'Create, change, or delete a coupling between the Business Central record and a Dynamics 365 for Sales record.';
                    Enabled = (Type <> Type::Company) AND ("Company No." <> '');
                    Image = LinkAccount;
                    action(ManageCRMCoupling)
                    {
                        AccessByPermission = tabledata "CRM Integration Record" = IM;
                        Caption = 'Set Up Coupling';
                        ToolTip = 'Create or modify the coupling to a Dynamics 365 for Sales contact.';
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
                        ToolTip = 'Delete the coupling to a Dynamics 365 for Sales contact.';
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
                group(Create)
                {
                    Caption = 'Create';
                    Image = NewCustomer;
                    action(CreateInCRM)
                    {
                        Caption = 'Create Contact in Dynamics 365 for Sales';
                        ToolTip = 'Create a contact in Dynamics 365 for Sales that is linked to a contact in your company.';
                        ApplicationArea = Suite;
                        Enabled = (Type <> Type::Company) AND ("Company No." <> '');
                        Image = NewCustomer;

                        trigger OnAction()
                        var
                            Contact: Record Contact;
                            CRMIntegrationManagement: Codeunit "CRM Integration Management";
                        begin
                            CurrPage.SETSELECTIONFILTER(Contact);
                            CRMIntegrationManagement.CreateNewRecordsInCRM(Contact);
                        end;
                    }
                    action(CreateFromCRM)
                    {
                        Caption = 'Create Contact in Business Central';
                        ToolTip = 'Create a contact here in your company that is linked to the Dynamics 365 for Sales contact.';
                        ApplicationArea = Suite;
                        Image = NewCustomer;

                        trigger OnAction()
                        var
                            CRMIntegrationManagement: Codeunit "CRM Integration Management";
                        begin
                            CRMIntegrationManagement.CreateNewContactFromCRM;
                        end;
                    }
                }
                action(ShowLog)
                {
                    Caption = 'Synchronization Log';
                    ToolTip = 'View integration synchronization jobs for the contact table.';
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
            group(Action5)
            {
                Caption = 'Related Information';
                Image = Users;
                action(Action33)
                {
                    RunObject = page "Contact List";
                    Caption = 'Relate&d Contacts';
                    ToolTip = 'View a list of all contacts.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Company No." = field("Company No.");
                    Image = Users;
                }
                action(Action55)
                {
                    RunObject = page "Contact Segment List";
                    Caption = 'Segmen&ts';
                    ToolTip = 'View the segments that are related to the contact.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Contact No.", "Segment No.");
                    RunPageLink = "Contact Company No." = field("Company No."), "Contact No." = filter(<> ''), "Contact No." = field(filter("Lookup Contact No."));
                    Image = Segment;
                }
                action(Action40)
                {
                    RunObject = page "Contact Mailing Groups";
                    Caption = 'Mailing &Groups';
                    ToolTip = 'View or edit the mailing groups that the contact is assigned to, for example, for sending price lists or Christmas cards.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageLink = "Contact No." = field("No.");
                    Image = DistributionGroup;
                }
                action(Action53)
                {
                    Caption = 'C&ustomer/Vendor/Bank Acc.';
                    ToolTip = 'View the related customer, vendor, or bank account that is associated with the current record.';
                    ApplicationArea = Basic, Suite;
                    Image = ContactReference;

                    trigger OnAction()
                    begin
                        ShowBusinessRelation("Contact Business Relation Link To Table"::" ",TRUE);
                    end;
                }
            }
            group(Action7)
            {
                Caption = 'Tasks';
                Image = Task;
                action(Action50)
                {
                    RunObject = page "Task List";
                    Caption = 'T&asks';
                    ToolTip = 'View all marketing tasks that involve the contact person.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Contact Company No.", "Contact No.");
                    RunPageLink = "Contact Company No." = field("Company No."), "Contact No." = field(filter("Lookup Contact No.")), "System To-do Type" = filter("Contact Attendee");
                    Image = TaskList;
                }
                action(Action3)
                {
                    RunObject = page "Opportunity List";
                    Caption = 'Open Oppo&rtunities';
                    ToolTip = 'View the open sales opportunities that are handled by salespeople for the contact. Opportunities must involve a contact and can be linked to campaigns.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Contact Company No.", "Contact No.");
                    RunPageLink = "Contact Company No." = field("Company No."), "Contact No." = filter(<> ''), "Contact No." = field(filter("Lookup Contact No.")), Status = filter("Not Started" | "In Progress");
                    Promoted = true;
                    Image = OpportunityList;
                    PromotedCategory = Process;
                    Scope = Repeater;
                }
                action(Action76)
                {
                    RunObject = page "Postponed Interactions";
                    Caption = 'Postponed &Interactions';
                    ToolTip = 'View postponed interactions for the contact.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Contact Company No.", "Contact No.");
                    RunPageLink = "Contact Company No." = field("Company No."), "Contact No." = filter(<> ''), "Contact No." = field(filter("Lookup Contact No."));
                    Image = PostponedInteractions;
                }
            }
            group(Action9)
            {
                Caption = 'Documents';
                Image = Documents;
                action(ShowSalesQuotes)
                {
                    RunObject = page "Sales Quotes";
                    Caption = 'Sales &Quotes';
                    ToolTip = 'View sales quotes that exist for the contact.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = sorting("Document Type", "Sell-to Contact No.");
                    RunPageLink = "Sell-to Contact No." = field("No.");
                    Image = Quote;
                }
            }
            group(Action11)
            {
                Caption = 'History';
                Image = History;
                action(Action67)
                {
                    RunObject = page "Opportunity List";
                    Caption = 'Closed Oppo&rtunities';
                    ToolTip = 'View the closed sales opportunities that are handled by salespeople for the contact. Opportunities must involve a contact and can be linked to campaigns.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Contact Company No.", "Contact No.");
                    RunPageLink = "Contact Company No." = field("Company No."), "Contact No." = filter(<> ''), "Contact No." = field(filter("Lookup Contact No.")), Status = filter(Won | Lost);
                    Image = OpportunityList;
                }
                action(Action49)
                {
                    RunObject = page "Interaction Log Entries";
                    ShortcutKey = 'Ctrl+F7';
                    Caption = 'Interaction Log E&ntries';
                    ToolTip = 'View a list of the interactions that you have logged, for example, when you create an interaction, print a cover sheet, a sales order, and so on.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Contact Company No.", "Contact No.");
                    RunPageLink = "Contact Company No." = field("Company No."), "Contact No." = filter(<> ''), "Contact No." = field(filter("Lookup Contact No."));
                    Image = InteractionLog;
                }
                action(Action42)
                {
                    RunObject = page "Contact Statistics";
                    ShortcutKey = 'F7';
                    Caption = 'Statistics';
                    ToolTip = 'View statistical information, such as the value of posted entries, for the record.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Statistics;
                    PromotedCategory = Category4;
                }
            }
        }
        area(Processing)
        {
            group(Action30)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(MakePhoneCall)
                {
                    Caption = 'Make &Phone Call';
                    ToolTip = 'Call the selected contact.';
                    ApplicationArea = RelationshipMgmt;
                    Promoted = true;
                    Image = Calls;
                    PromotedCategory = Process;
                    Scope = Repeater;

                    trigger OnAction()
                    var
                        TAPIManagement: Codeunit TAPIManagement;
                    begin
                        TAPIManagement.DialContCustVendBank(DATABASE::Contact,"No.",GetDefaultPhoneNo,'');
                    end;
                }
                action(Action56)
                {
                    Caption = 'Launch &Web Source';
                    ToolTip = 'Search for information about the contact online.';
                    ApplicationArea = RelationshipMgmt;
                    Visible = ActionVisible;
                    Image = LaunchWeb;

                    trigger OnAction()
                    var
                        ContactWebSource: Record "Contact Web Source";
                    begin
                        ContactWebSource.SETRANGE("Contact No.","Company No.");
                        IF PAGE.RUNMODAL(PAGE::"Web Source Launch",ContactWebSource) = ACTION::LookupOK THEN
                          ContactWebSource.Launch;
                    end;
                }
                group(Action58)
                {
                    Caption = 'Create as';
                    Visible = ActionVisible;
                    Image = CustomerContact;
                    action(Action59)
                    {
                        Caption = 'Customer';
                        ToolTip = 'Create the contact as a customer.';
                        ApplicationArea = Basic, Suite;
                        Image = Customer;

                        trigger OnAction()
                        begin
                            CreateCustomerFromTemplate(ChooseNewCustomerTemplate);
                        end;
                    }
                    action(Vendor)
                    {
                        Caption = 'Vendor';
                        ToolTip = 'Create the contact as a vendor.';
                        ApplicationArea = Basic, Suite;
                        Image = Vendor;

                        trigger OnAction()
                        begin
                            CreateVendor;
                        end;
                    }
                    action(Action61)
                    {
                        AccessByPermission = tabledata "Bank Account" = R;
                        Caption = 'Bank';
                        ToolTip = 'Create the contact as a bank.';
                        ApplicationArea = Basic, Suite;
                        Image = Bank;

                        trigger OnAction()
                        begin
                            CreateBankAccount;
                        end;
                    }
                }
                group(Action62)
                {
                    Caption = 'Link with existing';
                    Image = Links;
                    action(Action63)
                    {
                        Caption = 'Customer';
                        ToolTip = 'Link the contact to an existing customer.';
                        ApplicationArea = Basic, Suite;
                        Image = Customer;

                        trigger OnAction()
                        begin
                            CreateCustomerLink;
                        end;
                    }
                    action(Action64)
                    {
                        Caption = 'Vendor';
                        ToolTip = 'Link the contact to an existing vendor.';
                        ApplicationArea = Basic, Suite;
                        Image = Vendor;

                        trigger OnAction()
                        begin
                            CreateVendorLink;
                        end;
                    }
                    action(Action65)
                    {
                        AccessByPermission = tabledata "Bank Account" = R;
                        Caption = 'Bank';
                        ToolTip = 'Link the contact to an existing bank.';
                        ApplicationArea = Basic, Suite;
                        Image = Bank;

                        trigger OnAction()
                        begin
                            CreateBankAccountLink;
                        end;
                    }
                }
            }
            action("Export Contact")
            {
                RunObject = xmlport "Export Contact";
                Caption = 'Export Contact';
                ToolTip = 'Export Contact';
                ApplicationArea = Basic, Suite;
                Image = Export;
            }
            action(Action31)
            {
                AccessByPermission = tabledata Attachment = R;
                Caption = 'Create &Interaction';
                ToolTip = 'Create an interaction with a specified contact.';
                ApplicationArea = RelationshipMgmt;
                Promoted = true;
                Image = CreateInteraction;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    CreateInteraction;
                end;
            }
            action(Action51)
            {
                RunObject = page "Opportunity Card";
                Caption = 'Create Opportunity';
                ToolTip = 'Register a sales opportunity for the contact.';
                ApplicationArea = RelationshipMgmt;
                RunPageLink = "Contact No." = field("No."), "Contact Company No." = field("Company No.");
                Promoted = true;
                PromotedIsBig = true;
                Image = NewOpportunity;
                PromotedCategory = Process;
                RunPageMode = Create;
            }
            action(SyncWithExchange)
            {
                Caption = 'Sync with Office 365';
                ToolTip = 'Synchronize with Office 365 based on last sync date and last modified date. All changes in Office 365 since the last sync date will be synchronized back.';
                ApplicationArea = Basic, Suite;
                Promoted = true;
                Image = Refresh;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    SyncExchangeContacts(FALSE);
                end;
            }
            action(FullSyncWithExchange)
            {
                Caption = 'Full Sync with Office 365';
                ToolTip = 'Synchronize, but ignore the last synchronized and last modified dates. All changes will be pushed to Office 365 and take all contacts from your Exchange folder and sync back.';
                ApplicationArea = Basic, Suite;
                Image = RefreshLines;

                trigger OnAction()
                begin
                    SyncExchangeContacts(TRUE);
                end;
            }
        }
        area(Creation)
        {
            action(NewSalesQuote)
            {
                Caption = 'New Sales Quote';
                ToolTip = 'Offer items or services to a customer.';
                ApplicationArea = Basic, Suite;
                Promoted = true;
                Image = NewSalesQuote;
                PromotedCategory = New;

                trigger OnAction()
                begin
                    CreateSalesQuoteFromContact;
                end;
            }
        }
        area(Reporting)
        {
            action(Action1904205506)
            {
                RunObject = report "Contact - Labels";
                Caption = 'Contact Labels';
                ToolTip = 'View mailing labels with names and addresses of your contacts. For example, you can use the report to review contact information before you send sales and marketing campaign letters.';
                ApplicationArea = RelationshipMgmt;
                Image = Report;
            }
            action(Action1905922906)
            {
                RunObject = report "Questionnaire - Handouts";
                Caption = 'Questionnaire Handout';
                ToolTip = 'View your profile questionnaire for the contact. You can print this report to have a printed copy of the questions that are within the profile questionnaire.';
                ApplicationArea = RelationshipMgmt;
                Image = Report;
            }
            action(Action1900800206)
            {
                RunObject = report "Sales Cycle - Analysis";
                Caption = 'Sales Cycle Analysis';
                ToolTip = 'View information about your sales cycles. The report includes details about the sales cycle, such as the number of opportunities currently at that stage, the estimated and calculated current values of opportunities created using the sales cycle, and so on.';
                ApplicationArea = RelationshipMgmt;
                Image = Report;
            }
        }
    }

    var
        ClientTypeManagement: Codeunit "Client Type Management";
        CRMCouplingManagement: Codeunit "CRM Coupling Management";
        StyleIsStrong: Boolean;
        CompanyGroupEnabled: Boolean;
        PersonGroupEnabled: Boolean;
        CRMIntegrationEnabled: Boolean;
        CRMIsCoupledToRecord: Boolean;
        ActionVisible: Boolean;

    local procedure EnableFields()
    begin
        CompanyGroupEnabled := Type = Type::Company;
        PersonGroupEnabled := Type = Type::Person;
    end;

    procedure SyncExchangeContacts(FullSync: Boolean)
    var
        ExchangeSync: Record "Exchange Sync";
        O365SyncManagement: Codeunit "O365 Sync. Management";
        ExchangeContactSync: Codeunit "Exchange Contact Sync.";
    begin
        IF O365SyncManagement.IsO365Setup(TRUE) THEN
          IF ExchangeSync.GET(USERID) THEN BEGIN
            ExchangeContactSync.GetRequestParameters(ExchangeSync);
            O365SyncManagement.SyncExchangeContacts(ExchangeSync,FullSync);
          END;
    end;

    procedure GetSelectionFilter(): Text
    var
        Contact: Record Contact;
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        CurrPage.SETSELECTIONFILTER(Contact);
        EXIT(SelectionFilterManagement.GetSelectionFilterForContact(Contact));
    end;

    procedure SetSelection(var Contact: Record Contact)
    begin
        CurrPage.SETSELECTIONFILTER(Contact);
    end;

    trigger OnInit()
    begin
        ActionVisible := ClientTypeManagement.GetCurrentClientType = CLIENTTYPE::Windows;
    end;

    trigger OnOpenPage()
    var
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
    begin
        CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
    end;

    trigger OnAfterGetRecord()
    begin
        StyleIsStrong := Type = Type::Company;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        EnableFields;
        IF CRMIntegrationEnabled THEN
          CRMIsCoupledToRecord := CRMCouplingManagement.IsRecordCoupledToCRM(RECORDID);
    end;
}
