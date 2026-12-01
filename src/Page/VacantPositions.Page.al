page 69114 "Vacant Positions"
{
    Editable = false;
    SourceTable = "Company Jobs";
    PageType = List;
    CardPageId = Position;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Job ID"; "Job ID")
                {
                }
                field("Job Description"; "Job Description")
                {
                }
                field("No of Posts"; "No of Posts")
                {
                }
                field("Occupied Positions"; "Occupied Positions")
                {
                }
                field("Vacant Positions"; "Vacant Positions")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000008; Links)
            {
            }
            systempart(Control1000000009; Notes)
            {
            }
            systempart(Control1000000010; Outlook)
            {
            }
            systempart(Control1000000011; MyNotes)
            {
            }
        }
    }

    trigger OnOpenPage()
    begin

         RESET;
        IF FIND('-') THEN BEGIN
         REPEAT
         CALCFIELDS("Occupied Positions");
         // MESSAGE('%1',"Occupied Position");
           "Vacant Positions":="No of Posts"-"Occupied Positions";
         MODIFY;
        UNTIL NEXT=0;
        END;
         RESET;
         SETCURRENTKEY("Vacant Positions");
         SETFILTER("Vacant Positions",'>%1',0);
    end;
}
