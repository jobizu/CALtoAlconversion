page 80006 "Stakeholder Groups"
{
    SourceTable = "Stakeholder Group";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Object Type"; "Object Type")
                {
                }
                field("Object ID"; "Object ID")
                {
                }
                field("No. of Sub-Groups"; "No. of Sub-Groups")
                {
                    Editable = false;
                }
                field("Blocked?"; "Blocked?")
                {
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Go To List")
            {
                Promoted = true;
                Image = Navigate;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    RunReportOrPageLink;
                end;
            }
            action("Sub-Groups")
            {
                RunObject = page "Stakeholder Sub-Groups";
                RunPageLink = "Stakeholder Group" = field(Code);
                Promoted = true;
                Image = Route;
                PromotedCategory = Process;
            }
        }
    }

    local procedure RunReportOrPageLink()
    var
        AllObjWithCaption: Record AllObjWithCaption;
    begin
        IF ("Object Type" = 0) OR ("Object ID" = 0) THEN
          EXIT;
        IF "Object Type" = AllObjWithCaption."Object Type"::Page THEN
          PAGE.RUN("Object ID")
        ELSE
          REPORT.RUN("Object ID");
    end;
}
