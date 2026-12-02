page 59001 "Fleet Vehicle Card"
{
    DeleteAllowed = false;
    SourceTable = "Fleet Vehicles.";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                }
                field("Registration No."; "Registration No.")
                {
                    Enabled = true;
                    LookupPageId = "Fixed Asset List";
                }
                field(Type; Type)
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    Enabled = true;
                    Editable = true;
                }
                field("Serial No."; "Serial No.")
                {
                    Enabled = false;
                }
                field("Search Description"; "Search Description")
                {
                    Editable = false;
                }
                field("Responsible Employee"; "Responsible Employee")
                {
                }
                field(Inactive; Inactive)
                {
                }
                field(Blocked; Blocked)
                {
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                }
                field("Research Center"; "Research Center")
                {
                }
            }
            group(Posting)
            {
                field("FA Class Code"; "FA Class Code")
                {
                    Editable = false;
                }
                field("FA Subclass Code"; "FA Subclass Code")
                {
                    Editable = false;
                }
                field("FA Location Code"; "FA Location Code")
                {
                    Editable = false;
                }
                field("Budgeted Asset"; "Budgeted Asset")
                {
                    Editable = false;
                }
            }
            group(Maintenance)
            {
                field("Vendor No."; "Vendor No.")
                {
                    Editable = false;
                }
                field("Maintenance Vendor No."; "Maintenance Vendor No.")
                {
                    Editable = false;
                }
                field("Next Service Date"; "Next Service Date")
                {
                }
                field("Warranty Date"; "Warranty Date")
                {
                }
                field(Insured; Insured)
                {
                }
                field("Under Maintenance"; "Under Maintenance")
                {
                }
            }
            group("Vehicle Details")
            {
                field(Make; Make)
                {
                    LookupPageId = "Vehicle Make List";
                }
                field(Model; Model)
                {
                    LookupPageId = "Vehicle Model List";
                    DrillDownPageId = "Vehicle Model List";
                }
                field("Year Of Manufacture"; "Year Of Manufacture")
                {
                }
                field("Country Of Origin"; "Country Of Origin")
                {
                }
                field(Ownership; Ownership)
                {
                }
                field("Body Color"; "Body Color")
                {
                }
                field("Interior Color"; "Interior Color")
                {
                }
                field("Chassis Serial No."; "Chassis Serial No.")
                {
                }
                field("Engine Serial No."; "Engine Serial No.")
                {
                }
                field("Ignition Key Code"; "Ignition Key Code")
                {
                }
                field("Door Key Code"; "Door Key Code")
                {
                }
                field("Tare Weight"; "Tare Weight")
                {
                }
                field("Fuel Card No"; "Fuel Card No")
                {
                }
                field("Fuel Card Pin"; "Fuel Card Pin")
                {
                }
                field("Maximum Tonnage(Kgs)"; "Vehicle Limit")
                {
                    Editable = true;
                }
            }
            group("Drive Train")
            {
                field("Horse Power"; "Horse Power")
                {
                }
                field(Cylinders; Cylinders)
                {
                }
                field("Tire Size Rear"; "Tire Size Rear")
                {
                }
                field("Tire Size Front"; "Tire Size Front")
                {
                }
            }
            group("Millage/Hrs Worked Details")
            {
                field("Readings Based On"; "Readings Based On")
                {
                }
                field("Start Reading"; "Start Reading")
                {
                }
                field("Current Reading"; "Current Reading")
                {
                }
                field("Fuel Type"; "Fuel Type")
                {
                }
            }
            group("Insurance Details")
            {
                field("Licensing Company"; "Licensing Company")
                {
                }
                field("Date of Last Insurance"; "Date of Last Insurance")
                {
                }
                field("Expiry Date"; "Expiry Date")
                {
                }
                field("Licensing Details"; "Licensing Details")
                {
                }
            }
            part(Control1000000069; "Vehicle Accidents")
            {
                SubPageLink = RegNo = field("Registration No.");
                Caption = 'Vehicle Incidents/Occurrence';
            }
            part(Control1000000049; "Approved Transport Requests")
            {
                SubPageLink = "Vehicle Allocated" = field("Registration No.");
            }
            part(Control1000000050; "Fuel and Maintenance List")
            {
                SubPageLink = "Vehicle Reg No" = field("Registration No.");
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Maintenance Ledger Entries")
            {
                RunObject = page "Maintenance Ledger Entries";
                Promoted = true;
                Image = LedgerEntries;
            }
            action(Comments)
            {
                RunObject = page "Comment Sheet";
                Promoted = true;
            }
            action(Picture)
            {
                Promoted = true;
                Image = Picture;
            }
            action("Maintenance Registration")
            {
                RunObject = page "Maintenance Registration";
                Promoted = true;
                Image = Register;
            }
            action(Statistics)
            {
                Promoted = true;
                Image = Statistics;
            }
            action("Main Asset Components")
            {
                Promoted = true;
                Image = Components;
            }
            action("Total Value Insured")
            {
                RunObject = page "Total Value Insured";
                Promoted = true;
                Image = ValueLedger;
            }
            // BC29: Page 'Missing Page 52018565' is missing
            // action("Allocate to Departments")
            // {
                // RunObject = page "Missing Page 52018565";
                // Promoted = true;
                // Image = Dimension;
            // }
            action("Create Plan")
            {
            }
        }
    }
}
