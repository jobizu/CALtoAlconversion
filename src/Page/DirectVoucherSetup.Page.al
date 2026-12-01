page 57073 "Direct Voucher Setup"
{
    SourceTable = "Direct Voucher Setup";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Customer Posting Group"; "Customer Posting Group")
                {
                }
                field("Income Account"; "Income Account")
                {
                }
            }
        }
    }
}
