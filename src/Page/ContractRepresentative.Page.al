page 75289 "Contract Representative"
{
    SourceTable = "Contract Representative";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field("Entry No"; "Entry No")
                {
                }
                field("Representative Name"; "Representative Name")
                {
                }
                field("Designation/Title"; "Designation/Title")
                {
                }
                field("Contract Signing Role"; "Contract Signing Role")
                {
                }
                field("Executed on behalf of"; "Executed on behalf of")
                {
                }
                field(Email; Email)
                {
                }
                field("Execution Date"; "Execution Date")
                {
                }
            }
        }
    }
}
