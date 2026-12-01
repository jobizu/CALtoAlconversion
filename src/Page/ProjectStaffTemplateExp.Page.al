page 75106 "Project Staff Template Exp"
{
    Caption = 'Project Staff Template Experience';
    SourceTable = "Project Staff Template Experie";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Key Staff Template ID"; "Key Staff Template ID")
                {
                }
                field("Project Role Code"; "Project Role Code")
                {
                }
                field("Entry No"; "Entry No")
                {
                }
                field("Experience Category"; "Experience Category")
                {
                }
                field("Minimum Years of Experience"; "Minimum Years of Experience")
                {
                }
                field("Minimum Experience Req"; "Minimum Experience Req")
                {
                }
            }
        }
    }
}
