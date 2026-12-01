page 65003 "Research Sub-Center List"
{
    Editable = false;
    SourceTable = "Research Sub-Centers";
    PageType = List;
    CardPageId = "Research Sub-Centers  Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("Research Centre"; "Research Centre")
                {
                }
                field(Name; Name)
                {
                }
                field(Contact; Contact)
                {
                }
                field(Email; Email)
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}
