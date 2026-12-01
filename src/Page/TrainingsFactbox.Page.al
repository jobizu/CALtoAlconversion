page 69222 "Trainings Factbox"
{
    SourceTable = "Training Requests";
    PageType = CardPart;

    layout
    {
        area(Content)
        {
            group(Control1102755018)
            {
                // TODO: field control 1102755019 has no SourceExpr
                field(Code; Code)
                {
                }
                field("Application Date"; "Application Date")
                {
                }
                field("Course Title"; "Course Title")
                {
                }
                field(Location; Location)
                {
                }
                field("Provider Name"; "Provider Name")
                {
                }
                field(Description; Description)
                {
                }
                field("Start DateTime"; "Start DateTime")
                {
                }
                field("End DateTime"; "End DateTime")
                {
                }
                field("Duration Units"; "Duration Units")
                {
                }
                field(Duration; Duration)
                {
                }
                field(Cost; Cost)
                {
                }
                field(Status; Status)
                {
                }
            }
        }
    }

    var
        Text1: Label 'Training Details';
        Text2: TextConst;
        Text3: TextConst;
}
