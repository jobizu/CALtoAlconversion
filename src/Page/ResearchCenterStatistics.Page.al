page 65066 "Research Center Statistics"
{
    Editable = false;
    SourceTable = "Responsibility Center";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Code; Code)
                {
                }
                field(Name; Name)
                {
                }
                field("No. of Research Programs"; "No. of Research Programs")
                {
                    Caption = 'Total Grant Funding Proposals';
                    Editable = false;
                }
                field("No. of Awarded GFO"; "No. of Awarded GFO")
                {
                    Caption = 'No. of Awarded  Grant Funding Proposals';
                    Editable = false;
                }
                field("No. of Lost Grant GFO"; "No. of Lost Grant GFO")
                {
                    Caption = 'No. of Lost  Grant Funding Proposals';
                    Editable = false;
                }
                field("No. of Ongoing RProjects"; "No. of Ongoing RProjects")
                {
                    Caption = 'No. of Ongoing Projects';
                    Editable = false;
                }
                field("No. of Completed RProjects"; "No. of Completed RProjects")
                {
                    Caption = 'No. of Completed Projects';
                    Editable = false;
                }
                field("Total Amount Awarded(LCY)"; "Total Amount Awarded(LCY)")
                {
                    Editable = false;
                }
            }
            part(Control11; "Grant Funding Sub List")
            {
                SubPageLink = "Research Center" = field(Code);
            }
            part(Control12; "Project Funding Con. Sub List")
            {
                SubPageLink = "Research Center" = field(Code);
            }
        }
    }
}
