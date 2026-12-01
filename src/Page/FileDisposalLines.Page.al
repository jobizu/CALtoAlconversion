page 59124 "File Disposal Lines"
{
    SourceTable = "File Disposal Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("File Type"; "File Type")
                {
                }
                field("File Type Description"; "File Type Description")
                {
                }
                field("File System No"; "File System No")
                {
                    Caption = 'File  No';
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field(Reason; Reason)
                {
                }
            }
        }
    }
}
