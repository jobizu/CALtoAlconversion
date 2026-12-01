page 56056 "CMO Registration"
{
    SourceTable = "CMO Registration";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Creation Time"; "Creation Time")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Name of society"; "Name of society")
                {
                }
                field("Address of society"; "Address of society")
                {
                }
                field("Physical address"; "Physical address")
                {
                }
                field("Name of Agent"; "Name of Agent")
                {
                }
                field("Address of agent"; "Address of agent")
                {
                }
                field("Date of registration"; "Date of registration")
                {
                }
                field("Number of registration"; "Number of registration")
                {
                }
                field("Number of members"; "Number of members")
                {
                }
                field(Class; Class)
                {
                }
                field("Reasons for making the request"; "Reasons for making the request")
                {
                }
                field("Submission Date"; "Submission Date")
                {
                }
                field("Submission Time"; "Submission Time")
                {
                }
                field("Submitted By"; "Submitted By")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control22; Notes)
            {
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Type := Type::Registration;
    end;
}
