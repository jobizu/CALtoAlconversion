page 65001 "Research Center List"
{
    Editable = false;
    Caption = 'Research Center List';
    ApplicationArea = Advanced;
    SourceTable = "Research Center";
    PageType = List;
    UsageCategory = Lists;
    CardPageId = "Research Center Card";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field(Code; Code)
                {
                    ToolTip = 'Specifies the responsibility center list code.';
                    ApplicationArea = Location;
                }
                field(Name; Name)
                {
                    ToolTip = 'Specifies the name.';
                    ApplicationArea = Location;
                }
                field("Location Code"; "Location Code")
                {
                    ToolTip = 'Specifies the location of the responsibility center.';
                    ApplicationArea = Location;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action28)
            {
                Caption = '&Resp. Ctr.';
                Image = Dimensions;
                action(Action27)
                {
                    RunObject = page "Default Dimensions";
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Dimensions;
                    RunPageLink = "Table ID" = const(5714), "No." = field(Code);
                    Image = Dimensions;
                }
                action("Copy Company Address")
                {
                    Promoted = true;
                    Image = Copy;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        IF Code='' THEN
                          ERROR(Text0001,Code);
                          CompInfo.GET();
                           Address:=CompInfo.Address;
                           "Address 2":=CompInfo."Address 2";
                           "Post Code":=CompInfo."Post Code";
                           City:=CompInfo.City;
                           "Country/Region Code":=CompInfo."Country/Region Code";
                           MODIFY;

                         MESSAGE(Text0002);
                    end;
                }
                action("Staff Profile")
                {
                    RunObject = page "Employee List-P";
                    RunPageLink = "Research Center" = field(Code);
                    Promoted = true;
                    Image = Employee;
                    PromotedCategory = Process;
                }
                action("Grants Profile")
                {
                    RunObject = page "Grant Funding Application List";
                    RunPageLink = "Research Center" = field(Code);
                    Promoted = true;
                    Image = Grid;
                    PromotedCategory = Process;
                }
                action("Project profile")
                {
                    RunObject = page "Job List";
                    RunPageLink = "Research Center" = field(Code);
                    Promoted = true;
                    Image = Job;
                    PromotedCategory = Category4;
                }
                action("Sub Centers")
                {
                    RunObject = page "Research Sub-Center List";
                    RunPageLink = "Research Centre" = field(Code);
                    Promoted = true;
                    Image = Skills;
                    PromotedCategory = Category4;
                }
                action("Research Programs")
                {
                    RunObject = page "Research Center Programs List";
                    RunPageLink = "Center Code" = field(Code);
                    Promoted = true;
                    Image = Planning;
                    PromotedCategory = Category4;
                }
                action("Research Infrastructure")
                {
                    RunObject = page "Research Infrastructure List";
                    RunPageLink = "Center Code" = field(Code);
                    Promoted = true;
                    Image = FixedAssets;
                    PromotedCategory = Category5;
                }
                action("Fixed Assets")
                {
                    RunObject = page "Fixed Asset List";
                    RunPageLink = "Research Center" = field(Code);
                    Promoted = true;
                    Image = FixedAssets;
                    PromotedCategory = Category5;
                }
                action(Statistics)
                {
                    RunObject = page "Research Center Statistics";
                    RunPageLink = Code = field(Code);
                    Promoted = true;
                    Image = Statistics;
                    PromotedCategory = Category5;
                }
            }
        }
        area(Reporting)
        {
            group(Action14)
            {
                action("Research Centers")
                {
                    RunObject = report "Research Center List";
                    Image = report;
                }
                action("Research Centers Profile")
                {
                    Image = report;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        ResearchCenter.RESET;
                        ResearchCenter.SETRANGE(Code,Code);
                        IF ResearchCenter.FIND('-') THEN BEGIN
                          REPORT.RUN(65010,TRUE,TRUE,ResearchCenter);
                        END;
                    end;
                }
                separator(Action11)
                {
                }
                action("Center Grant Profile")
                {
                    Image = report;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        ResearchCenter.RESET;
                        ResearchCenter.SETRANGE(Code,Code);
                        IF ResearchCenter.FIND('-') THEN BEGIN
                          REPORT.RUN(65011,TRUE,TRUE,ResearchCenter);
                        END;
                    end;
                }
                action("Center Projects Profile")
                {
                    Image = report;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        ResearchCenter.RESET;
                        ResearchCenter.SETRANGE(Code,Code);
                        IF ResearchCenter.FIND('-') THEN BEGIN
                          REPORT.RUN(65012,TRUE,TRUE,ResearchCenter);
                        END;
                    end;
                }
                separator(Action5)
                {
                }
                action("Fixed Assets List")
                {
                    Image = report;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        ResearchCenter.RESET;
                        ResearchCenter.SETRANGE(Code,Code);
                        IF ResearchCenter.FIND('-') THEN BEGIN
                          REPORT.RUN(65013,TRUE,TRUE,ResearchCenter);
                        END;
                    end;
                }
            }
        }
    }

    var
        CompInfo: Record "Company Information";
        WorkDescription: Text;
        ResearchCenter: Record "Research Center";
        Text0001: Label 'Research Code %1 should not be blank';
        Text0002: Label 'Details updated successfully';
        ShowMapLbl: Label 'Show on Map';
}
