page 55010 "Board Meeting Card Pub"
{
    Caption = 'Published Board Meeting Card ';
    SourceTable = "Board Meetings1";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Editable = false;
                field(No; No)
                {
                    Caption = 'Meeting Ref No.';
                    Editable = false;
                }
                field(Title; Title)
                {
                    Caption = 'Meeting Ref. No:';
                    Visible = false;
                    MultiLine = false;
                }
                field(Description; Description)
                {
                    Caption = 'Board Meeting Category';
                    Visible = false;
                }
                field("Type of Meeting"; "Type of Meeting")
                {
                }
                field("Meeting Type"; "Meeting Type")
                {
                    Visible = false;
                }
                field("Start date"; "Start date")
                {
                    Caption = 'Meeting Date';
                }
                field("Start time"; "Start time")
                {
                }
                field("End Date"; "End Date")
                {
                    Visible = false;
                }
                field("End time"; "End time")
                {
                }
                field("Venue/Location"; "Venue/Location")
                {
                }
                field("Conference Venue"; "Conference Venue")
                {
                }
                field("Contact Tel. No"; "Contact Tel. No")
                {
                }
                field("Contact Email"; "Contact Email")
                {
                }
                field("Meeting Status"; "Meeting Status")
                {
                }
                field(Status; Status)
                {
                    Visible = false;
                    Editable = false;
                }
                field("Parking Arrangement"; "Parking Arrangement")
                {
                    Caption = 'Logistics Arrangements';
                }
                field("Access requirement"; "Access requirement")
                {
                }
                field("Convened by"; "Convened by")
                {
                    Caption = 'Convened by:';
                }
                field(Published; Published)
                {
                    Editable = false;
                }
            }
            part(Control3; "Agenda Lines")
            {
                SubPageLink = "Board Meeting No" = field(No);
                Caption = 'Agenda Information';
            }
        }
        area(FactBoxes)
        {
            systempart(Control1; Notes)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action24)
            {
                action(Action25)
                {
                    RunObject = page "Board Meeting Attendance";
                    Caption = 'Board Meeting Attendance';
                    RunPageLink = "Meeting Code" = field(No);
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Absence;
                    PromotedCategory = Process;
                }
                action(Action26)
                {
                    RunObject = page "Meeting Agenda";
                    Caption = 'Meeting Agenda';
                    RunPageLink = Description = field(No);
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = Agreement;
                }
                action("In Attendance")
                {
                    RunObject = page "Board Meeting In-Attendance";
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Add;
                    PromotedCategory = Process;
                }
                action(Action27)
                {
                    RunObject = page "Board Meeting Comments";
                    Caption = 'Meeting Comments';
                    RunPageLink = "Meeting Code" = field(No);
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = NewSum;
                }
            }
            group(Action40)
            {
                action("<Cancel Meeting>")
                {
                    Caption = 'Cancel Meeting';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Cancel;
                    PromotedCategory = Process;
                }
                action("<Complete Meeting>")
                {
                    Caption = 'Complete Meeting';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Route;
                }
                group(Action43)
                {
                }
                action("Cancel Meeting")
                {
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = Cancel;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to cancel meeting No. '+No+' ?') =TRUE THEN
                          BEGIN
                            IF Boardmeetings1.GET(No) THEN BEGIN
                            Boardmeetings1."Cancelled By":=USERID;
                            Boardmeetings1."Date Cancelled":=TODAY;
                            Boardmeetings1."Time Cancelled":=TIME;
                            Boardmeetings1.Status := Boardmeetings1.Status::Cancelled;
                            Boardmeetings1.MODIFY;
                            MESSAGE('Cancelled Successfully');
                            END;
                        END;
                    end;
                }
                action("Completed Meeting")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = CheckList;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin

                        IF CONFIRM ('Are you sure you want to complete meeting No. '+No+' ?') =TRUE THEN
                          BEGIN
                            IF Boardmeetings1.GET(No) THEN BEGIN
                              Boardmeetings1."Completed By":=USERID;
                              Boardmeetings1."Date Completed":=TODAY;
                              Boardmeetings1."Time Completed":=TIME;
                              Boardmeetings1.Status:=Boardmeetings1.Status::Completed;
                              Boardmeetings1.MODIFY;
                              MESSAGE('Completed successfully');
                              END;
                        END;
                    end;
                }
                action("Reschedule Meeting")
                {
                    RunObject = page "Reschedule Board Meetings";
                    RunPageLink = No = field(No), "Venue/Location" = field("Venue/Location"), "Convened by" = field("Convened by"), "Contact Tel. No" = field("Contact Tel. No"), "Meeting group Code" = field("Meeting group Code"), "Meeting group" = field("Meeting group");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = ChangeTo;
                    PromotedCategory = Process;
                }
            }
        }
    }

    var
        isCanceled: Boolean;
        Boardmeetings1: Record "Board Meetings1";
}
