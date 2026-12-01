page 56051 "Authentication Application"
{
    SourceTable = "Authentication Device Applicat";
    PageType = List;
    CardPageId = "Authentication Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Applicant No."; "Applicant No.")
                {
                }
                field(Date; Date)
                {
                }
                field("Copyright Works"; "Copyright Works")
                {
                }
                field("Applicant Name"; "Applicant Name")
                {
                    Editable = false;
                }
                field("Copyright Title"; "Copyright Title")
                {
                    Editable = false;
                }
                field("Authentication Item"; "Authentication Item")
                {
                    Editable = false;
                }
                field("Authentication Description"; "Authentication Description")
                {
                    Editable = false;
                }
                field("Quantity Requested"; "Quantity Requested")
                {
                }
                field("Unit Price"; "Unit Price")
                {
                    Editable = false;
                }
                field("Amount Due"; "Amount Due")
                {
                    Editable = false;
                }
                field("Minimum Quantity"; "Minimum Quantity")
                {
                    Editable = false;
                }
                field("Date Created"; "Date Created")
                {
                }
                field("Time Created"; "Time Created")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Captured by"; "Captured by")
                {
                    Editable = false;
                }
                field(Created; Created)
                {
                    Editable = false;
                }
            }
        }
    }
}
