page 65040 "Project Research Team List"
{
    Editable = false;
    Caption = 'Project Research Team';
    SourceTable = "Project Research Team";
    PageType = List;
    CardPageId = "Project Research Team Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Job No"; "Job No")
                {
                }
                field("Project Name"; "Project Name")
                {
                }
                field("Researcher ID"; "Researcher ID")
                {
                }
                field(Name; Name)
                {
                }
                field("Primary Role"; "Primary Role")
                {
                }
                field("Role Description"; "Role Description")
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field(Blocked; Blocked)
                {
                }
                field("Default Payment Mentod"; "Default Payment Mentod")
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
                begin
                    ContractLines.RESET;
                    ContractLines.SETRANGE("Project Contract No.","Job No");
                    IF ContractLines.FIND('-') THEN BEGIN
                       REPEAT
                         GrantResearchTeam.RESET;
                         GrantResearchTeam.SETRANGE("Grant Opportunity ID",ContractLines."Grant ID");
                         IF GrantResearchTeam.FIND('-') THEN BEGIN
                           REPEAT
                             INIT;
                               "Job No":=ContractLines."Job No";
                               "Researcher ID":=GrantResearchTeam."Researcher ID";
                                Name:=GrantResearchTeam.Name;
                               "Primary Role":=GrantResearchTeam."Primary Role";
                               "Role Description":=GrantResearchTeam."Role Description";
                            INSERT;
                           UNTIL GrantResearchTeam.NEXT=0;
                        END;
                       UNTIL ContractLines.NEXT=0;
                    END;
                    MESSAGE(Text0001);
                end;
            }
        }
    }

    var
        GrantResearchTeam: Record "Grant Research Team";
        ContractLines: Record "Contract Funding Lines";
        Text0001: Label 'Project team copied successfully';
}
