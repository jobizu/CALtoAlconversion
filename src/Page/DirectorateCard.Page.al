page 80015 "Directorate Card"
{
    Caption = 'Directorate Card';
    SourceTable = "Responsibility Center";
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
                    MultiLine = true;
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
                field("Operating Unit Type"; "Operating Unit Type")
                {
                    Editable = false;
                }
                field("Direct Reports To"; "Direct Reports To")
                {
                }
                field("Indirect Reports To"; "Indirect Reports To")
                {
                }
                field("Hierarchical  Level ID"; "Hierarchical  Level ID")
                {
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
                field("Headed By (Title)"; "Headed By (Title)")
                {
                }
                field("Current Head"; "Current Head")
                {
                }
                field("Blocked?"; "Blocked?")
                {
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
            }
            action("Core Values")
            {
                RunObject = page "Core Values";
                Promoted = true;
                Image = ValueLedger;
                PromotedCategory = Process;
            }
            separator(Action23)
            {
            }
            action("Core Mandate")
            {
                RunObject = page "Core Mandates";
                Promoted = true;
                Image = Hierarchy;
                PromotedCategory = Process;
            }
            separator(Action21)
            {
            }
            action(Action22)
            {
                RunObject = page "Responsibility Center List";
                Caption = 'Responsibility Centers';
                ToolTip = 'Set up responsibility centers to administer business operations that cover multiple locations, such as a sales offices or a purchasing departments.';
                ApplicationArea = Advanced;
                Promoted = true;
                Image = Position;
                PromotedCategory = Category4;
            }
            separator(Action17)
            {
            }
            action("Annual Reporting Codes")
            {
                RunObject = page "Annual Reporting Codes";
                Promoted = true;
                Image = AccountingPeriods;
                PromotedCategory = Category4;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Operating Unit Type":="Operating Unit Type"::Directorate;
    end;
}
