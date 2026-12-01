page 65080 "Contract Funding Lines"
{
    SourceTable = "Contract Funding Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Project Contract No."; "Project Contract No.")
                {
                    Visible = false;
                }
                field("Line No"; "Line No")
                {
                    Visible = false;
                }
                field("Year Code"; "Year Code")
                {
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Budget Start Date"; "Budget Start Date")
                {
                }
                field("Budget End Date"; "Budget End Date")
                {
                }
                field("Funding Customer"; "Funding Customer")
                {
                }
                field("Grant ID"; "Grant ID")
                {
                    Editable = false;
                }
                field("Funding Currency"; "Funding Currency")
                {
                }
                field("Approved Funding Limit"; "Approved Funding Limit")
                {
                }
                field("Job No"; "Job No")
                {
                    Editable = false;
                }
                field("Job Status"; "Job Status")
                {
                    Editable = false;
                }
            }
        }
    }
}
