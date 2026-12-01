page 75063 "Vendor Registration"
{
    Editable = false;
    Caption = 'Supplier Registration';
    SourceTable = Vendor;
    SourceTableView = where(Registered = filter(No));
    PageType = List;
    CardPageId = "Vendor Registration Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field(Name; Name)
                {
                }
                field("Search Name"; "Search Name")
                {
                }
                field("Name 2"; "Name 2")
                {
                }
                field(Address; Address)
                {
                }
                field("Address 2"; "Address 2")
                {
                }
                field(City; City)
                {
                }
                field(Contact; Contact)
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field("Budgeted Amount"; "Budgeted Amount")
                {
                }
                field("Vendor Posting Group"; "Vendor Posting Group")
                {
                }
                field(Balance; Balance)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control17; Outlook)
            {
            }
            systempart(Control18; Notes)
            {
            }
            systempart(Control19; MyNotes)
            {
            }
            systempart(Control20; Links)
            {
            }
        }
    }
}
