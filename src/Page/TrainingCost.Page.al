page 69227 "Training Cost"
{
    SourceTable = "Training Cost";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Training ID"; "Training ID")
                {
                }
                field("Cost Item"; "Cost Item")
                {
                }
                field(Cost; Cost)
                {
                }
            }
        }
    }
}
