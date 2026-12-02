page 80000 "Legal Entity Card"
{
    Caption = 'Legal Entity Card';
    ApplicationArea = Basic, Suite;
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = "Company Information";
    PageType = Card;
    UsageCategory = Tasks;
    AdditionalSearchTerms = 'change experience,suite,user interface';
    PromotedActionCategories = 'New,Process,Report,Application Settings,System Settings,Currencies,Codes,Regional Settings';

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                field(Name; Name)
                {
                    ToolTip = 'Specifies the company''s name and corporate form. For example, Inc. or Ltd.';
                    ApplicationArea = Basic, Suite;
                    ShowMandatory = true;
                }
                field(Address; Address)
                {
                    ToolTip = 'Specifies the company''s address.';
                    ApplicationArea = Basic, Suite;
                    ShowMandatory = true;
                }
                field("Address 2"; "Address 2")
                {
                    ToolTip = 'Specifies additional address information.';
                    ApplicationArea = Basic, Suite;
                }
                field(City; City)
                {
                    ToolTip = 'Specifies the company''s city.';
                    ApplicationArea = Basic, Suite;
                    ShowMandatory = true;
                }
                field(County; County)
                {
                    ToolTip = 'Specifies the state, province or county of the company''s address.';
                    ApplicationArea = Basic, Suite;
                    Visible = CountyVisible;
                }
                field("Post Code"; "Post Code")
                {
                    ToolTip = 'Specifies the postal code.';
                    ApplicationArea = Basic, Suite;
                    ShowMandatory = true;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                    ToolTip = 'Specifies the country/region of the address.';
                    ApplicationArea = Basic, Suite;
                    ShowMandatory = true;
                }
                field("Contact Person"; "Contact Person")
                {
                    Caption = 'Contact Name';
                    ToolTip = 'Specifies the name of the contact person in your company.';
                    ApplicationArea = Basic, Suite;
                }
                field("Phone No."; "Phone No.")
                {
                    ToolTip = 'Specifies the company''s telephone number.';
                    ApplicationArea = Basic, Suite;
                }
                field("VAT Registration No."; "VAT Registration No.")
                {
                    Caption = 'KRA PIN';
                    ToolTip = 'Specifies the company''s VAT registration number.';
                    ApplicationArea = Basic, Suite;
                }
                field(GLN; GLN)
                {
                    ToolTip = 'Specifies your company in connection with electronic document exchange.';
                    ApplicationArea = Basic, Suite;
                }
                field("Industrial Classification"; "Industrial Classification")
                {
                    ToolTip = 'Specifies the company''s industrial classification code.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field(Picture; Picture)
                {
                    ToolTip = 'Specifies the picture that has been set up for the company, such as a company logo.';
                    ApplicationArea = Basic, Suite;

                    trigger OnValidate()
                    begin
                        CurrPage.SAVERECORD;
                    end;
                }
                field("N.S.SF. No."; "N.S.SF. No.")
                {
                }
                field(RubberStamp; RubberStamp)
                {
                    Caption = 'RubberStamp';
                }
                field(Vision; Vision)
                {
                    MultiLine = true;
                }
                field(Mission; Mission)
                {
                    MultiLine = true;
                }
                field(Motto; Motto)
                {
                    MultiLine = true;
                }
                field("Headed By"; "Headed By")
                {
                }
                field("Current Head"; "Current Head")
                {
                }
            }
            group(Control1902768601)
            {
                Caption = 'Communication';
                field("Phone No.2"; "Phone No.")
                {
                    ToolTip = 'Specifies the company''s telephone number.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("Fax No."; "Fax No.")
                {
                    ToolTip = 'Specifies the company''s fax number.';
                    ApplicationArea = Basic, Suite;
                    Importance = Additional;
                }
                field("E-Mail"; "E-Mail")
                {
                    ToolTip = 'Specifies the company''s email address.';
                    ApplicationArea = Basic, Suite;
                }
                field("Home Page"; "Home Page")
                {
                    ToolTip = 'Specifies your company''s web site.';
                    ApplicationArea = Basic, Suite;
                }
                field("IC Partner Code"; ICSetup."IC Partner Code")
                {
                    ToolTip = 'Specifies your company''s intercompany partner code.';
                    ApplicationArea = Intercompany;
                    Importance = Additional;
                    trigger OnValidate()
                    begin
                        ICSetup.Modify(true);
                    end;
                }
                field("IC Inbox Type"; ICSetup."IC Inbox Type")
                {
                    ToolTip = 'Specifies what type of intercompany inbox you have, either File Location or Database.';
                    ApplicationArea = Intercompany;
                    Importance = Additional;
                    trigger OnValidate()
                    begin
                        ICSetup.Modify(true);
                    end;
                }
                field("IC Inbox Details"; ICSetup."IC Inbox Details")
                {
                    ToolTip = 'Specifies details about the location of your intercompany inbox, which can transfer intercompany transactions into your company.';
                    ApplicationArea = Intercompany;
                    Importance = Additional;
                    trigger OnValidate()
                    begin
                        ICSetup.Modify(true);
                    end;
                }
                field("Auto. Send Transactions"; ICSetup."Auto. Send Transactions")
                {
                    ToolTip = 'Specifies that as soon as transactions arrive in the intercompany outbox, they will be sent to the intercompany partner.';
                    ApplicationArea = Intercompany;
                    Importance = Additional;
                    trigger OnValidate()
                    begin
                        ICSetup.Modify(true);
                    end;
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
            action("Core Values")
            {
                RunObject = page "Core Values";
                Promoted = true;
                Image = ValueLedger;
                PromotedCategory = Process;
            }
            separator(Action11)
            {
            }
            action("Core Mandate")
            {
                RunObject = page "Core Mandates";
                Promoted = true;
                Image = Hierarchy;
                PromotedCategory = Process;
            }
            separator(Action13)
            {
            }
            action(Action9)
            {
                RunObject = page "Responsibility Center List";
                Caption = 'Responsibility Centers';
                ToolTip = 'Set up responsibility centers to administer business operations that cover multiple locations, such as a sales offices or a purchasing departments.';
                ApplicationArea = Advanced;
                Promoted = true;
                Image = Position;
                PromotedCategory = Category4;
            }
            separator(Action12)
            {
            }
            action("Annual Reporting Codes")
            {
                RunObject = page "Annual Reporting Codes";
                Promoted = true;
                Image = AccountingPeriods;
                PromotedCategory = Category4;
            }
            separator(Action16)
            {
            }
            action("Partners & Collaborators")
            {
                RunObject = page "Stakeholder Groups";
                Promoted = true;
                Image = ContactPerson;
                PromotedCategory = Category5;
            }
            separator(Action18)
            {
            }
            action("Staff Profile")
            {
                RunObject = page "Employee List-P";
                Promoted = true;
                Image = Employee;
                PromotedCategory = Category6;
            }
            separator(Action23)
            {
            }
            action("Grants Profile")
            {
                RunObject = page "Grant Funding Application List";
                Promoted = true;
                Image = Grid;
                PromotedCategory = Category6;
            }
            separator(Action24)
            {
            }
            action("Project profile")
            {
                RunObject = page "Job List";
                Promoted = true;
                Image = Job;
                PromotedCategory = Category7;
            }
            separator(Action25)
            {
            }
            action("Research Programs")
            {
                RunObject = page "Research Program List";
                Promoted = true;
                Image = Planning;
                PromotedCategory = Category7;
            }
        }
    }

    var
        EnvironmentInformationBC29: Codeunit "Environment Information";
        CustomizedCalEntry: Record "Customized Calendar Entry";
        CustomizedCalendar: Record "Customized Calendar Change";
        CalendarMgmt: Codeunit "Calendar Management";
        CompanyInformationMgt: Codeunit "Company Information Mgt.";
        FormatAddress: Codeunit "Format Address";
        PermissionManager: Codeunit "Permission Manager";
        Experience: Text;
        SystemIndicatorText: Text[250];
        SystemIndicatorTextEditable: Boolean;
        IBANMissing: Boolean;
        BankBranchNoOrAccountNoMissing: Boolean;
        IsSaaS: Boolean;
        BankAcctPostingGroup: Code[20];
        CountyVisible: Boolean;

    local procedure UpdateSystemIndicator()
    var
        IndicatorStyle: Option;
    begin
        GetSystemIndicator(SystemIndicatorText,IndicatorStyle); // IndicatorStyle is not used
        SystemIndicatorTextEditable := CurrPage.EDITABLE AND ("System Indicator" = "System Indicator"::Custom);
    end;

    local procedure SystemIndicatorTextOnAfterVali()
    begin
        UpdateSystemIndicator
    end;

    local procedure SystemIndicatorOnAfterValidate()
    begin
        UpdateSystemIndicator
    end;

    local procedure SetShowMandatoryConditions()
    begin
        BankBranchNoOrAccountNoMissing := ("Bank Branch No." = '') OR ("Bank Account No." = '');
        IBANMissing := IBAN = ''
    end;

    local procedure RestartSession()
    var
        SessionSetting: SessionSettings;
    begin
        SessionSetting.INIT;
        SessionSetting.REQUESTSESSIONUPDATE(FALSE);
    end;

    trigger OnInit()
    var
        ApplicationAreaMgmtFacade: Codeunit "Application Area Mgmt. Facade";
    begin
        SetShowMandatoryConditions;
        IsSaaS := EnvironmentInformationBC29.IsSaaS();
    end;

    var
        ICSetup: Record "IC Setup";

    trigger OnOpenPage()
    var
        ApplicationAreaMgmtFacade: Codeunit "Application Area Mgmt. Facade";
    begin
        RESET;
        IF NOT GET THEN BEGIN
          INIT;
          INSERT;
        END;

        if not ICSetup.Get() then begin
            ICSetup.Init();
            ICSetup.Insert();
        end;

        CountyVisible := FormatAddress.UseCounty("Country/Region Code");

        ApplicationAreaMgmtFacade.GetExperienceTierCurrentCompany(Experience);
    end;

    trigger OnClosePage()
    var
        ApplicationAreaMgmtFacade: Codeunit "Application Area Mgmt. Facade";
    begin
        IF ApplicationAreaMgmtFacade.SaveExperienceTierCurrentCompany(Experience) THEN
          RestartSession;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdateSystemIndicator;
    end;
}
