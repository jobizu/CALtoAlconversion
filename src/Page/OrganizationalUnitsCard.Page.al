page 80008 "Organizational Units  Card"
{
    Caption = 'Organizational Units  Card';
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
                action("Core Mandate")
                {
                    RunObject = page "Core Mandate";
                    Promoted = true;
                    Image = Hierarchy;
                    PromotedCategory = Process;
                }
                action("Core Strategic Plans")
                {
                    RunObject = page "Corporate Strategic Plans";
                    Promoted = true;
                    Image = Planning;
                    PromotedCategory = Process;
                }
                action("Performance Contracts")
                {
                }
                action("Direct Reports")
                {
                }
                action("Indirect Reports")
                {
                }
                action("Staff Profile")
                {
                }
            }
        }
    }
}
