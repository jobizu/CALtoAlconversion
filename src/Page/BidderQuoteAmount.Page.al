page 70087 "Bidder Quote Amount"
{
    SourceTable = Bidders;
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Ref No."; "Ref No.")
                {
                    Editable = false;
                }
                field(Name; Name)
                {
                    Editable = false;
                }
                field("Quoted Amount"; "Quoted Amount")
                {
                }
            }
        }
    }
}
