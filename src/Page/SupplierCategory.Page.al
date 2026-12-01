page 70000 "Supplier Category"
{
    SourceTable = "Supplier Category";
    PageType = Card;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Category Code"; "Category Code")
                {
                }
                field(Description; Description)
                {
                }
                field("No. Prequalified"; "No. Prequalified")
                {
                }
                field("Vendor Posting Group"; "Vendor Posting Group")
                {
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                }
                field("VAT Bus. Posting Group"; "VAT Bus. Posting Group")
                {
                }
            }
        }
    }
}
