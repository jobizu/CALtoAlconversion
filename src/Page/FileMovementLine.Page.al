page 59091 "File Movement Line"
{
    SourceTable = "File Movement Line";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("File Type"; "File Type")
                {
                }
                field("File Description"; "File Description")
                {
                }
                field("File Number"; "File Number")
                {
                }
                field("File Name"; "File Name")
                {
                    Visible = false;
                }
                field("Purpose/Description"; "Purpose/Description")
                {
                    ShowMandatory = true;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
        }
    }
}
