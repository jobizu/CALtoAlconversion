page 75008 "Proc Regulation Version"
{
    SourceTable = "Proc Regulation Version";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Version Code"; "Version Code")
                {
                }
                field("External Document No"; "External Document No")
                {
                }
                field(Description; Description)
                {
                }
                field("Effective Date"; "Effective Date")
                {
                }
            }
        }
    }
}
