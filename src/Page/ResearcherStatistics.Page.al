page 65076 "Researcher Statistics"
{
    Editable = false;
    SourceTable = Resource;
    SourceTableView = where("Researcher?" = const(true));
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
                field(Name; Name)
                {
                }
                field("No. of Awarded GFO"; "No. of Awarded GFO")
                {
                    Caption = 'No. of Awarded Grant';
                    Editable = false;
                }
                field("No. of Lost Grant GFO"; "No. of Lost Grant GFO")
                {
                    Caption = 'No. of Lost Grant Grants';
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
                field("No. of Research Outputs"; "No. of Research Outputs")
                {
                    Editable = false;
                }
                field("Total Amount Awarded(LCY)"; "Total Amount Awarded(LCY)")
                {
                    Editable = false;
                }
            }
            part(Control11; "Grant Funding Sub List")
            {
                SubPageLink = "Principal Investigator" = field("No.");
            }
            part(Control12; "Project Funding Con. Sub List")
            {
                SubPageLink = "Person Responsible" = field("No.");
            }
        }
    }
}
