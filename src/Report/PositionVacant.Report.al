report 69128 "Position (Vacant)"
{
    Caption = 'HR Jobs (Vacant)';
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Company Jobs"; "Company Jobs")
        {
            DataItemTableView = order(ascending) where("Vacant Positions" = filter(> 0));
            PrintOnlyIfDetail = false;
            RequestFilterFields = "Job ID";
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY,0,4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(HR_Jobs_UserID; UserID)
            {
            }
            column(CI_Picture; CI.Picture)
            {
            }
            column(CI_City; CI.City)
            {
            }
            column(CI__Address_2______CI__Post_Code_; CI."Address 2")
            {
            }
            column(CI_Address; CI.Address)
            {
            }
            column(CI_PhoneNo; CI."Phone No.")
            {
            }
            column(HR_Jobs__Job_ID_; "Job ID")
            {
            }
            column(HR_Jobs__Job_Description_; "Job Description")
            {
            }
            column(HR_Jobs__No_of_Posts_; "No of Posts")
            {
            }
            column(HR_Jobs__Position_Reporting_to_; "Position Reporting to")
            {
            }
            column(HR_Jobs__Occupied_Positions_; "Occupied Positions")
            {
            }
            column(HR_Jobs__Vacant_Positions_; "Vacant Positions")
            {
            }
            column(HR_JobsCaption; HR_JobsCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Jobs_with_Vacant_PositionsCaption; Jobs_with_Vacant_PositionsCaptionLbl)
            {
            }
            column(P_O__BoxCaption; P_O__BoxCaptionLbl)
            {
            }
            column(HR_Jobs__Job_ID_Caption; FIELDCAPTION("Job ID"))
            {
            }
            column(HR_Jobs__Job_Description_Caption; FIELDCAPTION("Job Description"))
            {
            }
            column(HR_Jobs__No_of_Posts_Caption; FIELDCAPTION("No of Posts"))
            {
            }
            column(HR_Jobs__Position_Reporting_to_Caption; FIELDCAPTION("Position Reporting to"))
            {
            }
            column(HR_Jobs__Occupied_Positions_Caption; FIELDCAPTION("Occupied Positions"))
            {
            }
            column(HR_Jobs__Vacant_Positions_Caption; FIELDCAPTION("Vacant Positions"))
            {
            }

            trigger OnAfterGetRecord()
            begin
                VALIDATE("Vacant Positions");
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/PositionVacant.rdlc';
        }
    }

    var
        CI: Record "Company Information";
        HR_JobsCaptionLbl: Label 'HR Jobs';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Jobs_with_Vacant_PositionsCaptionLbl: Label 'Jobs with Vacant Positions';
        P_O__BoxCaptionLbl: Label 'P.O. Box';
        Userid: Label 'USERID';
        HRJobs: Record "Company Jobs";
        JobIDDesc: Text;

    trigger OnPreReport()
    begin
        //ERROR('');

        CI.RESET;
        CI.GET();
        CI.CALCFIELDS(CI.Picture);
    end;
}
