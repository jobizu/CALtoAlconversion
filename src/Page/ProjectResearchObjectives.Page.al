page 65100 "Project Research Objectives"
{
    SourceTable = "Project Research Objectives";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Project No"; "Project No")
                {
                }
                field("Research Objective"; "Research Objective")
                {
                }
                field("Research Program"; "Research Program")
                {
                }
                field("Project Area"; "Project Area")
                {
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Copy From Grant Document")
            {
                Promoted = true;
                Image = CopyDocument;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    Text0001: Integer;
                begin
                    ContractLines.RESET;
                    ContractLines.SETRANGE("Project Contract No.","Project No");
                    IF ContractLines.FIND('-') THEN BEGIN
                       REPEAT
                         GrantResearchObjct.RESET;
                         GrantResearchObjct.SETRANGE("Grant Application ID",ContractLines."Grant ID");
                         IF GrantResearchObjct.FIND('-') THEN BEGIN
                           REPEAT
                             INIT;
                              "Project No":=ContractLines."Job No";
                              "Research Objective":=GrantResearchObjct."Research Objective";
                              "Research Program":=GrantResearchObjct."Research Program";
                              "Project Area":=GrantResearchObjct."Project Area";
                            INSERT;
                           UNTIL GrantResearchObjct.NEXT=0;
                        END;
                       UNTIL ContractLines.NEXT=0;
                    END;
                    MESSAGE('Project Objective Updated Successfully');
                end;
            }
        }
    }

    var
        ContractLines: Record "Contract Funding Lines";
        GrantResearchObjct: Record "Grant Research Objectives";
}
