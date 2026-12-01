page 56062 "Approved CMO Renewal"
{
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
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
                field(Class; Class)
                {
                }
                field("Class of copyright owners"; "Class of copyright owners")
                {
                }
                field("Application number"; "Application number")
                {
                }
                field("Registration number"; "Registration number")
                {
                }
                field("Date of expiry"; "Date of expiry")
                {
                }
                field("Any change which occurred"; "Any change which occurred")
                {
                }
                field("Renewal Period"; "Renewal Period")
                {
                }
                field("Year of audited accounts"; "Year of audited accounts")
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

    actions
    {
        area(Creation)
        {
            action(Print)
            {
                Promoted = true;
                Image = PrintChecklistReport;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    SETRANGE("No.","No.");
                    REPORT.RUN(56233,TRUE,TRUE,Rec);
                end;
            }
            action("Print Certifiate")
            {
                Promoted = true;
                Image = PrintChecklistReport;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    SETRANGE("No.","No.");
                    REPORT.RUN(56235,TRUE,TRUE,Rec);
                end;
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Type := Type::Renewal;
    end;
}
