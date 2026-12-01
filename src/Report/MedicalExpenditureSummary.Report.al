report 69135 "Medical Expenditure -Summary"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = where(Status = const(Active));
            column(USERID; USERID)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY,0,4))
            {
            }
            column(CompanyInfo_Picture; CompanyInfo.Picture)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Medical_Cover_SelectionCaption; Medical_Cover_SelectionCaptionLbl)
            {
            }
            column(Employee_No_; "No.")
            {
            }
            dataitem(Table51511306; Table51511306)
            {
                PrintOnlyIfDetail = false;
                RequestFilterFields = "Employee No", "Cover Type", "Cover Selected", "Policy Expiry Date";
                DataItemLink = "Employee No" = field("No.");
                column(Medical_Scheme_Header1__GETFILTERS; "Medical Scheme Header".GETFILTERS)
                {
                }
                column(Medical_Scheme_Header1__Employee_Name_; "Employee Name")
                {
                }
                column(Medical_Scheme_Header1__Cover_Type_; "Cover Type")
                {
                }
                column(Medical_Scheme_Header1__Entitlement__OutPatient_; "Entitlement -OutPatient")
                {
                }
                column(Entitlement__OutPatient___Out_Patient_Claims_; "Entitlement -OutPatient"-"Out-Patient Claims")
                {
                }
                column(Medical_Scheme_Header1__Out_Patient_Claims_; "Out-Patient Claims")
                {
                }
                column(Medical_Scheme_Header1__Entitlement__Inpatient_; "Entitlement -Inpatient")
                {
                }
                column(Entitlement__Inpatient___In_Patient_Claims_; "Entitlement -Inpatient"-"In-Patient Claims")
                {
                }
                column(Medical_Scheme_Header1__In_Patient_Claims_; "In-Patient Claims")
                {
                }
                column(Employee_NameCaption; Employee_NameCaptionLbl)
                {
                }
                column(Medical_Scheme_Header1__Cover_Type_Caption; FIELDCAPTION("Cover Type"))
                {
                }
                column(ExpenditureCaption; ExpenditureCaptionLbl)
                {
                }
                column(Outpatient_BalanceCaption; Outpatient_BalanceCaptionLbl)
                {
                }
                column(Medical_Scheme_Header1__Entitlement__OutPatient_Caption; FIELDCAPTION("Entitlement -OutPatient"))
                {
                }
                column(Medical_Scheme_Header1__Entitlement__Inpatient_Caption; FIELDCAPTION("Entitlement -Inpatient"))
                {
                }
                column(In_Patient_ExpenditureCaption; In_Patient_ExpenditureCaptionLbl)
                {
                }
                column(In_Patient_BalanceCaption; In_Patient_BalanceCaptionLbl)
                {
                }
                column(Medical_Scheme_Header1_No_; "No.")
                {
                }
                column(Medical_Scheme_Header1_Employee_No; "Employee No")
                {
                }
                column(Medical_Scheme_Header1_Policy_Start_Date; "Policy Start Date")
                {
                }
                dataitem(Table51511307; Table51511307)
                {
                    DataItemLink = "Employee Code" = field("Employee No"), "Medical Scheme No" = field("No."), "Policy Start Date" = field("Policy Start Date");
                    column(Medical_Scheme_Lines1_Relationship; Relationship)
                    {
                    }
                    column(Medical_Scheme_Lines1__Date_Of_Birth_; "Date Of Birth")
                    {
                    }
                    column(Medical_Scheme_Lines1_Gender; Gender)
                    {
                    }
                    column(Medical_Scheme_Lines1__Other_Names_; "Other Names")
                    {
                    }
                    column(Medical_Scheme_Lines1_SurName; SurName)
                    {
                    }
                    column(Medical_Scheme_Lines1__Employee_Code_; "Employee Code")
                    {
                    }
                    column(Medical_Scheme_Lines1__Employee_Code_Caption; FIELDCAPTION("Employee Code"))
                    {
                    }
                    column(Medical_Scheme_Lines1_SurNameCaption; FIELDCAPTION(SurName))
                    {
                    }
                    column(Medical_Scheme_Lines1__Other_Names_Caption; FIELDCAPTION("Other Names"))
                    {
                    }
                    column(Medical_Scheme_Lines1_RelationshipCaption; FIELDCAPTION(Relationship))
                    {
                    }
                    column(Medical_Scheme_Lines1__Date_Of_Birth_Caption; FIELDCAPTION("Date Of Birth"))
                    {
                    }
                    column(Medical_Scheme_Lines1_GenderCaption; FIELDCAPTION(Gender))
                    {
                    }
                    column(Medical_Scheme_Lines1_Medical_Scheme_No; "Medical Scheme No")
                    {
                    }
                    column(Medical_Scheme_Lines1_Line_No_; "Line No.")
                    {
                    }
                    column(Medical_Scheme_Lines1_Policy_Start_Date; "Policy Start Date")
                    {
                    }
                }

                trigger OnPreDataItem()
                begin

                    CurrReport.CREATETOTALS(MedScheme."Entitlement -OutPatient",MedScheme."Out-Patient Claims");
                end;

                trigger OnAfterGetRecord()
                begin
                    "Medical Scheme Header".CALCFIELDS("Medical Scheme Header"."Out-Patient Claims");
                    ExpenseBal:=0;
                    ExpenseBalline:=0;
                end;
            }

            trigger OnPreDataItem()
            begin
                CompanyInfo.RESET;
                CompanyInfo.CALCFIELDS(CompanyInfo.Picture);
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/MedicalExpenditureSummary.rdlc';
        }
    }

    var
        ExpenseBal: Decimal;
        MedScheme: Record "Missing Table 51511306";
        ExpenseBalline: Decimal;
        CompanyInfo: Record "Company Information";
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Medical_Cover_SelectionCaptionLbl: Label 'Medical Cover Selection';
        Employee_NameCaptionLbl: Label 'Employee Name';
        ExpenditureCaptionLbl: Label 'Expenditure';
        Outpatient_BalanceCaptionLbl: Label 'Outpatient Balance';
        In_Patient_ExpenditureCaptionLbl: Label 'In-Patient Expenditure';
        In_Patient_BalanceCaptionLbl: Label 'In-Patient Balance';
}
