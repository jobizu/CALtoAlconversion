page 70053 "Contract Manangement Lines"
{
    SourceTable = "Contract Management Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Supplier; Supplier)
                {
                }
                field("Service Provided"; "Service Provided")
                {
                }
                field("Contract Amount"; "Contract Amount")
                {
                }
            }
        }
    }
}
