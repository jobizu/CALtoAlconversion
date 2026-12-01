report 80001 "Corporate Strategic Plan"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Corporate Strategic Plans"; "Corporate Strategic Plans")
        {
            RequestFilterFields = Code;
            column(Code_CorporateStrategicPlans; "Corporate Strategic Plans".Code)
            {
            }
            column(Description_CorporateStrategicPlans; "Corporate Strategic Plans".Description)
            {
            }
            column(PrimaryTheme_CorporateStrategicPlans; "Corporate Strategic Plans"."Primary Theme")
            {
            }
            column(StrategyFramework_CorporateStrategicPlans; "Corporate Strategic Plans"."Strategy Framework")
            {
            }
            column(StartDate_CorporateStrategicPlans; "Corporate Strategic Plans"."Start Date")
            {
            }
            column(EndDate_CorporateStrategicPlans; "Corporate Strategic Plans"."End Date")
            {
            }
            column(DurationYears_CorporateStrategicPlans; "Corporate Strategic Plans"."Duration (Years)")
            {
            }
            column(VisionStatement_CorporateStrategicPlans; "Corporate Strategic Plans"."Vision Statement")
            {
            }
            column(MissionStatement_CorporateStrategicPlans; "Corporate Strategic Plans"."Mission Statement")
            {
            }
            column(ImplementationStatus_CorporateStrategicPlans; "Corporate Strategic Plans"."Implementation Status")
            {
            }
            column(ApprovalStatus_CorporateStrategicPlans; "Corporate Strategic Plans"."Approval Status")
            {
            }
            column(NoSeries_CorporateStrategicPlans; "Corporate Strategic Plans"."No. Series")
            {
            }
            column(CreatedBy_CorporateStrategicPlans; "Corporate Strategic Plans"."Created By")
            {
            }
            column(CreatedDate_CorporateStrategicPlans; "Corporate Strategic Plans"."Created Date")
            {
            }
            column(CreationTime_CorporateStrategicPlans; "Corporate Strategic Plans"."Creation Time")
            {
            }
            dataitem("Company Information"; "Company Information")
            {
                column(Name_CompanyInformation; "Company Information".Name)
                {
                }
                column(Name2_CompanyInformation; "Company Information"."Name 2")
                {
                }
                column(Address_CompanyInformation; "Company Information".Address)
                {
                }
                column(Address2_CompanyInformation; "Company Information"."Address 2")
                {
                }
                column(City_CompanyInformation; "Company Information".City)
                {
                }
                column(Picture_CompanyInformation; "Company Information".Picture)
                {
                }
                column(PostCode_CompanyInformation; "Company Information"."Post Code")
                {
                }
                column(County_CompanyInformation; "Company Information".County)
                {
                }
                column(CountryName; CountryName)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    /*Country.RESET;
                    Country.SETRANGE(Code, "Company Information"."Country/Region Code");
                    IF Country.FINDSET THEN
                      CountryName:=Country.Name;*/


                    IF Country.GET("Company Information"."Country/Region Code") THEN
                       CountryName:=Country.Name;
                end;
            }
            dataitem("Strategic Initiative"; "Strategic Initiative")
            {
                DataItemLink = "Strategic Plan ID" = field(Code);
                column(StrategicPlanID_StrategicInitiative; "Strategic Initiative"."Strategic Plan ID")
                {
                }
                column(ThemeID_StrategicInitiative; "Strategic Initiative"."Theme ID")
                {
                }
                column(ObjectiveID_StrategicInitiative; "Strategic Initiative"."Objective ID")
                {
                }
                column(StrategyID_StrategicInitiative; "Strategic Initiative"."Strategy ID")
                {
                }
                column(Code_StrategicInitiative; "Strategic Initiative".Code)
                {
                }
                column(Description_StrategicInitiative; "Strategic Initiative".Description)
                {
                }
                column(FrameworkPerspective_StrategicInitiative; "Strategic Initiative"."Framework Perspective")
                {
                }
                column(StrategyPlannedTarget_StrategicInitiative; "Strategic Initiative"."Strategy Planned Target")
                {
                }
                column(PCPlannedTarget_StrategicInitiative; "Strategic Initiative"."PC Planned Target")
                {
                }
                column(AchievedTarget_StrategicInitiative; "Strategic Initiative"."Achieved Target")
                {
                }
                column(PlannedBudget_StrategicInitiative; "Strategic Initiative"."Planned Budget")
                {
                }
                column(UsageBudget_StrategicInitiative; "Strategic Initiative"."Usage Budget")
                {
                }
                column(StrategyFramework_StrategicInitiative; "Strategic Initiative"."Strategy Framework")
                {
                }
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/CorporateStrategicPlan.rdlc';
        }
    }

    var
        Country: Record "Country/Region";
        CountryName: Code[100];
}
