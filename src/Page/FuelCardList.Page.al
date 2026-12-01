page 59027 "Fuel Card List"
{
    DeleteAllowed = false;
    SourceTable = "Fuel Card";
    PageType = List;
    CardPageId = "Fuel Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                }
                field("Receipt No"; "Receipt No")
                {
                }
                field("Registration No."; "Registration No.")
                {
                }
                field(Make; Make)
                {
                }
                field(Model; Model)
                {
                }
                field("Fuel Card No."; "Fuel Card No.")
                {
                }
                field("Fuel Card Pin"; "Fuel Card Pin")
                {
                }
                field("vehicle Limit"; "vehicle Limit")
                {
                }
                field("Total Allocated Limit"; "Total Allocated Limit")
                {
                }
                field("Total Balance"; "Total Balance")
                {
                }
                field("Allocated vehicle Limit"; "Allocated vehicle Limit")
                {
                }
                field("Vehicle Balance"; "Vehicle Balance")
                {
                }
                field("Total Amount Spend"; "Total Amount Spend")
                {
                }
                field("Total Amt Spend per Vehicle"; "Total Amt Spend per Vehicle")
                {
                }
            }
        }
    }
}
