page 70043 "Request for EOI Lines"
{
    SourceTable = "Procurement Request Lines";
    PageType = ListPart;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field(Description; Description)
                {
                }
                field(Type; Type)
                {
                }
                field(No; No)
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                }
                field("Unit Price"; "Unit Price")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Procurement Plan"; "Procurement Plan")
                {
                }
                field("Procurement Plan Item"; "Procurement Plan Item")
                {
                }
                field("Budget Line"; "Budget Line")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
            }
        }
    }
}
