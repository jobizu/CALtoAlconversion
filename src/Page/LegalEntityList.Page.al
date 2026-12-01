page 80001 "Legal Entity List"
{
    SourceTable = "Company Information";
    PageType = List;
    CardPageId = "Legal Entity Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Name; Name)
                {
                }
                field(Address; Address)
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field(City; City)
                {
                }
            }
        }
    }
}
