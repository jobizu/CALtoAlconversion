page 65010 "Research Program List"
{
    Editable = false;
    Caption = 'Research Programs';
    SourceTable = "Research Program";
    PageType = List;
    CardPageId = "Research Program Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field(Name; Name)
                {
                }
                field(Address; Address)
                {
                }
                field(City; City)
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field("Fax No."; "Fax No.")
                {
                }
                field(Contact; Contact)
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}
