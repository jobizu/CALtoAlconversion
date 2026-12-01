page 65000 "Research Center Card"
{
    Caption = 'Research Center Card';
    SourceTable = "Research Center";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                field(Code; Code)
                {
                    ToolTip = 'Specifies the responsibility center code.';
                    ApplicationArea = Location;
                }
                field(Name; Name)
                {
                    ToolTip = 'Specifies the name.';
                    ApplicationArea = Location;
                }
                field(Address; Address)
                {
                    ToolTip = 'Specifies the address associated with the responsibility center.';
                    ApplicationArea = Location;
                }
                field("Address 2"; "Address 2")
                {
                    ToolTip = 'Specifies additional address information.';
                    ApplicationArea = Location;
                }
                field("Post Code"; "Post Code")
                {
                    ToolTip = 'Specifies the postal code.';
                    ApplicationArea = Location;
                }
                field(City; City)
                {
                    ToolTip = 'Specifies the city where the responsibility center is located.';
                    ApplicationArea = Location;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                    ToolTip = 'Specifies the country/region of the address.';
                    ApplicationArea = Location;
                }
                field(Contact; Contact)
                {
                    ToolTip = 'Specifies the name of the person you regularly contact. ';
                    ApplicationArea = Location;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    ToolTip = 'Specifies the code for the global dimension that is linked to the record or entry for analysis purposes. Two global dimensions, typically for the company''s most important activities, are available on all cards, documents, reports, and lists.';
                    ApplicationArea = Dimensions;
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    ToolTip = 'Specifies the code for the global dimension that is linked to the record or entry for analysis purposes. Two global dimensions, typically for the company''s most important activities, are available on all cards, documents, reports, and lists.';
                    ApplicationArea = Dimensions;
                }
                field("Location Code"; "Location Code")
                {
                    ToolTip = 'Specifies the location of the responsibility center.';
                    ApplicationArea = Location;
                }
                field(ShowMap; ShowMapLbl)
                {
                    ToolTip = 'Specifies the customer''s address on your preferred map website.';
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
            group(Control1902768601)
            {
                Caption = 'Communication';
                field("Phone No."; "Phone No.")
                {
                    ToolTip = 'Specifies the responsibility center''s phone number.';
                    ApplicationArea = Location;
                }
                field("Fax No."; "Fax No.")
                {
                    ToolTip = 'Specifies the fax number of the responsibility center.';
                    ApplicationArea = Location;
                }
                field("E-Mail"; "E-Mail")
                {
                    ExtendedDatatype = EMail;
                    ToolTip = 'Specifies the email address of the responsibility center.';
                    ApplicationArea = Location;
                }
                field("Home Page"; "Home Page")
                {
                    ToolTip = 'Specifies the responsibility center''s web site.';
                    ApplicationArea = Location;
                }
            }
            group("[ Research]")
            {
                field("Research Center?"; "Research Center?")
                {
                }
                field("Center Director"; "Center Director")
                {
                }
                field("Center Director Name"; "Center Director Name")
                {
                    Editable = false;
                }
                group("Overview Details")
                {
                    field(Overview; WorkDescription)
                    {
                        Caption = 'Overview';
                        MultiLine = true;

                        trigger OnValidate()
                        begin
                            SetWorkDescription(WorkDescription);
                        end;
                    }
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(Control35; "Research Center Factbox")
            {
                SubPageLink = Code = field(Code);
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action34)
            {
                Caption = '&Resp. Ctr.';
                Image = Dimensions;
                action(Action30)
                {
                    RunObject = page "Default Dimensions";
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Dimensions;
                    RunPageLink = "Table ID" = const(5714), "No." = field(Code);
                    Image = Dimensions;
                }
                action("Copy Company Address")
                {
                    Promoted = true;
                    Image = Copy;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        IF Code='' THEN
                          ERROR(Text0001,Code);
                          CompInfo.GET();
                           Address:=CompInfo.Address;
                           "Address 2":=CompInfo."Address 2";
                           "Post Code":=CompInfo."Post Code";
                           City:=CompInfo.City;
                           "Country/Region Code":=CompInfo."Country/Region Code";
                           MODIFY;

                         MESSAGE(Text0002);
                    end;
                }
                action("Staff Profile")
                {
                    RunObject = page "Employee List-P";
                    RunPageLink = "Research Center" = field(Code);
                    Promoted = true;
                    Image = Employee;
                    PromotedCategory = Process;
                }
                action("Grants Profile")
                {
                    RunObject = page "Grant Funding Application List";
                    RunPageLink = "Research Center" = field(Code);
                    Promoted = true;
                    Image = Grid;
                    PromotedCategory = Process;
                }
                action("Project profile")
                {
                    RunObject = page "Job List";
                    RunPageLink = "Research Center" = field(Code);
                    Promoted = true;
                    Image = Job;
                    PromotedCategory = Category4;
                }
                action("Sub Centers")
                {
                    RunObject = page "Research Sub-Center List";
                    RunPageLink = "Research Centre" = field(Code);
                    Promoted = true;
                    Image = Skills;
                    PromotedCategory = Category4;
                }
                action("Research Programs")
                {
                    RunObject = page "Research Center Programs List";
                    RunPageLink = "Center Code" = field(Code);
                    Promoted = true;
                    Image = Planning;
                    PromotedCategory = Category4;
                }
                action("Research Infrastructure")
                {
                    RunObject = page "Research Infrastructure List";
                    RunPageLink = "Center Code" = field(Code);
                    Promoted = true;
                    Image = FixedAssets;
                    PromotedCategory = Category5;
                }
                action("Fixed Assets")
                {
                    RunObject = page "Fixed Asset List";
                    RunPageLink = "Research Center" = field(Code);
                    Promoted = true;
                    Image = FixedAssets;
                    PromotedCategory = Category5;
                }
                action(Statistics)
                {
                    RunObject = page "Research Center Statistics";
                    RunPageLink = Code = field(Code);
                    Promoted = true;
                    Image = Statistics;
                    PromotedCategory = Category5;
                }
            }
        }
        area(Reporting)
        {
            group(Action38)
            {
                action("Research Centers")
                {
                    RunObject = report "Research Center List";
                    Image = report;
                }
                action("Research Centers Profile")
                {
                    Image = report;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        ResearchCenter.RESET;
                        ResearchCenter.SETRANGE(Code,Code);
                        IF ResearchCenter.FIND('-') THEN BEGIN
                          REPORT.RUN(65010,TRUE,TRUE,ResearchCenter);
                        END;
                    end;
                }
                separator(Action43)
                {
                }
                action("Center Grant Profile")
                {
                    Image = report;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        ResearchCenter.RESET;
                        ResearchCenter.SETRANGE(Code,Code);
                        IF ResearchCenter.FIND('-') THEN BEGIN
                          REPORT.RUN(65011,TRUE,TRUE,ResearchCenter);
                        END;
                    end;
                }
                action("Center Projects Profile")
                {
                    Image = report;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        ResearchCenter.RESET;
                        ResearchCenter.SETRANGE(Code,Code);
                        IF ResearchCenter.FIND('-') THEN BEGIN
                          REPORT.RUN(65012,TRUE,TRUE,ResearchCenter);
                        END;
                    end;
                }
                separator(Action44)
                {
                }
                action("Fixed Assets List")
                {
                    Image = report;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        ResearchCenter.RESET;
                        ResearchCenter.SETRANGE(Code,Code);
                        IF ResearchCenter.FIND('-') THEN BEGIN
                          REPORT.RUN(65013,TRUE,TRUE,ResearchCenter);
                        END;
                    end;
                }
            }
        }
    }

    var
        CompInfo: Record "Company Information";
        Text0001: Label 'Research Code %1 should not be blank';
        Text0002: Label 'Details updated successfully';
        WorkDescription: Text;
        ShowMapLbl: Label 'Show on Map';
        ResearchCenter: Record "Research Center";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        /*OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(RECORDID);*/
    end;

    trigger OnAfterGetRecord()
    begin
        SetControlAppearance;
        WorkDescription := GetWorkDescription;
    end;
}
