report 69136 "Employees with Excess Claims"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Medical Scheme Header"; "Medical Scheme Header")
        {
            DataItemTableView = sorting("No.");
            PrintOnlyIfDetail = false;
            RequestFilterFields = "Entitlement -Inpatient";
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY,0,4))
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }
            column(CompanyInfo_Picture; CompanyInfo.Picture)
            {
            }
            column(Medical_Scheme_Header1__Employee_No_; "Employee No")
            {
            }
            column(Medical_Scheme_Header1__Employee_Name_; "Employee Name")
            {
            }
            column(Medical_Scheme_Header1__Entitlement__Inpatient_; "Entitlement -Inpatient")
            {
            }
            column(Medical_Scheme_Header1__Entitlement__OutPatient_; "Entitlement -OutPatient")
            {
            }
            column(Medical_Scheme_Header1__In_Patient_Claims_; "In-Patient Claims")
            {
            }
            column(Medical_Scheme_Header1__Out_Patient_Claims_; "Out-Patient Claims")
            {
            }
            column(Medical_Scheme_Header1__Policy_Start_Date_; "Policy Start Date")
            {
            }
            column(Medical_Scheme_Header1__Policy_Expiry_Date_; "Policy Expiry Date")
            {
            }
            column(Employees_with_Excess_ClaimsCaption; Employees_with_Excess_ClaimsCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Medical_Scheme_Header1__Employee_No_Caption; FIELDCAPTION("Employee No"))
            {
            }
            column(Medical_Scheme_Header1__Employee_Name_Caption; FIELDCAPTION("Employee Name"))
            {
            }
            column(Medical_Scheme_Header1__Entitlement__Inpatient_Caption; FIELDCAPTION("Entitlement -Inpatient"))
            {
            }
            column(Medical_Scheme_Header1__Entitlement__OutPatient_Caption; FIELDCAPTION("Entitlement -OutPatient"))
            {
            }
            column(Medical_Scheme_Header1__In_Patient_Claims_Caption; FIELDCAPTION("In-Patient Claims"))
            {
            }
            column(Medical_Scheme_Header1__Out_Patient_Claims_Caption; FIELDCAPTION("Out-Patient Claims"))
            {
            }
            column(Medical_Scheme_Header1__Policy_Start_Date_Caption; FIELDCAPTION("Policy Start Date"))
            {
            }
            column(Medical_Scheme_Header1__Policy_Expiry_Date_Caption; FIELDCAPTION("Policy Expiry Date"))
            {
            }
            column(Medical_Scheme_Header1_No_; "No.")
            {
            }

            trigger OnPreDataItem()
            begin
                CompanyInfo.RESET;
                CompanyInfo.CALCFIELDS(CompanyInfo.Picture);
            end;

            trigger OnAfterGetRecord()
            begin
                amount:=0;
                  amount:="Entitlement -OutPatient"-"Out-Patient Claims" ;
                IF amount>0 THEN BEGIN
                CurrReport.SKIP;

                                END
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/EmployeeswithExcessClaims.rdlc';
        }
    }

    var
        excessclaim: Record "Medical Scheme Header";
        amount: Decimal;
        CompanyInfo: Record "Company Information";
        Employees_with_Excess_ClaimsCaptionLbl: Label 'Employees with Excess Claims';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
}
