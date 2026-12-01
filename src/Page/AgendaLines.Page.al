page 90006 "Agenda Lines"
{
    SourceTable = "Agenda Lines";
    SourceTableView = order(ascending);
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater(Control2)
            {
                field("Board Meeting No"; "Board Meeting No")
                {
                }
                field("Agenda No"; "Agenda No")
                {
                }
                field("Agenda Item"; "Agenda Item")
                {
                }
                field(Responsibility; Responsibility)
                {
                }
                field("Action taken"; "Action taken")
                {
                }
                field(Comments; Comments)
                {
                }
            }
        }
    }
}
