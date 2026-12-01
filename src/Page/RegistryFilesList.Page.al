page 59134 "Registry Files List"
{
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Record Creation";
    PageType = List;
    CardPageId = "Record Creation";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("File No"; "File No")
                {
                }
                field("File Name"; "File Name")
                {
                }
                field("File Type"; "File Type")
                {
                }
                field(Description; Description)
                {
                }
                field("Registry Code"; "Registry Code")
                {
                }
                field("File Classification"; "File Classification")
                {
                }
                field("File Location"; "File Location")
                {
                }
                field("Creation date"; "Creation date")
                {
                }
                field("Created By"; "Created By")
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("View Folio Details")
            {
                RunObject = page "File Folio Registry";
                RunPageLink = "File No" = field("File No");
                Promoted = true;
                PromotedIsBig = true;
                Image = ViewWorksheet;
                PromotedCategory = Category4;
            }
        }
    }
}
