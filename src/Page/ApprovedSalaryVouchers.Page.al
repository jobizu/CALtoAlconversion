page 69032 "Approved Salary Vouchers"
{
    SourceTable = "Payroll Header";
    SourceTableView = where(Status = filter(Released));
    PageType = List;
    CardPageId = "Approved Salary Voucher";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Payroll Period"; "Payroll Period")
                {
                }
                field("Gross Pay"; "Gross Pay")
                {
                }
                field("Net Pay"; "Net Pay")
                {
                }
                field(Posted; Posted)
                {
                }
                field("Posted By"; "Posted By")
                {
                }
                field("Total Deductions"; "Total Deductions")
                {
                }
            }
        }
    }
}
