page 56212 "Mid-Year Review"
{
    SourceTable = "Annual  Appraisal Lines";
    SourceTableView = where("Mid Year" = filter(true));
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Targets changed or added"; "Targets changed or added")
                {
                }
                field("Performance Indicator"; "Performance Indicator")
                {
                    Editable = false;
                }
                field("Performance Target (%)"; "Performance Target (%)")
                {
                    Editable = false;
                }
                field("Actual Achieved (%)"; "Actual Achieved (%)")
                {
                }
                field("Rating Supervisor (%)"; "Rating Supervisor (%)")
                {
                    Editable = false;
                }
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        "Mid Year" :=TRUE;
    end;
}
