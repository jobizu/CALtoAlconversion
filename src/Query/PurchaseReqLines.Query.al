query 55052 PurchaseReqLines
{

    elements
    {
        dataitem(Procurement_Request_Lines; "Procurement Request Lines")
        {
            column(Requisition_No; "Requisition No")
            {
            }
            column(Line_No; "Line No")
            {
            }
            column(Type; Type)
            {
            }
            column(No; No)
            {
            }
            column(Description; Description)
            {
            }
            column(Quantity; Quantity)
            {
            }
            column(Unit_of_Measure; "Unit of Measure")
            {
            }
            column(Unit_Price; "Unit Price")
            {
            }
            column(Amount; Amount)
            {
            }
            column(Procurement_Plan; "Procurement Plan")
            {
            }
            column(Procurement_Plan_Item; "Procurement Plan Item")
            {
            }
            column(Budget_Line; "Budget Line")
            {
            }
            column(Global_Dimension_1_Code; "Global Dimension 1 Code")
            {
            }
            column(Amount_LCY; "Amount LCY")
            {
            }
            column(Select; Select)
            {
            }
            column(Request_Generated; "Request Generated")
            {
            }
            column(Supplier_Category; "Supplier Category")
            {
            }
            column(Vendor_No; "Vendor No")
            {
            }
            column(Ordered; Ordered)
            {
            }
            column(Order_Date; "Order Date")
            {
            }
            column(Activity_Type; "Activity Type")
            {
            }
            column(Current_Budget; "Current Budget")
            {
            }
            column(Activity; Activity)
            {
            }
            column(Specifications; Specifications)
            {
            }
            dataitem(Vendor; Vendor)
            {
                DataItemLink = "No." = Procurement_Request_Lines."Vendor No";
                column(Name; Name)
                {
                }
            }
        }
    }
}
