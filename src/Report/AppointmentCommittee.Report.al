report 70031 "Appointment Committee"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Tender Commitee Appointment1"; "Tender Commitee Appointment1")
        {
            column(TenderQuotationNo_TenderCommiteeAppointment1; "Tender Commitee Appointment1"."Tender/Quotation No")
            {
            }
            column(CommitteeID_TenderCommiteeAppointment1; "Tender Commitee Appointment1"."Committee ID")
            {
            }
            column(CommitteeName_TenderCommiteeAppointment1; "Tender Commitee Appointment1"."Committee Name")
            {
            }
            column(CreationDate_TenderCommiteeAppointment1; "Tender Commitee Appointment1"."Creation Date")
            {
            }
            column(UserID_TenderCommiteeAppointment1; "Tender Commitee Appointment1"."User ID")
            {
            }
            column(Title_TenderCommiteeAppointment1; "Tender Commitee Appointment1".Title)
            {
            }
            column(AppointmentNo_TenderCommiteeAppointment1; "Tender Commitee Appointment1"."Appointment No")
            {
            }
            column(NoSeries_TenderCommiteeAppointment1; "Tender Commitee Appointment1"."No. Series")
            {
            }
            column(Status_TenderCommiteeAppointment1; "Tender Commitee Appointment1".Status)
            {
            }
            column(NoofMembers_TenderCommiteeAppointment1; "Tender Commitee Appointment1"."No of Members")
            {
            }
            column(DeadlineForReportSubmission_TenderCommiteeAppointment1; "Tender Commitee Appointment1"."Deadline For Report Submission")
            {
            }
            column(Location_TenderCommiteeAppointment1; "Tender Commitee Appointment1".Location)
            {
            }
            dataitem("Commitee Members"; "Commitee Members")
            {
                DataItemLink = "Appointment No" = field("Appointment No");
                column(RefNo_CommiteeMembers; "Commitee Members"."Ref No")
                {
                }
                column(Commitee_CommiteeMembers; "Commitee Members".Commitee)
                {
                }
                column(EmployeeNo_CommiteeMembers; "Commitee Members"."Employee No")
                {
                }
                column(Name_CommiteeMembers; "Commitee Members".Name)
                {
                }
                column(AppointmentNo_CommiteeMembers; "Commitee Members"."Appointment No")
                {
                }
                column(Chair_CommiteeMembers; "Commitee Members".Chair)
                {
                }
                column(Secretary_CommiteeMembers; "Commitee Members".Secretary)
                {
                }
                column(Role_CommiteeMembers; "Commitee Members".Role)
                {
                }
            }
        }
        dataitem("Company Information"; "Company Information")
        {
            column(Picture_CompanyInformation; "Company Information".Picture)
            {
            }
            column(PictureLastModDateTime_CompanyInformation; "Company Information"."Picture - Last Mod. Date Time")
            {
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/AppointmentCommittee.rdlc';
        }
    }
}
