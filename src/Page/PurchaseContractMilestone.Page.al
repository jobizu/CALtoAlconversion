page 75288 "Purchase Contract Milestone"
{
    SourceTable = "Purchase Contract Milestone";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field("Milestone Code"; "Milestone Code")
                {
                }
                field(Description; Description)
                {
                }
                field("Payment Instalment Code"; "Payment Instalment Code")
                {
                }
            }
        }
    }
}
