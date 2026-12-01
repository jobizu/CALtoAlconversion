page 69007 "Employee Bank List"
{
    SourceTable = "Employee Bank AccountX";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("Bank Branch No."; "Bank Branch No.")
                {
                }
                field("Bank Name"; "Bank Name")
                {
                }
                field("Branch Name"; "Branch Name")
                {
                }
                field(Agent; Agent)
                {
                }
                field("No.Of Employees"; "No.Of Employees")
                {
                }
                field("No.Of Employees-Guards"; "No.Of Employees-Guards")
                {
                }
                field("No.Of Employees-Admin"; "No.Of Employees-Admin")
                {
                }
                field(Address; Address)
                {
                }
                field("Address 2"; "Address 2")
                {
                }
                field(City; City)
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field(Contact; Contact)
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field("E-Mail"; "E-Mail")
                {
                }
                field("Home Page"; "Home Page")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000019; Notes)
            {
            }
            systempart(Control1000000020; MyNotes)
            {
            }
            systempart(Control1000000021; Links)
            {
            }
        }
    }
}
