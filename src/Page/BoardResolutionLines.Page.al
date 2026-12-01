page 55017 "Board Resolution Lines"
{
    SourceTable = "Board Resolution Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater(Control9)
            {
                field("Agenda No"; "Agenda No")
                {
                    TableRelation = Agenda."Agenda No";
                }
                field("Agenda Item"; "Agenda Item")
                {
                }
                field(Resolution; Resolution)
                {
                    MultiLine = true;
                }
                field("Action Owner"; "Action Owner")
                {
                    Caption = 'Responsibility';
                }
                field("Action Taken"; "Action Taken")
                {
                }
                field(Date; Date)
                {
                    Caption = 'Date of the Meeting';
                }
                field(Status; Status)
                {
                }
                field(Comments; Comments)
                {
                }
                field("Date Closed"; "Date Closed")
                {
                }
            }
        }
    }
}
