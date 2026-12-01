page 70022 "Tender Mandatory Requirements"
{
    SourceTable = "Tender Mandatory Requirements";
    PageType = Card;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Tender No"; "Tender No")
                {
                    Visible = false;
                }
                field(Description; Description)
                {
                }
            }
        }
    }
}
