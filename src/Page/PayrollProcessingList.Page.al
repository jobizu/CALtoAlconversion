page 69027 "Payroll Processing List"
{
    SourceTable = "Payroll Header";
    SourceTableView = where(Posted = const(false), Status = filter(Open | "Pending Approval"));
    PageType = List;
    CardPageId = "Payroll Header";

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
                field(Description; Description)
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
