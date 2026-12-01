page 70114 "Disposal Sub Page"
{
    SourceTable = "Disposal Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Type; Type)
                {
                }
                field("Disposal Item No"; "Disposal Item No")
                {
                }
                field("Fixed Asset/Item No."; "Fixed Asset/Item No.")
                {
                }
                field("Unit of Issue"; "Unit of Issue")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Estimated current value"; "Estimated current value")
                {
                }
                field("Description of Item"; "Description of Item")
                {
                }
                field("Disposal Type"; "Disposal Type")
                {
                    Caption = 'Disposal Method';
                }
                field("Disposal Methods"; "Disposal Methods")
                {
                    Visible = false;
                }
                field("FA Name"; "FA Name")
                {
                    Editable = false;
                }
                field(Location; Location)
                {
                    Visible = false;
                    Editable = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Editable = false;
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    Editable = false;
                }
            }
        }
    }
}
