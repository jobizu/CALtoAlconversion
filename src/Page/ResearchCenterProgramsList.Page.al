page 65005 "Research Center Programs List"
{
    Editable = false;
    SourceTable = "Research Center Programs";
    PageType = List;
    CardPageId = "Research Center Programs Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Center Code"; "Center Code")
                {
                }
                field("Center Name"; "Center Name")
                {
                    Editable = false;
                }
                field("Program Code"; "Program Code")
                {
                }
                field("Program Name"; "Program Name")
                {
                    Editable = false;
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}
