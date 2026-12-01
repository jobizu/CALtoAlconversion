page 57165 "Payments Documents"
{
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = Payments;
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
                field("Payment Type"; "Payment Type")
                {
                }
                field(Payee; Payee)
                {
                }
                field("Payment Narration"; "Payment Narration")
                {
                }
                field("Total Amount"; "Total Amount")
                {
                }
                field("Account Type"; "Account Type")
                {
                }
                field("Account No."; "Account No.")
                {
                }
                field("Account Name"; "Account Name")
                {
                }
                field("Imprest Amount"; "Imprest Amount")
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(Control14; "Sales Documents")
            {
            }
        }
    }
}
