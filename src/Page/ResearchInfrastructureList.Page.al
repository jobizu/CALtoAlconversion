page 65007 "Research Infrastructure List"
{
    Editable = false;
    SourceTable = "Research Center Infrastructure";
    PageType = List;
    CardPageId = "Research Infrastructure Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                }
                field("Center Code"; "Center Code")
                {
                }
                field("Infrastructure Category"; "Infrastructure Category")
                {
                }
                field(Description; Description)
                {
                }
                field("Ownership Type"; "Ownership Type")
                {
                }
                field("Fixed Asset No"; "Fixed Asset No")
                {
                }
                field("External Refference No"; "External Refference No")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}
