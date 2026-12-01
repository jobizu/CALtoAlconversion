page 75025 "Procurement Doc Template Line"
{
    Caption = 'Procurement Document Template Line';
    SourceTable = "Procurement Doc Template Line";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Procurement Process"; "Procurement Process")
                {
                }
                field("Procurement Document Type"; "Procurement Document Type")
                {
                }
                field(Description; Description)
                {
                }
                field("Requirement Type"; "Requirement Type")
                {
                }
            }
        }
    }
}
