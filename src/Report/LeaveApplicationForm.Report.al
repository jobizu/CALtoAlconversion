report 69005 "Leave Application Form"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("HR Leave Application"; "HR Leave Application")
        {
            RequestFilterFields = "Application Code";
            column(C_Name; CompInfo.Name)
            {
            }
            column(C_Address; CompInfo.Address)
            {
            }
            column(C_Address2; CompInfo."Address 2")
            {
            }
            column(C_PostCode; CompInfo."Post Code")
            {
            }
            column(C_City; CompInfo.City)
            {
            }
            column(C_Picture; CompInfo.Picture)
            {
            }
            column(C_Country; CompInfo."Country/Region Code")
            {
            }
            column(C_Phone; CompInfo."Phone No.")
            {
            }
            column(dEarnd; dEarnd)
            {
            }
            column(dTaken; dTaken)
            {
            }
            column(dLeft; dLeft)
            {
            }
            column(ApplicationCode_HRLeaveApplication; "HR Leave Application"."Application Code")
            {
            }
            column(LeaveType_HRLeaveApplication; "HR Leave Application"."Leave Type")
            {
            }
            column(DaysApplied_HRLeaveApplication; "HR Leave Application"."Days Applied")
            {
            }
            column(StartDate_HRLeaveApplication; "HR Leave Application"."Start Date")
            {
            }
            column(ReturnDate_HRLeaveApplication; "HR Leave Application"."Return Date")
            {
            }
            column(ApplicationDate_HRLeaveApplication; "HR Leave Application"."Application Date")
            {
            }
            column(Status_HRLeaveApplication; "HR Leave Application".Status)
            {
            }
            column(test_HRLeaveApplication; "HR Leave Application".Address)
            {
            }
            column(ApplicantComments_HRLeaveApplication; "HR Leave Application"."Applicant Comments")
            {
            }
            column(Noseries_HRLeaveApplication; "HR Leave Application"."No series")
            {
            }
            column(Selected_HRLeaveApplication; "HR Leave Application".Selected)
            {
            }
            column(tes_HRLeaveApplication; "HR Leave Application"."Alternative Address")
            {
            }
            column(CurrentBalance_HRLeaveApplication; "HR Leave Application"."Current Balance")
            {
            }
            column(EndDate_HRLeaveApplication; "HR Leave Application"."End Date")
            {
            }
            column(TotalTaken_HRLeaveApplication; "HR Leave Application"."Total Taken")
            {
            }
            column(EmailAddress_HRLeaveApplication; "HR Leave Application"."E-mail Address")
            {
            }
            column(EntryNo_HRLeaveApplication; "HR Leave Application"."Entry No")
            {
            }
            column(StartDateFilter_HRLeaveApplication; "HR Leave Application"."Start Date Filter")
            {
            }
            column(CellPhoneNumber_HRLeaveApplication; "HR Leave Application"."Cell Phone Number")
            {
            }
            column(RequestLeaveAllowance_HRLeaveApplication; "HR Leave Application"."Request Leave Allowance")
            {
            }
            column(Picture_HRLeaveApplication; "HR Leave Application".Picture)
            {
            }
            column(Names_HRLeaveApplication; "HR Leave Application".Names)
            {
            }
            column(LeaveAllowanceEntittlement_HRLeaveApplication; "HR Leave Application"."Leave Allowance Entittlement")
            {
            }
            column(LeaveAllowanceAmount_HRLeaveApplication; "HR Leave Application"."Leave Allowance Amount")
            {
            }
            column(DetailsofExamination_HRLeaveApplication; "HR Leave Application"."Details of Examination")
            {
            }
            column(DateofExam_HRLeaveApplication; "HR Leave Application"."Date of Exam")
            {
            }
            column(Reliever_HRLeaveApplication; "HR Leave Application".Reliever)
            {
            }
            column(RelieverName_HRLeaveApplication; "HR Leave Application"."Reliever Name")
            {
            }
            column(Description_HRLeaveApplication; "HR Leave Application".Description)
            {
            }
            column(SupervisorEmail_HRLeaveApplication; "HR Leave Application"."Fax Number")
            {
            }
            column(NumberofPreviousAttempts_HRLeaveApplication; "HR Leave Application"."Number of Previous Attempts")
            {
            }
            column(JobTittle_HRLeaveApplication; "HR Leave Application"."Job Tittle")
            {
            }
            column(UserID_HRLeaveApplication; "HR Leave Application"."User ID")
            {
            }
            column(EmployeeNo_HRLeaveApplication; "HR Leave Application"."Employee No")
            {
            }
            column(Supervisor_HRLeaveApplication; "HR Leave Application"."Mobile Number")
            {
            }
            column(ResponsibilityCenter_HRLeaveApplication; "HR Leave Application"."Responsibility Center")
            {
            }
            column(Approveddays_HRLeaveApplication; "HR Leave Application"."Approved days")
            {
            }
            column(Attachments_HRLeaveApplication; "HR Leave Application".Attachments)
            {
            }
            column(Emergency_HRLeaveApplication; "HR Leave Application".Emergency)
            {
            }
            column(ApproverComments_HRLeaveApplication; "HR Leave Application"."Approver Comments")
            {
            }
            column(RelieverAddress_HRLeaveApplication; "HR Leave Application".RelieverAddress)
            {
            }
            column(Grade_HRLeaveApplication; "HR Leave Application".Grade)
            {
            }
            column(Reason_HRLeaveApplication; "HR Leave Application".Reason)
            {
            }
            column(Department_HRLeaveApplication; "HR Leave Application".Department)
            {
            }
            column(Posted_HRLeaveApplication; "HR Leave Application".Posted)
            {
            }
            column(EmployeeName_HRLeaveApplication; "HR Leave Application"."Employee Name")
            {
            }
            column(ResumptionDate_HRLeaveApplication; "HR Leave Application"."Resumption Date")
            {
            }
            column(DepartmentName_HRLeaveApplication; "HR Leave Application"."Department Name")
            {
            }
            column(JobID_HRLeaveApplication; "HR Leave Application"."Job ID")
            {
            }
            column(Designation_HRLeaveApplication; "HR Leave Application".Designation)
            {
            }
            column(PreparedBy; UserSetup."Employee Name")
            {
            }
            column(DatePrepared; ApproverDate[1])
            {
            }
            column(PreparedBy_Signature; UserSetup.Picture)
            {
            }
            column(Supervisor; UserSetup2."Employee Name")
            {
            }
            column(DateExamined; ApproverDate[2])
            {
            }
            column(ExaminedBy_Signature; UserSetup1.Picture)
            {
            }
            column(HRApproval; UserSetup2."Employee Name")
            {
            }
            column(HRApprovalDate; ApproverDate[3])
            {
            }
            column(HRSignature; UserSetup2.Picture)
            {
            }
            column(Authorizer; UserSetup3."Employee Name")
            {
            }
            column(DateAuthorized; ApproverDate[4])
            {
            }
            column(Authorizer_Signature; UserSetup3.Picture)
            {
            }

            trigger OnPreDataItem()
            begin
                CompInfo.GET;
                CompInfo.CALCFIELDS(Picture);
            end;

            trigger OnAfterGetRecord()
            begin
                //Approvals
                ApprovalEntries.RESET;
                ApprovalEntries.SETRANGE("Table ID",69205);
                ApprovalEntries.SETRANGE("Approval Code","HR Leave Application"."Application Code");
                ApprovalEntries.SETRANGE(Status,ApprovalEntries.Status::Approved);
                IF ApprovalEntries.FIND('-') THEN BEGIN
                   i:=0;
                 REPEAT
                 i:=i+1;
                IF i=1 THEN BEGIN
                Approver[1]:=ApprovalEntries."Sender ID";
                ApproverDate[1]:=ApprovalEntries."Date-Time Sent for Approval";
                 IF UserSetup.GET(Approver[1]) THEN
                    UserSetup.CALCFIELDS(Picture);

                Approver[2]:=ApprovalEntries."Approver ID";
                ApproverDate[2]:=ApprovalEntries."Last Date-Time Modified";
                 IF UserSetup1.GET(Approver[2]) THEN
                    UserSetup1.CALCFIELDS(Picture);
                END;
                IF i=2 THEN
                BEGIN
                Approver[3]:=ApprovalEntries."Approver ID";
                ApproverDate[3]:=ApprovalEntries."Last Date-Time Modified";
                 IF UserSetup2.GET(Approver[3]) THEN
                    UserSetup2.CALCFIELDS(Picture);
                END;
                IF i=3 THEN
                BEGIN
                Approver[4]:=ApprovalEntries."Approver ID";
                ApproverDate[4]:=ApprovalEntries."Last Date-Time Modified";
                 IF UserSetup3.GET(Approver[4]) THEN
                    UserSetup3.CALCFIELDS(Picture);
                END;
                UNTIL
                ApprovalEntries.NEXT=0;

                END;

                  dAlloc := 0;
                  dEarnd := 0;
                  dTaken := 0;
                  dLeft := 0;
                  cReimbsd := 0;
                  cPerDay := 0;
                  cbf:=0;
                  IF HREmp.GET("Employee No") THEN BEGIN
                  HREmp.SETFILTER(HREmp."Leave Type Filter","HR Leave Application"."Leave Type");
                  HREmp.CALCFIELDS(HREmp."Allocated Leave Days");
                  dAlloc := HREmp."Allocated Leave Days";
                  HREmp.VALIDATE(HREmp."Allocated Leave Days");
                  dEarnd := HREmp."Total (Leave Days)";
                  HREmp.CALCFIELDS(HREmp."Total Leave Taken");
                  dTaken := HREmp."Total Leave Taken";
                  HREmp.CALCFIELDS(HREmp."Leave Outstanding Bal");
                  dLeft := HREmp."Leave Outstanding Bal";
                  cReimbsd :=HREmp."Cash - Leave Earned";
                  cPerDay := HREmp."Cash per Leave Day" ;
                  HREmp.CALCFIELDS(HREmp."Reimbursed Leave Days");
                  cbf:=HREmp."Reimbursed Leave Days";
                  END;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/LeaveApplicationForm.rdlc';
        }
    }

    var
        CompInfo: Record "Company Information";
        ApprovalEntries: Record "Approval Entry";
        Approver: array[10] of Code[50];
        ApproverDate: array[10] of DateTime;
        UserSetup: Record "User Setup";
        UserSetup1: Record "User Setup";
        UserSetup2: Record "User Setup";
        UserSetup3: Record "User Setup";
        i: Integer;
        HREmp: Record Employee;
        dAlloc: Decimal;
        dEarnd: Decimal;
        dTaken: Decimal;
        dLeft: Decimal;
        cReimbsd: Decimal;
        cPerDay: Decimal;
        cbf: Decimal;
        HRLeaveTypes: Record "HR Leave Types";

    trigger OnPreReport()
    begin
        CompInfo.GET;
        CompInfo.CALCFIELDS(Picture);
    end;
}
