page 70006 "Procurement Plan Items"
{
    DeleteAllowed = false;
    SourceTable = "Procurement Plan 1";
    SourceTableView = sorting("Plan Item No") order(ascending);
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Plan Item No"; "Plan Item No")
                {
                }
                field("Procurement Type"; "Procurement Type")
                {
                }
                field("General Item Category"; "General Item Category")
                {
                }
                field(Type; Type)
                {
                    Visible = false;
                }
                field("No."; "No.")
                {
                    Visible = false;
                }
                field("Item Description"; "Item Description")
                {
                }
                field("Item Category"; "Item Category")
                {
                }
                field("Directorate Code"; "Directorate Code")
                {
                }
                field("Department Code"; "Department Code")
                {
                }
                field(Division; Division)
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                }
                field("Unit Cost"; "Unit Cost")
                {
                }
                field("Estimated Cost"; "Estimated Cost")
                {
                }
                field("Target Groups"; "Target Groups")
                {
                }
                field(Youth; Youth)
                {
                }
                field("Job ID"; "Job ID")
                {
                }
                field("Job Task No."; "Job Task No.")
                {
                }
                field("Workplan Task No."; "Workplan Task No.")
                {
                }
                field(Women; Women)
                {
                }
                field(PWD; PWD)
                {
                }
                field("Citizen Contractors"; "Citizen Contractors")
                {
                }
                field("Funding Source Code"; "Funding Source Code")
                {
                }
                field("Source of Funds"; "Source of Funds")
                {
                    Caption = 'G/L Account';
                }
                field("Margin of preference for Local"; "Margin of preference for Local")
                {
                }
                field(Category; Category)
                {
                }
                field("Procurement Method"; "Procurement Method")
                {
                }
                field("Requisition Items"; "Requisition Items")
                {
                }
                field("Approved Budget"; "Approved Budget")
                {
                }
                field(Actual; Actual)
                {
                }
                field(Commitment; Commitment)
                {
                }
                field("Quarter 1 Amount"; "Quarter 1 Amount")
                {
                }
                field("Quarter 2 Amount"; "Quarter 2 Amount")
                {
                }
                field("Quarter 3 Amount"; "Quarter 3 Amount")
                {
                }
                field("Quarter 4 Amount"; "Quarter 4 Amount")
                {
                }
                field("Quarter 1 Qty"; "Quarter 1 Qty")
                {
                }
                field("Quarter 2 Qty"; "Quarter 2 Qty")
                {
                }
                field("Quarter 3 Qty"; "Quarter 3 Qty")
                {
                }
                field("Quarter 4 Qty"; "Quarter 4 Qty")
                {
                }
            }
        }
    }
}
