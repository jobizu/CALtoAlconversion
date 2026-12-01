report 69120 "Leave Balance"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "No.";
            column(LeaveOutstandingBal_Employee; Employee."Leave Outstanding Bal")
            {
            }
            column(No_Employee; Employee."No.")
            {
            }
            column(FirstName_Employee; Employee."First Name")
            {
            }
            column(MiddleName_Employee; Employee."Middle Name")
            {
            }
            column(LastName_Employee; Employee."Last Name")
            {
            }
            dataitem("HR Leave Ledger Entries"; "HR Leave Ledger Entries")
            {
                DataItemTableView = where("Leave Type" = const('ANNUAL'));
                RequestFilterFields = "Posting Date";
                DataItemLink = "Staff No." = field("No.");
                column(Noofdays_HRLeaveLedgerEntries; "HR Leave Ledger Entries"."No. of days")
                {
                }
                column(PostingDate_HRLeaveLedgerEntries; "HR Leave Ledger Entries"."Posting Date")
                {
                }
                column(LeaveStartDate_HRLeaveLedgerEntries; "HR Leave Ledger Entries"."Leave Start Date")
                {
                }
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/LeaveBalance.rdlc';
        }
    }
}
