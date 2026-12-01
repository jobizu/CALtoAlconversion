table 90001 "For Master Roll"
{

    fields
    {
        field(10; "Employee Code"; Code[20])
        {
        }
        field(20; "Employee Name"; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee.Initials where("No." = field("Employee Code")));
        }
        field(30; "Gross Pay"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), "Tax Relief" = filter(false), Type = filter(Payment), "Payroll Period" = field(PeriodFilter), "Non-Cash Benefit" = filter(false)));
        }
        field(40; PAYE; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Paye = filter(true), "Payroll Period" = field(PeriodFilter)));
        }
        field(50; NHIF; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = filter('D002'), "Payroll Period" = field(PeriodFilter)));
        }
        field(60; NSSF; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('D003'), "Payroll Period" = field(PeriodFilter)));
        }
        field(70; PeriodFilter; Date)
        {
            FieldClass = FlowFilter;
            TableRelation = "Payroll PeriodX"."Starting Date";

            trigger OnValidate()
            begin
                //MESSAGE('%1',PeriodFilter);
                MESSAGE('%1',PeriodFilter);
            end;

            trigger OnLookup()
            begin
                //MESSAGE('%1',PeriodFilter);
            end;
        }
        field(80; Department; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Default Dimension"."Dimension Value Code" where("No." = field("Employee Code"), "Table ID" = const(5200), "Dimension Code" = const('DEPARTMENT')));
        }
        field(90; "Total Deduction"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where(Type = filter(Deduction), "Employee No" = field("Employee Code"), "Payroll Period" = field(PeriodFilter)));
        }
        field(91; "Net Pay"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), "Tax Relief" = filter(false), "Payroll Period" = field(PeriodFilter), "Non-Cash Benefit" = filter(false)));
        }
        field(100; "Cimbria Investment Group"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('D004'), "Payroll Period" = field(PeriodFilter)));
        }
        field(110; "Co-op Share Contribution"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('D005'), "Payroll Period" = field(PeriodFilter)));
        }
        field(120; Pinnacle; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('D006'), "Payroll Period" = field(PeriodFilter)));
        }
        field(130; "Taqwa Contribution"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('D007'), "Payroll Period" = field(PeriodFilter)));
        }
        field(140; Welfare; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('D008'), "Payroll Period" = field(PeriodFilter)));
        }
        field(150; "X-Mas"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('D009'), "Payroll Period" = field(PeriodFilter)));
        }
        field(160; "Emergency Co-op Loan"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = filter('D010' | 'D021'), "Payroll Period" = field(PeriodFilter)));
        }
        field(170; "Normal Co-op Loan"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = filter('D022' | 'D011'), "Payroll Period" = field(PeriodFilter)));
        }
        field(180; "School Fees Co-op Loan"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = filter('D012' | 'D023'), "Payroll Period" = field(PeriodFilter)));
        }
        field(190; "Subsidiary Loan"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = filter('D013' | 'D024'), "Payroll Period" = field(PeriodFilter)));
        }
        field(200; Pension; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('D014'), "Payroll Period" = field(PeriodFilter)));
        }
        field(210; "Co-op Share Registration"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('D015'), "Payroll Period" = field(PeriodFilter)));
        }
        field(220; "Salary Advance"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('D016'), "Payroll Period" = field(PeriodFilter)));
        }
        field(230; "Staff Debts"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('D017'), "Payroll Period" = field(PeriodFilter)));
        }
        field(240; "Motor Vehicle1"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('D018'), "Payroll Period" = field(PeriodFilter)));
        }
        field(250; "Instant Loan"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = filter('D019' | 'D025'), "Payroll Period" = field(PeriodFilter)));
        }
        field(260; "Medical Insurance Deduction"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('D020'), "Payroll Period" = field(PeriodFilter)));
        }
        field(320; HELB; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('D026'), "Payroll Period" = field(PeriodFilter)));
        }
        field(330; "Motor Vehicle"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('D027'), "Payroll Period" = field(PeriodFilter)));
        }
        field(340; "Loan guarantee"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('D028'), "Payroll Period" = field(PeriodFilter)));
        }
        field(350; "All Loans"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = filter('D022' | 'D011' | 'D010' | 'D021' | 'D012' | 'D023' | 'D013' | 'D024' | 'D019' | 'D025'), "Payroll Period" = field(PeriodFilter)));
        }
        field(351; "Bal bf"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Assignment Matrix-X"."Opening Balance" where("Employee No" = field("Employee Code"), "Payroll Period" = field(PeriodFilter), Code = field("Loan Code")));
        }
        field(352; "Bal Cf"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X"."Closing Balance" where("Employee No" = field("Employee Code"), "Payroll Period" = field(PeriodFilter), Code = field("Loan Code")));
        }
        field(353; "Loan Code"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = DeductionsX.Code where("Loan?" = const(true));
        }
        field(355; AddLoan; Decimal)
        {
        }
        field(356; LoanID; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Assignment Matrix-X"."Loan Product Type" where("Payroll Period" = field(PeriodFilter), Code = field("Loan Code")));
        }
        field(358; Interests; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Type = filter(Deduction), "Payroll Period" = field(PeriodFilter), Interest = filter(true), "Loan Product Type" = field(LoanID)));
        }
        field(359; BdDates; Date)
        {
        }
        field(360; BdInterest; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Assignment Matrix-X".Amount where(Interest = filter(true), "Employee No" = field("Employee Code"), "Payroll Period" = field(PeriodFilter), MainLoanCode = field("Loan Code")));
        }
        field(3662; "Benevolence Insurance"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('D029'), "Payroll Period" = field(PeriodFilter)));
        }
        field(3663; "1.5"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X"."Hours 1.5" where("Employee No" = field("Employee Code"), "Payroll Period" = field(PeriodFilter)));
        }
        field(3664; "2.0"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X"."Hours 2.0" where("Employee No" = field("Employee Code"), "Payroll Period" = field(PeriodFilter)));
        }
        field(3665; leave; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X"."Leave Days" where("Employee No" = field("Employee Code"), "Payroll Period" = field(PeriodFilter)));
        }
        field(3666; "1.5 Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('E007'), "Payroll Period" = field(PeriodFilter)));
        }
        field(3667; "2.0 Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('E009'), "Payroll Period" = field(PeriodFilter)));
        }
        field(3668; "Leave Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee Code"), Code = const('E013'), "Payroll Period" = field(PeriodFilter)));
        }
    }
    keys
    {
        key(Key1; "Employee Code")
        {
            Clustered = true;
        }
    }

    var
        TBL: Record "For Master Roll";

    trigger OnInsert()
    begin
        TBL.CALCFIELDS(TBL."Gross Pay",TBL.PAYE,TBL.NHIF,TBL.NSSF,TBL."Total Deduction");
    end;
}
