report 69134 "Medical Expenditure -Inpatient"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Table51511306; Table51511306)
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Employee No", "Cover Selected", "Policy Start Date";
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY,0,4))
            {
            }
            column(USERID; USERID)
            {
            }
            column(Claim_Line1__GETFILTERS; "Claim Line".GETFILTERS)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(Medical_Scheme_Header1__Entitlement__Inpatient_; "Entitlement -Inpatient")
            {
            }
            column(Medical_Scheme_Header1__In_Patient_Claims_; "In-Patient Claims")
            {
            }
            column(Entitlement__Inpatient___In_Patient_Claims_; "Entitlement -Inpatient"-"In-Patient Claims")
            {
            }
            column(Medical_Scheme_Header1__Employee_Name_; "Employee Name")
            {
            }
            column(CompanyInfo_Picture; CompanyInfo.Picture)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Medical_EntitlementCaption; Medical_EntitlementCaptionLbl)
            {
            }
            column(Expenditure_to_DateCaption; Expenditure_to_DateCaptionLbl)
            {
            }
            column(Employee_Medical_Expenditure_In_PatientCaption; Employee_Medical_Expenditure_In_PatientCaptionLbl)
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
            dataitem(Table51511322; Table51511322)
            {
                DataItemTableView = sorting("Claim No", "Line No") where("Claim Type" = const("In Patient"));
                RequestFilterFields = "Claim Type";
                DataItemLink = "Employee No" = field("Employee No"), "Policy Start Date" = field("Policy Start Date");
                column(Claim_Line1__Claim_No_; "Claim No")
                {
                }
                column(Claim_Line1__Patient_Name_; "Patient Name")
                {
                }
                column(Claim_Line1__Hospital_Specialist_; "Hospital/Specialist")
                {
                }
                column(Claim_Line1__Invoice_Number_; "Invoice Number")
                {
                }
                column(Claim_Line1_Amount; Amount)
                {
                }
                column(Claim_Line1__Visit_Date_; "Visit Date")
                {
                }
                column(Claim_Line1__Claim_Line1__Relationship; "Claim Line".Relationship)
                {
                }
                column(ExpenseBal; ExpenseBal)
                {
                }
                column(Claim_Line1_Amount_Control1000000013; Amount)
                {
                }
                column(Claim_Line1__Claim_No_Caption; FIELDCAPTION("Claim No"))
                {
                }
                column(Claim_Line1__Visit_Date_Caption; FIELDCAPTION("Visit Date"))
                {
                }
                column(Claim_Line1__Patient_Name_Caption; FIELDCAPTION("Patient Name"))
                {
                }
                column(Claim_Line1__Claim_Line1__RelationshipCaption; FIELDCAPTION(Relationship))
                {
                }
                column(Hospital_ClinicCaption; Hospital_ClinicCaptionLbl)
                {
                }
                column(Invoice_Receipt_NumberCaption; Invoice_Receipt_NumberCaptionLbl)
                {
                }
                column(ExpensesCaption; ExpensesCaptionLbl)
                {
                }
                column(BalanceCaption; BalanceCaptionLbl)
                {
                }
                column(Claim_Line1_Line_No; "Line No")
                {
                }
                column(Claim_Line1_Employee_No; "Employee No")
                {
                }
                column(Claim_Line1_Policy_Start_Date; "Policy Start Date")
                {
                }

                trigger OnAfterGetRecord()
                begin

                      MedScheme.RESET;
                      MedScheme.SETRANGE(MedScheme."Employee No","Claim Line"."Employee No");
                      IF MedScheme.FIND('+') THEN
                      MedScheme.CALCFIELDS(MedScheme."In-Patient Claims");
                      ExpenseBalline:=ExpenseBalline+"Claim Line".Amount;
                    // MESSAGE('the balance now is %1',ExpenseBal );
                      ExpenseBal:="Medical Scheme Header"."Entitlement -Inpatient"-ExpenseBalline;
                end;
            }

            trigger OnPreDataItem()
            begin
                CompanyInfo.RESET;
                CompanyInfo.CALCFIELDS(CompanyInfo.Picture);
            end;

            trigger OnAfterGetRecord()
            begin
                "Medical Scheme Header".CALCFIELDS("Medical Scheme Header"."In-Patient Claims");
                         ExpenseBalline:=0;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/MedicalExpenditureInpatient.rdlc';
        }
    }

    var
        ExpenseBal: Decimal;
        MedScheme: Record "Missing Table 51511306";
        ExpenseBalline: Decimal;
        CompanyInfo: Record "Company Information";
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Medical_EntitlementCaptionLbl: Label 'Medical Entitlement';
        Expenditure_to_DateCaptionLbl: Label 'Expenditure to Date';
        Employee_Medical_Expenditure_In_PatientCaptionLbl: Label 'Employee Medical Expenditure In-Patient';
        Hospital_ClinicCaptionLbl: Label 'Hospital/Clinic';
        Invoice_Receipt_NumberCaptionLbl: Label 'Invoice/Receipt Number';
        ExpensesCaptionLbl: Label 'Expenses';
        BalanceCaptionLbl: Label 'Balance';
}
