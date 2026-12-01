page 65069 "Research Program Factbox"
{
    SourceTable = "Research Program";
    PageType = CardPart;

    layout
    {
        area(Content)
        {
            field(Code; Code)
            {
            }
            field(Name; Name)
            {
            }
            field("No. of Project Areas"; "No. of Project Areas")
            {
            }
            field("No. of Awarded GFO"; "No. of Awarded GFO")
            {
                Caption = 'No. of Awarded Grants';
                Style = AttentionAccent;
                StyleExpr = TRUE;
            }
            field("No. of Lost Grant GFO"; "No. of Lost Grant GFO")
            {
                Caption = 'No. of Lost Grant Grants';
            }
            field("No. of Ongoing RProjects"; "No. of Ongoing RProjects")
            {
                Caption = 'No. of Ongoing Projects';
            }
            field("No. of Completed RProjects"; "No. of Completed RProjects")
            {
                Caption = 'No. of Completed Projects';
            }
            field("Total Amount Awarded(LCY)"; "Total Amount Awarded(LCY)")
            {
                Style = AttentionAccent;
                StyleExpr = TRUE;
            }
        }
    }
}
