page 75169 "Vendor Registration Request"
{
    Caption = 'Vendor Registration Request';
    DeleteAllowed = false;
    SourceTable = Contact;
    PageType = ListPlus;
    PromotedActionCategories = 'New,Process,Report,Navigate';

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
                    Importance = Standard;
                    Visible = NoFieldVisible;

                    trigger OnAssistEdit()
                    begin
                        IF AssistEdit(xRec) THEN
                          CurrPage.UPDATE;
                    end;
                }
                field(Name; Name)
                {
                    AssistEdit = true;
                    ToolTip = 'Specifies the name of the contact. If the contact is a person, you can click the field to see the Name Details window.';
                    ApplicationArea = All;
                    Importance = Promoted;
                    ShowMandatory = true;

                    trigger OnAssistEdit()
                    var
                        Contact: Record Contact;
                    begin
                        IF "No." = '' THEN BEGIN
                          INSERT(TRUE);
                          COMMIT;
                        END;
                        Contact := Rec;
                        Contact.SETRECFILTER;
                        IF Contact.Type = Contact.Type::Person THEN BEGIN
                          CLEAR(NameDetails);
                          NameDetails.SETTABLEVIEW(Contact);
                          NameDetails.SETRECORD(Contact);
                          NameDetails.RUNMODAL;
                        END ELSE BEGIN
                          CLEAR(CompanyDetails);
                          CompanyDetails.SETTABLEVIEW(Contact);
                          CompanyDetails.SETRECORD(Contact);
                          CompanyDetails.RUNMODAL;
                        END;
                        Rec := Contact;
                        CurrPage.UPDATE(FALSE);
                    end;
                }
                field(Type; Type)
                {
                    ToolTip = 'Specifies the type of contact, either company or person.';
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        TypeOnAfterValidate;
                    end;
                }
                field("VAT Registration No."; "VAT Registration No.")
                {
                    Caption = 'Tax Registration (PIN) No.';
                    ToolTip = 'Specifies the contact''s VAT registration number. This field is valid for companies only.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                    Enabled = VATRegistrationNoEnable;

                    trigger OnDrillDown()
                    var
                        VATRegistrationLogMgt: Codeunit "VAT Registration Log Mgt.";
                    begin
                        VATRegistrationLogMgt.AssistEditContactVATReg(Rec);
                    end;
                }
                field("Company Name"; "Company Name")
                {
                    AssistEdit = true;
                    Caption = 'Registered Business Name';
                    ToolTip = 'Specifies the name of the company. If the contact is a person, Specifies the name of the company for which this contact works. This field is not editable.';
                    ApplicationArea = All;
                    Importance = Promoted;
                    Enabled = CompanyNameEnable;

                    trigger OnAssistEdit()
                    begin
                        LookupCompany;
                    end;
                }
                field("Company No."; "Company No.")
                {
                }
                field("onboarded Year"; "onboarded Year")
                {
                }
            }
            group(Control1902768601)
            {
                Caption = 'Communication';
                group(Control37)
                {
                    Caption = 'Address';
                    field(Address; Address)
                    {
                        ToolTip = 'Specifies the contact''s address.';
                        ApplicationArea = Basic, Suite;
                    }
                    field("Address 2"; "Address 2")
                    {
                        ToolTip = 'Specifies additional address information.';
                        ApplicationArea = Basic, Suite;
                    }
                    field("Post Code"; "Post Code")
                    {
                        ToolTip = 'Specifies the postal code.';
                        ApplicationArea = Basic, Suite;
                        Importance = Promoted;
                    }
                    field(City; City)
                    {
                        ToolTip = 'Specifies the city where the contact is located.';
                        ApplicationArea = Basic, Suite;
                    }
                    field("Country/Region Code"; "Country/Region Code")
                    {
                        ToolTip = 'Specifies the country/region of the address.';
                        ApplicationArea = Basic, Suite;
                    }
                    field(ShowMap; ShowMapLbl)
                    {
                        ToolTip = 'Specifies the contact''s address on your preferred map website.';
                        ApplicationArea = Basic, Suite;
                        Editable = false;
                        Style = StrongAccent;
                        StyleExpr = TRUE;
                        ShowCaption = false;

                        trigger OnDrillDown()
                        begin
                            CurrPage.UPDATE(TRUE);
                            DisplayMap;
                        end;
                    }
                }
                group(ContactDetails)
                {
                    Caption = 'Contact';
                    field("Phone No."; "Phone No.")
                    {
                        ToolTip = 'Specifies the contact''s phone number.';
                        ApplicationArea = Basic, Suite;
                    }
                    field("Mobile Phone No."; "Mobile Phone No.")
                    {
                        ToolTip = 'Specifies the contact''s mobile telephone number.';
                        ApplicationArea = Basic, Suite;
                    }
                    field("E-Mail"; "E-Mail")
                    {
                        ExtendedDatatype = EMail;
                        ToolTip = 'Specifies the email address of the contact.';
                        ApplicationArea = Basic, Suite;
                        Importance = Promoted;
                    }
                    field("Fax No."; "Fax No.")
                    {
                        ToolTip = 'Specifies the contact''s fax number.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                    }
                    field("Home Page"; "Home Page")
                    {
                        ToolTip = 'Specifies the contact''s web site.';
                        ApplicationArea = Basic, Suite;
                    }
                    field("Correspondence Type"; "Correspondence Type")
                    {
                        ToolTip = 'Specifies the preferred type of correspondence for the interaction. NOTE: If you use the Web client, you must not select the Hard Copy option because printing is not possible from the web client.';
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                    }
                    field("Language Code"; "Language Code")
                    {
                        ToolTip = 'Specifies the language that is used when translating specified text on documents to foreign business partner, such as an item description on an order confirmation.';
                        ApplicationArea = Basic, Suite;
                        Importance = Promoted;
                    }
                }
            }
            group(Control1907468901)
            {
                Caption = 'Foreign Trade';
                field("Currency Code"; "Currency Code")
                {
                    ToolTip = 'Specifies the currency code for the contact.';
                    ApplicationArea = Suite;
                    Importance = Promoted;
                    Enabled = CurrencyCodeEnable;
                }
                field("Territory Code"; "Territory Code")
                {
                    ToolTip = 'Specifies the territory code for the contact.';
                    ApplicationArea = RelationshipMgmt;
                    Importance = Additional;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control41; "Contact Picture")
            {
                SubPageLink = "No." = field("No.");
                ApplicationArea = Basic, Suite;
                Visible = NOT IsOfficeAddin;
            }
            part(Control31; "Contact Statistics FactBox")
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
            group(Action76)
            {
                Caption = 'C&ontact';
                Image = ContactPerson;
                group(Action82)
                {
                    Caption = 'Comp&any';
                    Enabled = CompanyGroupEnabled;
                    Image = Company;
                    action("Notify Procurement Department")
                    {
                        Promoted = true;
                        Image = Email;

                        trigger OnAction()
                        begin
                            Procurement.FnSendEmaiNotificationOnSupplierRegRequest(Rec);
                            Procurement.FnSendEmaiNotificationOnSupplierRegRequestAcknowledge(Rec)
                        end;
                    }
                    action(Action85)
                    {
                        Caption = 'Business Relations';
                        ToolTip = 'View or edit the contact''s business relations, such as customers, vendors, banks, lawyers, consultants, competitors, and so on.';
                        ApplicationArea = RelationshipMgmt;
                        Image = BusinessRelation;

                        trigger OnAction()
                        var
                            ContactBusinessRelationRec: Record "Contact Business Relation";
                        begin
                            TESTFIELD(Type,Type::Company);
                            ContactBusinessRelationRec.SETRANGE("Contact No.","Company No.");
                            PAGE.RUN(PAGE::"Contact Business Relations",ContactBusinessRelationRec);
                        end;
                    }
                    action(Action83)
                    {
                        Caption = 'Industry Groups';
                        ToolTip = 'View or edit the industry groups, such as Retail or Automobile, that the contact belongs to.';
                        ApplicationArea = RelationshipMgmt;
                        Image = IndustryGroups;

                        trigger OnAction()
                        var
                            ContactIndustryGroupRec: Record "Contact Industry Group";
                        begin
                            TESTFIELD(Type,Type::Company);
                            ContactIndustryGroupRec.SETRANGE("Contact No.","Company No.");
                            PAGE.RUN(PAGE::"Contact Industry Groups",ContactIndustryGroupRec);
                        end;
                    }
                    action(Action84)
                    {
                        Caption = 'Web Sources';
                        ToolTip = 'View a list of the web sites with information about the contact.';
                        ApplicationArea = RelationshipMgmt;
                        Image = Web;

                        trigger OnAction()
                        var
                            ContactWebSourceRec: Record "Contact Web Source";
                        begin
                            TESTFIELD(Type,Type::Company);
                            ContactWebSourceRec.SETRANGE("Contact No.","Company No.");
                            PAGE.RUN(PAGE::"Contact Web Sources",ContactWebSourceRec);
                        end;
                    }
                }
                group(Action80)
                {
                    Caption = 'P&erson';
                    Enabled = PersonGroupEnabled;
                    Image = User;
                    action(Action81)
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
                action(Action87)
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
                action(Action89)
                {
                    RunObject = page "Contact Picture";
                    Caption = '&Picture';
                    ToolTip = 'View or add a picture of the contact person or, for example, the company''s logo.';
                    ApplicationArea = Suite, RelationshipMgmt;
                    RunPageLink = "No." = field("No.");
                    Visible = ActionVisible;
                    Image = Picture;
                }
                action(Action90)
                {
                    RunObject = page "Rlshp. Mgt. Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    RunPageLink = "Table Name" = const(Contact), "No." = field("No."), "Sub No." = const(0);
                    Image = ViewComments;
                }
                group(Action91)
                {
                    Caption = 'Alternati&ve Address';
                    Image = Addresses;
                    action(Action92)
                    {
                        RunObject = page "Contact Alt. Address List";
                        Caption = 'Card';
                        ToolTip = 'View or change detailed information about the contact.';
                        ApplicationArea = Basic, Suite;
                        RunPageLink = "Contact No." = field("No.");
                        Image = EditLines;
                    }
                    action(Action93)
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
                Enabled = (Type <> Type::Company) AND ("Company No." <> '');
                action(CRMGotoContact)
                {
                    Caption = 'Contact';
                    ToolTip = 'Open the coupled Dynamics 365 for Sales contact.';
                    ApplicationArea = Suite;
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
                    Image = Refresh;

                    trigger OnAction()
                    var
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                    begin
                        CRMIntegrationManagement.UpdateOneNow(RECORDID);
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
                action(Action79)
                {
                    RunObject = page "Contact List";
                    Caption = 'Relate&d Contacts';
                    ToolTip = 'View a list of all contacts.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Company No." = field("Company No.");
                    Image = Users;
                }
                action(Action100)
                {
                    RunObject = page "Contact Segment List";
                    Caption = 'Segmen&ts';
                    ToolTip = 'View the segments that are related to the contact.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Contact No.", "Segment No.");
                    RunPageLink = "Contact Company No." = field("Company No."), "Contact No." = filter(<> ''), "Contact No." = field(filter("Lookup Contact No."));
                    Image = Segment;
                }
                action(Action86)
                {
                    RunObject = page "Contact Mailing Groups";
                    Caption = 'Mailing &Groups';
                    ToolTip = 'View or edit the mailing groups that the contact is assigned to, for example, for sending price lists or Christmas cards.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageLink = "Contact No." = field("No.");
                    Image = DistributionGroup;
                }
                action(Action99)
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
                action(Action63)
                {
                    Caption = 'Online Map';
                    ToolTip = 'View the address on an online map.';
                    ApplicationArea = Basic, Suite;
                    Image = Map;

                    trigger OnAction()
                    begin
                        DisplayMap;
                    end;
                }
                action("Office Customer/Vendor")
                {
                    Caption = 'Customer/Vendor';
                    ToolTip = 'View the related customer, vendor, or bank account.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = IsOfficeAddin;
                    Image = ContactReference;
                    PromotedCategory = Category4;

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
                action(Action96)
                {
                    RunObject = page "Task List";
                    Caption = 'T&asks';
                    ToolTip = 'View all marketing tasks that involve the contact person.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Contact Company No.", Date, "Contact No.", Closed);
                    RunPageLink = "Contact Company No." = field("Company No."), "Contact No." = field(filter("Lookup Contact No.")), "System To-do Type" = filter("Contact Attendee");
                    Image = TaskList;
                }
                action(Action3)
                {
                    RunObject = page "Opportunity List";
                    Caption = 'Oppo&rtunities';
                    ToolTip = 'View the sales opportunities that are handled by salespeople for the contact. Opportunities must involve a contact and can be linked to campaigns.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Contact Company No.", "Contact No.");
                    RunPageLink = "Contact Company No." = field("Company No."), "Contact No." = filter(<> ''), "Contact No." = field(filter("Lookup Contact No."));
                    Image = OpportunityList;
                }
                action(Action42)
                {
                    RunObject = page "Postponed Interactions";
                    Caption = 'Postponed &Interactions';
                    ToolTip = 'View postponed interactions for the contact.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Contact Company No.", Date, "Contact No.", Canceled, "Initiated By", "Attempt Failed");
                    RunPageLink = "Contact Company No." = field("Company No."), "Contact No." = filter(<> ''), "Contact No." = field(filter("Lookup Contact No."));
                    Visible = ActionVisible;
                    Image = PostponedInteractions;
                }
            }
            group(Action9)
            {
                Caption = 'Documents';
                Image = Documents;
                action(SalesQuotes)
                {
                    RunObject = page "Sales Quotes";
                    Caption = 'Sales &Quotes';
                    ToolTip = 'View sales quotes that exist for the contact.';
                    ApplicationArea = Basic, Suite;
                    RunPageView = sorting("Document Type", "Sell-to Contact No.");
                    RunPageLink = "Sell-to Contact No." = field("No.");
                    Promoted = true;
                    Image = Quote;
                    PromotedCategory = Process;
                }
            }
            group(Action11)
            {
                Caption = 'History';
                Image = History;
                action(Action95)
                {
                    RunObject = page "Interaction Log Entries";
                    ShortcutKey = 'Ctrl+F7';
                    Caption = 'Interaction Log E&ntries';
                    ToolTip = 'View a list of the interactions that you have logged, for example, when you create an interaction, print a cover sheet, a sales order, and so on.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageView = sorting("Contact Company No.", Date, "Contact No.", Canceled, "Initiated By", "Attempt Failed");
                    RunPageLink = "Contact Company No." = field("Company No."), "Contact No." = filter(<> ''), "Contact No." = field(filter("Lookup Contact No."));
                    Image = InteractionLog;
                }
                action(Action88)
                {
                    RunObject = page "Contact Statistics";
                    ShortcutKey = 'F7';
                    Caption = 'Statistics';
                    ToolTip = 'View statistical information, such as the value of posted entries, for the record.';
                    ApplicationArea = RelationshipMgmt;
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    Image = Statistics;
                    PromotedCategory = Process;
                }
            }
        }
        area(Processing)
        {
            group(Action75)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(Action102)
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
                action(Action103)
                {
                    Caption = 'Print Cover &Sheet';
                    ToolTip = 'View cover sheets to send to your contact.';
                    ApplicationArea = RelationshipMgmt;
                    Image = PrintCover;

                    trigger OnAction()
                    var
                        Cont: Record Contact;
                    begin
                        Cont := Rec;
                        Cont.SETRECFILTER;
                        REPORT.RUN(REPORT::"Contact - Cover Sheet",TRUE,FALSE,Cont);
                    end;
                }
                group(Action105)
                {
                    Caption = 'Create as';
                    Image = CustomerContact;
                    action(CreateCustomer)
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
                    action(CreateVendor)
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
                    action(CreateBank)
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
                group(Action109)
                {
                    Caption = 'Link with existing';
                    Visible = ActionVisible;
                    Image = Links;
                    action(Action110)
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
                    action(Action111)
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
                    action(Action112)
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
                action(Action153)
                {
                    Ellipsis = true;
                    Caption = 'Apply Template';
                    ToolTip = 'Select a defined template to quickly create a new record.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = ApplyTemplate;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ConfigTemplateMgt: Codeunit "Config. Template Management";
                        RecRef: RecordRef;
                    begin
                        RecRef.GETTABLE(Rec);
                        ConfigTemplateMgt.UpdateFromTemplateSelection(RecRef);
                    end;
                }
                action(MergeDuplicate)
                {
                    AccessByPermission = tabledata "Merge Duplicates Buffer" = RIMD;
                    Ellipsis = true;
                    Caption = 'Merge With';
                    ToolTip = 'Merge two contact records into one. Before merging, review which field values you want to keep or override. The merge action cannot be undone.';
                    ApplicationArea = Basic, Suite;
                    Image = ItemSubstitution;

                    trigger OnAction()
                    var
                        TempMergeDuplicatesBuffer: Record "Merge Duplicates Buffer" temporary;
                    begin
                        TempMergeDuplicatesBuffer.Show(DATABASE::Contact,"No.");
                    end;
                }
                action(CreateAsCustomer)
                {
                    Caption = 'Create as Customer';
                    ToolTip = 'Create a new customer based on this contact.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = IsOfficeAddin;
                    Image = Customer;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        CreateCustomerFromTemplate(ChooseNewCustomerTemplate);
                    end;
                }
                action(CreateAsVendor)
                {
                    Caption = 'Create as Vendor';
                    ToolTip = 'Create a new vendor based on this contact.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = IsOfficeAddin;
                    Image = Vendor;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        CreateVendor;
                    end;
                }
            }
            action(Action77)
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
            action(Action6)
            {
                RunObject = page "Opportunity Card";
                Caption = 'Create Opportunity';
                ToolTip = 'Register a sales opportunity for the contact.';
                ApplicationArea = RelationshipMgmt;
                RunPageLink = "Contact No." = field("No."), "Contact Company No." = field("Company No.");
                Promoted = true;
                Visible = false;
                PromotedIsBig = true;
                Image = NewOpportunity;
                PromotedCategory = Process;
                RunPageMode = Create;
            }
        }
        area(Reporting)
        {
            action(ContactCoverSheet)
            {
                Caption = 'Contact Cover Sheet';
                ToolTip = 'Print or save cover sheets to send to one or more of your contacts.';
                ApplicationArea = RelationshipMgmt;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;

                trigger OnAction()
                var
                    Contact: Record Contact;
                    ContactCoverSheetReportID: Integer;
                begin
                    Contact := Rec;
                    Contact.SETRECFILTER;
                    ContactCoverSheetReportID := REPORT::"Contact Cover Sheet";
                    OnBeforePrintContactCoverSheet(ContactCoverSheetReportID);
                    REPORT.RUN(ContactCoverSheetReportID,TRUE,FALSE,Contact);
                end;
            }
        }
    }

    var
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
        CompanyDetails: Page "Company Details";
        NameDetails: Page "Name Details";
        IntegrationCustomerNo: Code[20];
        CurrencyCodeEnable: Boolean;
        VATRegistrationNoEnable: Boolean;
        CompanyNameEnable: Boolean;
        OrganizationalLevelCodeEnable: Boolean;
        CompanyGroupEnabled: Boolean;
        PersonGroupEnabled: Boolean;
        CRMIntegrationEnabled: Boolean;
        CRMIsCoupledToRecord: Boolean;
        IsOfficeAddin: Boolean;
        ActionVisible: Boolean;
        ShowMapLbl: Label 'Show Map';
        NoFieldVisible: Boolean;
        ParentalConsentReceivedEnable: Boolean;
        Procurement: Codeunit "Procurement Processing";

    local procedure EnableFields()
    begin
        CompanyGroupEnabled := Type = Type::Company;
        PersonGroupEnabled := Type = Type::Person;
        CurrencyCodeEnable := Type = Type::Company;
        VATRegistrationNoEnable := Type = Type::Company;
        CompanyNameEnable := Type = Type::Person;
        OrganizationalLevelCodeEnable := Type = Type::Person;
    end;

    local procedure IntegrationFindCustomerNo()
    var
        ContactBusinessRelation: Record "Contact Business Relation";
    begin
        ContactBusinessRelation.SETCURRENTKEY("Link to Table","Contact No.");
        ContactBusinessRelation.SETRANGE("Link to Table",ContactBusinessRelation."Link to Table"::Customer);
        ContactBusinessRelation.SETRANGE("Contact No.","Company No.");
        IF ContactBusinessRelation.FINDFIRST THEN BEGIN
          IntegrationCustomerNo := ContactBusinessRelation."No.";
        END ELSE
          IntegrationCustomerNo := '';
    end;

    local procedure TypeOnAfterValidate()
    begin
        EnableFields;
    end;

    local procedure SetNoFieldVisible()
    var
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
    begin
        NoFieldVisible := DocumentNoVisibility.ContactNoIsVisible;
    end;

    local procedure SetParentalConsentReceivedEnable()
    begin
        IF Minor THEN
          ParentalConsentReceivedEnable := TRUE
        ELSE BEGIN
          "Parental Consent Received" := FALSE;
          ParentalConsentReceivedEnable := FALSE;
        END;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePrintContactCoverSheet(var ContactCoverSheetReportID: Integer)
    begin
    end;

    trigger OnInit()
    var
        ClientTypeManagement: Codeunit "Client Type Management";
    begin
        OrganizationalLevelCodeEnable := TRUE;
        CompanyNameEnable := TRUE;
        VATRegistrationNoEnable := TRUE;
        CurrencyCodeEnable := TRUE;
        ActionVisible := ClientTypeManagement.GetCurrentClientType = CLIENTTYPE::Windows;
        "Portal Request":=TRUE;
    end;

    trigger OnOpenPage()
    var
        OfficeManagement: Codeunit "Office Management";
    begin
        "Portal Request":=TRUE;
        IsOfficeAddin := OfficeManagement.IsAvailable;
        CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
        SetNoFieldVisible;
        SetParentalConsentReceivedEnable;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        Contact: Record Contact;
    begin
        "Portal Request":=TRUE;

        IF GETFILTER("Company No.") <> '' THEN BEGIN
          "Company No." := GETRANGEMAX("Company No.");
          Type := Type::Person;
          Contact.GET("Company No.");
          InheritCompanyToPersonData(Contact);
        END;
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

        xRec := Rec;
        EnableFields;

        IF Type = Type::Person THEN
          IntegrationFindCustomerNo
        ELSE
          IntegrationCustomerNo := '';
    end;
}
