page 56028 "Other Participants"
{
    SourceTable = "Copyright Authors";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Type; Type)
                {
                }
                field(Surname; Surname)
                {
                }
                field("First Name"; "First Name")
                {
                }
                field("Middle Name"; "Middle Name")
                {
                }
                field("ID. No."; "ID. No.")
                {
                }
                field("P.I.N"; "P.I.N")
                {
                }
                field(Address; Address)
                {
                }
                field("Address 2"; "Address 2")
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field(City; City)
                {
                    Editable = false;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                    Editable = false;
                }
                field("Phone No."; "Phone No.")
                {
                }
                field("Email Address"; "Email Address")
                {
                }
                field("Pseudo Name"; "Pseudo Name")
                {
                }
                field(Contact; Contact)
                {
                }
            }
        }
    }
}
