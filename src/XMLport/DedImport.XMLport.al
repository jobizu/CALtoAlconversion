xmlport 69055 "Ded Import"
{
    Direction = Import;
    DefaultFieldsValidation = false;
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Assignment Matrix-X"; "Assignment Matrix-X")
            {
                XmlName = 'AssignMat';
                SourceTableView = where(Type = const(1));
                AutoSave = false;
                AutoUpdate = false;
                AutoReplace = false;
                fieldelement(EmpNo; "Assignment Matrix-X"."Employee No")
                {
                }
                fieldelement(PayPeriod; "Assignment Matrix-X"."Payroll Period")
                {
                }
                fieldelement(DedCode; "Assignment Matrix-X".Code)
                {
                }
                fieldelement(amt; "Assignment Matrix-X".Amount)
                {
                }

                trigger OnBeforeInsertRecord()
                begin
                    "Assignment Matrix-X".Type:="Assignment Matrix-X".Type::Deduction;
                    //MESSAGE('%1',"Assignment Matrix-X"."Employee No");
                    //MESSAGE('%1',"Assignment Matrix-X"."Payroll Period");
                    //"Assignment Matrix-X".VALIDATE(Code);
                    // MESSAGE('%1',"Assignment Matrix-X".Code);
                    //"Assignment Matrix-X".Amount:=amt;


                    "Assignment Matrix-X".VALIDATE(Amount);
                    // MESSAGE('%1',amt);
                    //"Assignment Matrix-X".VALIDATE(Amount);
                end;

                trigger OnAfterInsertRecord()
                begin

                    Emp.GET("Assignment Matrix-X"."Employee No");
                    IF Emp.Status=Emp.Status::Terminated THEN
                    currXMLport.SKIP;
                    "Assignment Matrix-X".VALIDATE("Employee No");
                    "Assignment Matrix-X".VALIDATE("Payroll Period");
                    //"Assignment Matrix-X".Amount:=amt;

                    //MESSAGE('%1',"Assignment Matrix-X".Amount);
                    //MESSAGE('%1',"Assignment Matrix-X".Code);
                    "Assignment Matrix-X".VALIDATE(Amount);
                    Amnt:="Assignment Matrix-X".Amount;
                    "Assignment Matrix-X".VALIDATE(Code);
                     "Assignment Matrix-X".Amount:=Amnt;
                    //MESSAGE('%1',"Assignment Matrix-X".Amount);


                    Deductions.GET("Assignment Matrix-X".Code);
                    "Assignment Matrix-X".Description:=Deductions.Description;


                    IF AssignMatrix.GET("Assignment Matrix-X"."Employee No","Assignment Matrix-X".Type::Deduction
                    ,"Assignment Matrix-X".Code,"Assignment Matrix-X"."Payroll Period")=TRUE THEN BEGIN

                    IF "Assignment Matrix-X".Amount=0 THEN
                    "Assignment Matrix-X".DELETE ELSE BEGIN
                    AssignMatrix.Description:=Deductions.Description;
                    AssignMatrix.Amount:="Assignment Matrix-X".Amount;
                    AssignMatrix.MODIFY;



                     IF Deductions."Balance Type"=Deductions."Balance Type"::Decreasing THEN BEGIN
                     //AssignMatrix.Amount:=-amt;
                     //"Assignment Matrix-X".VALIDATE(Amount);
                     //AssignMatrix."Opening Balance":=amt;
                     IF AssignMatrix."Opening Balance">0 THEN
                     AssignMatrix."Closing Balance":=AssignMatrix."Opening Balance"+"Assignment Matrix-X".Amount
                     ELSE
                     AssignMatrix."Closing Balance":=0;
                     AssignMatrix.MODIFY;
                     END;

                     IF Deductions."Balance Type"=Deductions."Balance Type"::Increasing THEN BEGIN
                     //AssignMatrix.Amount:=-amt;
                     //"Assignment Matrix-X".VALIDATE(Amount);
                     //AssignMatrix."Opening Balance":=amt;
                     IF AssignMatrix."Opening Balance">0 THEN
                     AssignMatrix."Closing Balance":=AssignMatrix."Opening Balance"-"Assignment Matrix-X".Amount
                     ELSE
                     AssignMatrix."Closing Balance":=0;
                     AssignMatrix.MODIFY;
                     END;


                    AssignMatrix.MODIFY;
                    END;

                    END ELSE BEGIN
                    //"Assignment Matrix-X".MODIFY;

                    /*

                    "Assignment Matrix-X"."Employee No":="Assignment Matrix-X"."Employee No";
                    "Assignment Matrix-X".VALIDATE("Employee No");
                    "Assignment Matrix-X"."Payroll Period":="Assignment Matrix-X"."Payroll Period";
                    "Assignment Matrix-X".VALIDATE("Payroll Period");
                    "Assignment Matrix-X".Type:="Assignment Matrix-X".Type::Deduction;
                    "Assignment Matrix-X".Code:="Assignment Matrix-X".Code;

                    "Assignment Matrix-X".VALIDATE(Code);
                    //"Assignment Matrix-X".Amount:=amt;
                    "Assignment Matrix-X".VALIDATE(Amount);

                    */
                    //"Assignment Matrix-X".INSERT;

                    /*
                     "Assignment Matrix-X".VALIDATE("Employee No");
                     "Assignment Matrix-X".VALIDATE("Payroll Period");

                    "Assignment Matrix-X".Type:="Assignment Matrix-X".Type::Deduction;

                    "Assignment Matrix-X".VALIDATE(Code);
                    "Assignment Matrix-X".Amount:=amt;
                    "Assignment Matrix-X".VALIDATE(Amount);
                    */
                     "Assignment Matrix-X".INSERT;

                    END;
                end;
            }
        }
    }

    var
        AssignMatrix: Record "Assignment Matrix-X";
        AssignMatrix2: Record "Assignment Matrix-X";
        HRSetup: Record "Human Resources Setup";
        amt: Decimal;
        Deductions: Record DeductionsX;
        Emp: Record Employee;
        Amnt: Decimal;
}
