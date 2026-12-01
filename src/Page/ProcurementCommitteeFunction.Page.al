page 75113 "Procurement Committee Function"
{
    SourceTable = "Procurement Committee Function";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Committee Type"; "Committee Type")
                {
                }
                field("Entry No."; "Entry No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Act Reference"; "Act Reference")
                {
                    Caption = 'PPDA Act reference';
                }
            }
        }
    }
}
