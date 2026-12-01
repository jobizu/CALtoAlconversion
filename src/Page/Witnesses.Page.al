page 56054 Witnesses
{
    SourceTable = Witnesses;
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Case No"; "Case No")
                {
                    Editable = false;
                }
                field("Line No"; "Line No")
                {
                    Editable = false;
                }
                field("Witnessness Name"; "Witnessness Name")
                {
                }
                field("Witnessness Address"; "Witnessness Address")
                {
                }
                field("Witnessness Phone"; "Witnessness Phone")
                {
                }
            }
        }
    }
}
