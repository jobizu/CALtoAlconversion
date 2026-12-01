page 59000 "Fleet Vehicles List"
{
    DeleteAllowed = false;
    SourceTable = "Fleet Vehicles.";
    PageType = List;
    CardPageId = "Fleet Vehicle Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                    LookupPageId = "Fixed Asset List-flt";
                }
                field(Description; Description)
                {
                }
                field("Registration No."; "Registration No.")
                {
                }
                field("Search Description"; "Search Description")
                {
                }
                field("Description 2"; "Description 2")
                {
                }
                field("FA Class Code"; "FA Class Code")
                {
                }
                field("FA Subclass Code"; "FA Subclass Code")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("FA Location Code"; "FA Location Code")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Main Asset/Component"; "Main Asset/Component")
                {
                }
                field("Component of Main Asset"; "Component of Main Asset")
                {
                }
                field("Budgeted Asset"; "Budgeted Asset")
                {
                }
                field("Warranty Date"; "Warranty Date")
                {
                }
                field("Responsible Employee"; "Responsible Employee")
                {
                    LookupPageId = Loans;
                    DrillDownPageId = Loans;
                }
                field("Serial No."; "Serial No.")
                {
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                }
                field(Insured; Insured)
                {
                }
                field(Comment; Comment)
                {
                }
                field(Blocked; Blocked)
                {
                }
                field(Picture; Picture)
                {
                }
                field("Maintenance Vendor No."; "Maintenance Vendor No.")
                {
                }
                field("Under Maintenance"; "Under Maintenance")
                {
                }
                field("Next Service Date"; "Next Service Date")
                {
                }
                field(Inactive; Inactive)
                {
                }
                field("FA Posting Date Filter"; "FA Posting Date Filter")
                {
                }
                field("FA Posting Group"; "FA Posting Group")
                {
                }
                field("Last Service Date"; "Last Service Date")
                {
                }
                field("Service Interval"; "Service Interval")
                {
                }
                field("Service Interval Value"; "Service Interval Value")
                {
                }
                field("Last Service No."; "Last Service No.")
                {
                }
                field(Type; Type)
                {
                }
                field(Make; Make)
                {
                    LookupPageId = "Operation Setups";
                    DrillDownPageId = "Operation Setups";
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
                field("Start Reading"; "Start Reading")
                {
                }
                field(Ownership; Ownership)
                {
                }
                field("Chassis Serial No."; "Chassis Serial No.")
                {
                }
                field("Engine Serial No."; "Engine Serial No.")
                {
                }
                field("Horse Power"; "Horse Power")
                {
                }
                field("Ignition Key Code"; "Ignition Key Code")
                {
                }
                field("Door Key Code"; "Door Key Code")
                {
                }
                field("Body Color"; "Body Color")
                {
                }
                field("Interior Color"; "Interior Color")
                {
                }
                field(Cylinders; Cylinders)
                {
                }
                field("Wheel Size Rear"; "Wheel Size Rear")
                {
                }
                field("Wheel Size Front"; "Wheel Size Front")
                {
                }
                field("Tire Size Rear"; "Tire Size Rear")
                {
                }
                field("Tire Size Front"; "Tire Size Front")
                {
                }
                field("Fuel Type"; "Fuel Type")
                {
                }
                field("Fuel Rating"; "Fuel Rating")
                {
                }
                field("Current Reading"; "Current Reading")
                {
                }
                field("Readings Based On"; "Readings Based On")
                {
                }
                field("Total Consumption"; "Total Consumption")
                {
                }
                field("Tare Weight"; "Tare Weight")
                {
                }
                field(Available; Available)
                {
                }
                field("Gross Weight"; "Gross Weight")
                {
                }
                field("Reason for Unavailability"; "Reason for Unavailability")
                {
                }
                field(Selected; Selected)
                {
                }
                field("Selected By"; "Selected By")
                {
                }
                field("Fuel Card No"; "Fuel Card No")
                {
                }
                field("Fuel Card Pin"; "Fuel Card Pin")
                {
                }
                field("Vehicle Limit"; "Vehicle Limit")
                {
                }
            }
        }
    }
}
