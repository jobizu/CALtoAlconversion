page 56026 "Copyright Applicants List"
{
    DeleteAllowed = false;
    SourceTable = Customer;
    SourceTableView = where("Customer Type" = filter(Trade));
    PageType = List;
    CardPageId = "Copyright Applicants Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                    Editable = false;
                }
                field(Name; Name)
                {
                }
                field(Address; Address)
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field(Balance; Balance)
                {
                }
            }
        }
    }
}
