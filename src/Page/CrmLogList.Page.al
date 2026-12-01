page 69501 "Crm Log List"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "General Equiries.";
    SourceTableView = where(Send = const(false));
    PageType = List;
    CardPageId = "Crm log card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                }
                field("Member No"; "Member No")
                {
                }
                field("Member Name"; "Member Name")
                {
                }
                field("Payroll No"; "Payroll No")
                {
                }
                field("Loan Balance"; "Loan Balance")
                {
                }
                field("Current Deposits"; "Current Deposits")
                {
                }
                field("Holiday Savings"; "Holiday Savings")
                {
                }
                field(Description; Description)
                {
                }
                field(Status; Status)
                {
                }
                field("ID No"; "ID No")
                {
                }
            }
        }
    }
}
