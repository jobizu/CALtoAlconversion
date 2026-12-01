page 65128 "Cost Reimbursement Billings"
{
    Editable = false;
    Caption = 'Project Billable List';
    ApplicationArea = Jobs;
    SourceTable = "Project Billable Header";
    PageType = List;
    UsageCategory = Lists;
    CardPageId = "Cost Reimbursement Card";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Project Billable ID"; "Project Billable ID")
                {
                }
                field("Project ID"; "Project ID")
                {
                }
                field("Financial Year Code"; "Financial Year Code")
                {
                }
                field("Approval Status"; "Approval Status")
                {
                }
            }
        }
    }
}
