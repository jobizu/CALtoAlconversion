page 59055 "Grant Applicants subform"
{
    Editable = false;
    SourceTable = "Internal Grants Application";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("PI No"; "PI No")
                {
                }
                field("PI Name"; "PI Name")
                {
                }
                field("Amount Applied"; "Amount Applied")
                {
                }
                field("Application Send"; "Application Send")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
    }
}
