report 69127 "Positions (Occupied)"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Company Jobs"; "Company Jobs")
        {
            DataItemTableView = where("Occupied Positions" = filter(> 0));
            RequestFilterFields = "Job ID";
            column(CI_Name; CI.Name)
            {
                IncludeCaption = true;
            }
            column(CI_Address; CI.Address)
            {
                IncludeCaption = true;
            }
            column(CI_Address2; CI."Address 2")
            {
                IncludeCaption = true;
            }
            column(CI_PhoneNo; CI."Phone No.")
            {
                IncludeCaption = true;
            }
            column(CI_Picture; CI.Picture)
            {
                IncludeCaption = true;
            }
            column(NoofPosts_HRJobs; "No of Posts")
            {
                IncludeCaption = true;
            }
            column(OccupiedPositions_HRJobs; "Occupied Positions")
            {
                IncludeCaption = true;
            }
            column(JobID_HRJobs; "Job ID")
            {
                IncludeCaption = true;
            }
            column(JobDescription_HRJobs; "Job Description")
            {
                IncludeCaption = true;
            }
            column(CI_City; CI.City)
            {
                IncludeCaption = true;
            }
            dataitem(Employee; Employee)
            {
                DataItemLink = Position = field("Job ID");
                column(No_HREmployees; Employee."No.")
                {
                    IncludeCaption = true;
                }
                column(FirstName_HREmployees; Employee."First Name")
                {
                    IncludeCaption = true;
                }
                column(MiddleName_HREmployees; Employee."Middle Name")
                {
                    IncludeCaption = true;
                }
                column(LastName_HREmployees; Employee."Last Name")
                {
                    IncludeCaption = true;
                }
                column(JobTitle_HREmployees; Employee."Job Title")
                {
                    IncludeCaption = true;
                }
                column(UserID_HREmployees; Employee."User ID")
                {
                    IncludeCaption = true;
                }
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
            LayoutFile = './src/Report/Layouts/PositionsOccupied.rdlc';
        }
    }

    var
        CI: Record "Company Information";
        HR_JobsCaptionLbl: Label 'HR Jobs';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Jobs_with_OccupantsCaptionLbl: Label 'Jobs with Occupants';
        P_O__BoxCaptionLbl: Label 'P.O. Box';

    trigger OnPreReport()
    begin
        CI.GET();
        CI.CALCFIELDS(CI.Picture);
    end;
}
