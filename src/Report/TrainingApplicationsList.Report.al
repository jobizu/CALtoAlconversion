report 69121 "Training Applications List"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("HR Training Applications"; "Training Requests")
        {
            RequestFilterFields = Code;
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
            column(HR_Training_Applications__Application_No_; Code)
            {
            }
            column(HR_Training_Applications__Application_Date_; "Application Date")
            {
            }
            column(HR_Training_Applications__Employee_No__; "Employee No.")
            {
            }
            column(HR_Training_Applications__Employee_Name_; "Employee Name")
            {
            }
            column(HR_Training_Applications__Employee_Department_; "Employee Department")
            {
            }
            column(Activity; "HR Training Applications"."Global Dimension 1 Code")
            {
            }
            column(Branch; "HR Training Applications"."Global Dimension 2 Code")
            {
            }
            column(ResponsibilityCenter; "HR Training Applications"."Responsibility Center")
            {
            }
            column(HR_Training_Applications__Course_Title_; "Course Title")
            {
            }
            column(HR_Training_Applications__Purpose_of_Training_; "Purpose of Training")
            {
            }
            column(Cost; "HR Training Applications".Cost)
            {
            }
            column(HR_Training_ApplicationsCaption; HR_Training_ApplicationsCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(P_O__BoxCaption; P_O__BoxCaptionLbl)
            {
            }
            column(Training_Applications_ListCaption; Training_Applications_ListCaptionLbl)
            {
            }
            column(HR_Training_Applications__Application_No_Caption; FIELDCAPTION(Code))
            {
            }
            column(HR_Training_Applications__Application_Date_Caption; FIELDCAPTION("Application Date"))
            {
            }
            column(HR_Training_Applications__Employee_No__Caption; FIELDCAPTION("Employee No."))
            {
            }
            column(HR_Training_Applications__Employee_Name_Caption; FIELDCAPTION("Employee Name"))
            {
            }
            column(HR_Training_Applications__Employee_Department_Caption; FIELDCAPTION("Employee Department"))
            {
            }
            column(HR_Training_Applications__Course_Title_Caption; FIELDCAPTION("Course Title"))
            {
            }
            column(HR_Training_Applications__Purpose_of_Training_Caption; FIELDCAPTION("Purpose of Training"))
            {
            }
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
            column(CI_City; CI.City)
            {
                IncludeCaption = true;
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/TrainingApplicationsList.rdlc';
        }
    }

    var
        CI: Record "Company Information";
        HR_Training_ApplicationsCaptionLbl: Label 'HR Training Applications';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        P_O__BoxCaptionLbl: Label 'P.O. Box';
        Training_Applications_ListCaptionLbl: Label 'Training Applications List';

    trigger OnPreReport()
    begin
        CI.GET();
        CI.CALCFIELDS(CI.Picture);
    end;
}
