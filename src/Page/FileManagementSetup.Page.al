page 59093 "File Management Setup"
{
    SourceTable = "File Locations Setup";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Location; Location)
                {
                }
                field(Description; Description)
                {
                }
                field("Custodian Code"; "Custodian Code")
                {
                }
                field("Custodian Name"; "Custodian Name")
                {
                }
                field("File Receiving Nos"; "File Receiving Nos")
                {
                }
                field("File Disposal No. Series"; "File Disposal No. Series")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control9; Outlook)
            {
            }
            systempart(Control10; Notes)
            {
            }
            systempart(Control11; MyNotes)
            {
            }
            systempart(Control12; Links)
            {
            }
        }
    }
}
