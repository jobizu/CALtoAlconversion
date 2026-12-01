report 69117 "HR Leave Applications List"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("HR Leave Application"; "HR Leave Application")
        {
            RequestFilterFields = "Application Code", "Application Date", Status;
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY,0,4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }
            column(HR_Leave_Application__Application_Code_; "Application Code")
            {
            }
            column(HR_Leave_Application__Application_Date_; "Application Date")
            {
            }
            column(HR_Leave_Application__Employee_No_; "Employee No")
            {
            }
            column(EmployeeName_HRLeaveApplication; "HR Leave Application"."Employee Name")
            {
            }
            column(HR_Leave_Application__Job_Tittle_; "Job Tittle")
            {
            }
            column(HR_Leave_Application_Supervisor; "Mobile Number")
            {
            }
            column(HR_Leave_Application__Leave_Type_; "Leave Type")
            {
            }
            column(HR_Leave_Application__Days_Applied_; "Days Applied")
            {
            }
            column(HR_Leave_Application__Start_Date_; "Start Date")
            {
            }
            column(HR_Leave_Application__Return_Date_; "Return Date")
            {
            }
            column(HR_Leave_Application_Reliever; Reliever)
            {
            }
            column(HR_Leave_Application__Reliever_Name_; "Reliever Name")
            {
            }
            column(Status_HRLeaveApplication; "HR Leave Application".Status)
            {
            }
            column(HR_Leave_ApplicationCaption; HR_Leave_ApplicationCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(HR_Leave_Application__Application_Code_Caption; FIELDCAPTION("Application Code"))
            {
            }
            column(HR_Leave_Application__Application_Date_Caption; FIELDCAPTION("Application Date"))
            {
            }
            column(HR_Leave_Application__Employee_No_Caption; FIELDCAPTION("Employee No"))
            {
            }
            column(HR_Leave_Application__Job_Tittle_Caption; FIELDCAPTION("Job Tittle"))
            {
            }
            column(HR_Leave_Application_SupervisorCaption; FIELDCAPTION("Mobile Number"))
            {
            }
            column(HR_Leave_Application__Leave_Type_Caption; FIELDCAPTION("Leave Type"))
            {
            }
            column(HR_Leave_Application__Days_Applied_Caption; FIELDCAPTION("Days Applied"))
            {
            }
            column(HR_Leave_Application__Start_Date_Caption; FIELDCAPTION("Start Date"))
            {
            }
            column(HR_Leave_Application__Return_Date_Caption; FIELDCAPTION("Return Date"))
            {
            }
            column(HR_Leave_Application_RelieverCaption; FIELDCAPTION(Reliever))
            {
            }
            column(HR_Leave_Application__Reliever_Name_Caption; FIELDCAPTION("Reliever Name"))
            {
            }
            column(Picture; CI.Picture)
            {
            }
            column(Department; Dept)
            {
            }

            trigger OnAfterGetRecord()
            begin
                EMp.RESET;
                EMp.SETRANGE(EMp."No.","HR Leave Application"."Employee No");
                IF EMp.FIND('-') THEN BEGIN
                Dept:=EMp."Department Name"
                END
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/HRLeaveApplicationsList.rdlc';
        }
    }

    var
        HR_Leave_ApplicationCaptionLbl: Label 'HR Leave Application';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        CI: Record "Company Information";
        Dept: Text;
        EMp: Record Employee;

    trigger OnPreReport()
    begin
        CI.RESET;
        CI.GET;
        CI.CALCFIELDS(CI.Picture);
    end;
}
