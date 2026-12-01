report 69054 "Update Payroll Dimensions"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Assignment Matrix-X"; "Assignment Matrix-X")
        {
            DataItemTableView = sorting("Employee No", Type, Code, "Payroll Period", "Reference No");
            RequestFilterFields = "Payroll Period", "Employee No";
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
            column(Assignment_Matrix_X__Employee_No_; "Employee No")
            {
            }
            column(Assignment_Matrix_X__Employee_No__Control1000000011; "Employee No")
            {
            }
            column(Assignment_Matrix_X_Code; Code)
            {
            }
            column(Assignment_Matrix_X__Payroll_Period_; "Payroll Period")
            {
            }
            column(Assignment_Matrix_X_Amount; Amount)
            {
            }
            column(Assignment_Matrix_X_Type; Type)
            {
            }
            column(Assignment_Matrix_XCaption; Assignment_Matrix_XCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Assignment_Matrix_X__Employee_No__Control1000000011Caption; FIELDCAPTION("Employee No"))
            {
            }
            column(Control1000000015Caption; Control1000000015CaptionLbl)
            {
            }
            column(Assignment_Matrix_X__Employee_No_Caption; FIELDCAPTION("Employee No"))
            {
            }
            column(Assignment_Matrix_X_Reference_No; "Reference No")
            {
            }

            trigger OnPreDataItem()
            begin
                LastFieldNo := FIELDNO("Employee No");
            end;

            trigger OnAfterGetRecord()
            begin
                  //IF Emp.GET("Assignment Matrix-X"."Employee No") THEN BEGIN


                //"Assignment Matrix-X".VALIDATE("Assignment Matrix-X"."Employee No");
                //"Assignment Matrix-X".VALIDATE("Assignment Matrix-X"."Payroll Period");
                 // END;

                IF Empl.GET("Assignment Matrix-X"."Employee No") THEN BEGIN
                      Empl.CALCFIELDS(Branch,Paypoint,"Staffing Group",Department);

                      "Assignment Matrix-X"."Posting Group Filter":=Empl."Posting Group";
                      "Assignment Matrix-X"."Profit Centre":=Empl."Global Dimension 2 Code";
                      "Assignment Matrix-X".Branch:=Empl.Branch;
                      "Assignment Matrix-X"."Department Code":=Empl.Department;
                      "Assignment Matrix-X"."Salary Pointer":=Empl."Salary Scale";
                      "Assignment Matrix-X"."Pay Point":=Empl.Paypoint;
                      "Assignment Matrix-X"."Staffing Group":=Empl."Staffing Group";

                      "Assignment Matrix-X".MODIFY;
                  END;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/UpdatePayrollDimensions.rdlc';
        }
    }

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        Emp: Record Employee;
        Empl: Record Employee;
        Assignment_Matrix_XCaptionLbl: Label 'Assignment Matrix-X';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Control1000000015CaptionLbl: Label 'Label1000000015';
}
