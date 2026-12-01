report 70026 "Evaluation Committee"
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
            column(Email; Email)
            {
            }
            column(Tel; Tel)
            {
            }
            column(ID; ID)
            {
            }
            column(PersonalNo; PersonalNo)
            {
            }
            dataitem("Commitee Members"; "Commitee Members")
            {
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

                trigger OnAfterGetRecord()
                begin
                    EMP.RESET;
                    EMP.SETRANGE("No.", "Commitee Members"."Employee No");
                    IF EMP.FINDSET THEN BEGIN
                      Email:=EMP."E-Mail";
                      Tel:=EMP."Phone No.";
                      ID:=EMP."National ID";
                      PersonalNo:=EMP."P.I.N";
                      END;
                end;
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/EvaluationCommittee.rdlc';
        }
    }

    var
        EMP: Record Employee;
        Email: Text[100];
        Tel: Text[100];
        ID: Code[100];
        PersonalNo: Code[100];
}
