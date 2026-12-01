page 70075 "Technica Evaluation Checklist"
{
    SourceTable = "RFQ Evaluation Lists";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("RFP No."; "RFP No.")
                {
                    Visible = false;
                }
                field("Evaluation Type"; "Evaluation Type")
                {
                    Visible = false;
                }
                field("Line No"; "Line No")
                {
                    Visible = false;
                }
                field(Description; Description)
                {
                }
                field(Score; Score)
                {
                    Visible = false;
                }
                field("Maximum Score"; "Maximum Score")
                {
                }
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        "Evaluation Type":="Evaluation Type"::Technical;
    end;
}
