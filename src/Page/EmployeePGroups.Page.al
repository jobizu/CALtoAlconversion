page 69051 "Employee PGroups"
{
    DeleteAllowed = false;
    SourceTable = "Employee PGroups";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Posting Group"; "Posting Group")
                {
                }
                field(Type; Type)
                {
                }
                field(Code; Code)
                {
                }
                field("Account Type"; "Account Type")
                {
                }
                field("Account No"; "G/L Account")
                {
                }
                field(Description; Description)
                {
                }
                field("GL Account Employer"; "GL Account Employer")
                {
                }
                field("Vote Item"; "Vote Item")
                {
                }
            }
        }
    }
}
