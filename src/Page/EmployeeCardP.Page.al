page 69031 "Employee Card-P"
{
    Caption = 'Employee Card';
    DeleteAllowed = false;
    SourceTable = Employee;
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                field("No."; "No.")
                {

                    trigger OnAssistEdit()
                    begin
                        /*IF AssistEdit(xRec) THEN
                          CurrPage.UPDATE;*/ //commented by morris during upgrade
                    end;
                }
                field("Job Title"; "Job Title")
                {
                }
                field("First Name"; "First Name")
                {
                }
                field("Last Name"; "Last Name")
                {
                }
                field("Middle Name"; "Middle Name")
                {
                    Caption = 'Middle Name/Initials';
                }
                field(Initials; Initials)
                {
                }
                field(Address; Address)
                {
                }
                field("Address 2"; "Address 2")
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field(City; City)
                {
                    Editable = false;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field("Search Name"; "Search Name")
                {
                }
                field(Gender; Gender)
                {
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                }
                field(Rank; Rank)
                {
                }
                field("Employee Posting Group"; "Employee Posting Group")
                {
                }
                field("Posting Group"; "Posting Group")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Editable = true;
                }
                field("User ID"; "User ID")
                {
                }
                field("Department Name"; "Department Name")
                {
                    Editable = false;
                }
                field(Balance; Balance)
                {
                }
            }
            group(Control1000000025)
            {
                Caption = 'Payroll Details';
                field("Pays tax?"; "Pays tax?")
                {
                }
                field(Disabled; Disabled)
                {
                }
                field("Payroll Pay Mode"; "Payroll Pay Mode")
                {
                }
                field("Bank Account Number"; "Bank Account Number")
                {
                }
                field("Employee's Bank"; "Employee's Bank")
                {
                }
                field("Bank Name"; "Bank Name")
                {
                }
                field("Bank Branch"; "Bank Branch")
                {
                }
                field("Bank Branch Name"; "Bank Branch Name")
                {
                }
                field("P.I.N"; "P.I.N")
                {
                }
                field("N.H.I.F No"; "N.H.I.F No")
                {
                }
                field("Social Security No."; "Social Security No.")
                {
                    Caption = 'N.S.S.F No.';
                }
                field("ID Number"; "ID Number")
                {
                }
                field("Taxable Allowance"; "Taxable Allowance")
                {
                }
                field("Total Allowances"; "Total Allowances")
                {
                }
                field("Total Deductions"; "Total Deductions")
                {
                }
                field("Total Gratuity Amount"; "Total Gratuity Amount")
                {
                }
                field("Salary Scale"; "Salary Scale")
                {
                }
                field(Present; Present)
                {
                }
                field(Halt; Halt)
                {
                }
                field(Previous; Previous)
                {
                }
                field("Pay Period Filter"; "Pay Period Filter")
                {
                }
                field(Basic; Basic)
                {
                }
                field("Incremental Month"; "Incremental Month")
                {
                }
                field("Employee Type"; "Employee Type")
                {
                }
            }
            group(Control1902768601)
            {
                Caption = 'Communication';
                field(Extension; Extension)
                {
                }
                field("Mobile Phone No."; "Mobile Phone No.")
                {
                }
                field(Pager; Pager)
                {
                }
                field("Phone No.2"; "Phone No.")
                {
                }
                field("E-Mail"; "E-Mail")
                {
                }
                field("Company E-Mail"; "Company E-Mail")
                {
                }
                field("Send Payslip By E-mail?"; "Send Payslip By E-mail?")
                {
                }
                field("Alt. Address Code"; "Alt. Address Code")
                {
                }
                field("Alt. Address Start Date"; "Alt. Address Start Date")
                {
                }
                field("Alt. Address End Date"; "Alt. Address End Date")
                {
                }
            }
            group(Control1900121501)
            {
                Caption = 'Administration';
                field("Employment Date"; "Employment Date")
                {
                }
                field("Employement Terms"; "Employement Terms")
                {
                }
                field(Status; Status)
                {
                }
                field("Inactive Date"; "Inactive Date")
                {
                }
                field("Cause of Inactivity Code"; "Cause of Inactivity Code")
                {
                }
                field("Termination Date"; "Termination Date")
                {
                }
                field("Reason for termination Code"; "Grounds for Term. Code")
                {
                }
                field("Emplymt. Contract Code"; "Emplymt. Contract Code")
                {
                }
                field("Statistics Group Code"; "Statistics Group Code")
                {
                }
                field("Resource No."; "Resource No.")
                {
                }
                field("Research Center"; "Research Center")
                {
                }
            }
            group(Control1901160401)
            {
                Caption = 'Personal';
                field("Birth Date"; "Birth Date")
                {
                }
                field("Union Code"; "Union Code")
                {
                }
                field("Union Membership No."; "Union Membership No.")
                {
                }
                field("Job No"; "Job No")
                {
                }
                field("Job Task No"; "Job Task No")
                {
                }
            }
            group(Control31)
            {
                Caption = 'Leave Details';
                field("Leave Days B/F"; "Reimbursed Leave Days")
                {
                    Caption = 'Leave Days B/F';
                    Importance = Promoted;
                }
                field(HOD; HOD)
                {
                }
                field("Allocated Leave Days"; "Allocated Leave Days")
                {
                    Importance = Promoted;
                }
                field("Total (Leave Days)"; "Total (Leave Days)")
                {
                    Importance = Promoted;
                }
                field("Total Leave Taken"; "Total Leave Taken")
                {
                    Importance = Promoted;
                    Editable = false;
                }
                field("Leave Outstanding Bal"; "Leave Outstanding Bal")
                {
                }
                field("Leave Balance"; "Leave Balance")
                {
                    Importance = Promoted;
                    Enabled = false;
                }
                field("Acrued Leave Days"; "Acrued Leave Days")
                {
                    Importance = Promoted;
                }
                field("Cash per Leave Day"; "Cash per Leave Day")
                {
                    Importance = Promoted;
                }
                field("Cash - Leave Earned"; "Cash - Leave Earned")
                {
                    Importance = Promoted;
                }
                field("Leave Status"; "Leave Status")
                {
                    Importance = Promoted;
                }
                field("Leave Type Filter"; "Leave Type Filter")
                {
                    Importance = Promoted;
                }
                field("Leave Period Filter"; "Leave Period Filter")
                {
                    Importance = Promoted;
                }
                field("On Leave"; "On Leave")
                {
                }
            }
            group(Control1000000000)
            {
                Caption = 'Update Employee Details';
                field(overtimehrs; overtimehrs)
                {
                    Caption = 'Overtime 1.5';
                }
                field(overtimehrs2; overtimehrs2)
                {
                    Caption = 'Overtime 2.0';
                }
                field(lostdays2; lostdays2)
                {
                    Caption = 'Lost Days';
                }
                field(leavedays; leavedays)
                {
                    Caption = 'Leave Days';
                }
                field("insurance Relief2"; "insurance Relief2")
                {
                    Caption = 'Insurance Relief';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action19)
            {
                Caption = 'E&mployee';
                Image = Employee;
                action(Action81)
                {
                    RunObject = page "Human Resource Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Table Name" = const(Employee), "No." = field("No.");
                    Image = ViewComments;
                }
                action(Action184)
                {
                    RunObject = page "Default Dimensions";
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    RunPageLink = "Table ID" = const(5200), "No." = field("No.");
                    Image = Dimensions;
                }
                action(Action76)
                {
                    RunObject = page "Employee Picture";
                    Caption = '&Picture';
                    RunPageLink = "No." = field("No.");
                    Image = Picture;
                }
                action(Action75)
                {
                    RunObject = page "Alternative Address List";
                    Caption = '&Alternative Addresses';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Addresses;
                }
                action(Action83)
                {
                    RunObject = page "Employee Relatives";
                    Caption = '&Relatives';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Relatives;
                }
                action(Action84)
                {
                    RunObject = page "Misc. Article Information";
                    Caption = 'Mi&sc. Article Information';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Filed;
                }
                action(Action88)
                {
                    RunObject = page "Confidential Information";
                    Caption = '&Confidential Information';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Lock;
                }
                action(Action41)
                {
                    RunObject = page "Employee Qualifications";
                    Caption = 'Q&ualifications';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Certificate;
                }
                action(Action87)
                {
                    RunObject = page "Employee Absences";
                    Caption = 'A&bsences';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Absence;
                }
                separator(Action23)
                {
                }
                action(Action95)
                {
                    RunObject = page "Empl. Absences by Categories";
                    Caption = 'Absences by Ca&tegories';
                    RunPageLink = "No." = field("No."), "Employee No. Filter" = field("No.");
                    Image = AbsenceCategory;
                }
                action(Action70)
                {
                    RunObject = page "Misc. Articles Overview";
                    Caption = 'Misc. Articles &Overview';
                    Image = FiledOverview;
                }
                action(Action71)
                {
                    RunObject = page "Confidential Info. Overview";
                    Caption = 'Co&nfidential Info. Overview';
                    Image = ConfidentialOverview;
                }
                separator(Action61)
                {
                }
                action(Action62)
                {
                    Caption = 'Online Map';
                    Image = Map;

                    trigger OnAction()
                    begin
                        DisplayMap;
                    end;
                }
            }
        }
        area(Creation)
        {
            action(Action1000000048)
            {
                Ellipsis = true;
                Caption = 'Assign Default Earn/Ded';
                Promoted = true;
                PromotedIsBig = true;
                Image = Default;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    StdGenJnl: Record "Standard General Journal";
                begin
                    /*
                    PayPeriod.RESET;
                    PayPeriod.SETRANGE(PayPeriod.Closed,FALSE);
                    IF PayPeriod.FIND('-') THEN  BEGIN
                     Earnings.RESET;
                     Earnings.SETRANGE(Earnings."Applies to All",TRUE);
                     Earnings.SETRANGE(Earnings."Basic Salary Code",TRUE);
                    { IF Earnings.FIND('-') THEN BEGIN
                      REPEAT
                       AssMatrix.INIT;
                       AssMatrix."Employee No":="No.";
                       AssMatrix.Type:=AssMatrix.Type::Payment;
                       AssMatrix."Payroll Period":=PayPeriod."Starting Date";
                       AssMatrix."Department Code":="Global Dimension 1 Code";
                       AssMatrix.Code:=Earnings.Code;
                       AssMatrix.VALIDATE(Code);

                       SalaryPointer.RESET;

                       SalaryPointer.SETRANGE(SalaryPointer."Salary Pointer",Present);
                       IF SalaryPointer.FIND('-') THEN
                       BEGIN
                       AssMatrix.Amount:=SalaryPointer."Basic Pay";
                       AssMatrix.VALIDATE(Amount);
                       //MESSAGE('%1',SalaryPointer."Basic Pay");
                       END
                       ELSE
                       ERROR('Please select the present salary pointer for this employee');

                       AssMatrix.INSERT;
                      UNTIL Earnings.NEXT=0;
                      END;}



                     Earnings.RESET;
                     Earnings.SETRANGE(Earnings."Applies to All",TRUE);
                     Earnings.SETRANGE(Earnings."Basic Salary Code",FALSE);
                     IF Earnings.FIND('-') THEN BEGIN
                      REPEAT
                       AssMatrix.INIT;
                       AssMatrix."Employee No":="No.";
                       AssMatrix.Type:=AssMatrix.Type::Payment;
                       AssMatrix."Payroll Period":=PayPeriod."Starting Date";
                       AssMatrix."Department Code":="Global Dimension 1 Code";
                       AssMatrix.Code:=Earnings.Code;
                       AssMatrix.VALIDATE(Code);
                       IF NOT AssMatrix.GET(AssMatrix."Employee No",AssMatrix.Type,AssMatrix.Code,AssMatrix."Payroll Period") THEN
                       AssMatrix.INSERT;
                      UNTIL Earnings.NEXT=0;
                      END;







                      // Deducton
                     Ded.RESET;
                     Ded.SETRANGE("Applies to All",TRUE);

                     IF Ded.FIND('-') THEN BEGIN
                      REPEAT
                       AssMatrix.INIT;
                       AssMatrix."Employee No":="No.";
                       AssMatrix.Type:=AssMatrix.Type::Deduction;
                       AssMatrix."Payroll Period":=PayPeriod."Starting Date";
                       AssMatrix."Department Code":="Global Dimension 1 Code";
                       AssMatrix.Code:=Ded.Code;
                       AssMatrix.VALIDATE(Code);
                       IF NOT AssMatrix.GET(AssMatrix."Employee No",AssMatrix.Type,AssMatrix.Code,AssMatrix."Payroll Period") THEN
                       AssMatrix.INSERT;
                      UNTIL Ded.NEXT=0;
                      END;

                    END;
                    */
                    IF CONFIRM(Text000,FALSE) THEN
                     PayrollRun.DefaultAssignment(Rec);
                end;
            }
            action(Action1000000002)
            {
                RunObject = page "Payments & Deductions";
                Ellipsis = true;
                Caption = 'Assign Earnings';
                RunPageLink = "Employee No" = field("No."), Type = const(Payment), Closed = const(false);
                Promoted = true;
                PromotedIsBig = true;
                Image = Payment;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    StdGenJnl: Record "Standard General Journal";
                begin
                end;
            }
            action(Action1000000047)
            {
                RunObject = page "Payments & Deductions";
                Ellipsis = true;
                Caption = 'Assign Deductions';
                RunPageLink = "Employee No" = field("No."), Type = const(Deduction), Closed = const(false);
                Promoted = true;
                PromotedIsBig = true;
                Image = Cost;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    StdGenJnl: Record "Standard General Journal";
                begin
                    //IM.GenerateAcquisitionJournal(Rec);
                end;
            }
            action("Assign Gratuity")
            {
                Caption = 'Assign Gratuity';
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    PayPeriod.RESET;
                    PayPeriod.SETRANGE(PayPeriod.Closed,FALSE);
                    IF PayPeriod.FIND('-') THEN
                     CurrentMonth:=PayPeriod."Starting Date";
                       EmployeeRec.SETRANGE("No.","No.");
                       EmployeeRec.SETRANGE("Pay Period Filter",CurrentMonth);

                     REPORT.RUN(69050,TRUE,FALSE,EmployeeRec);
                end;
            }
            action(Action59)
            {
                Ellipsis = true;
                Caption = 'Generate P9';
                Promoted = true;
                PromotedIsBig = true;
                Image = Report;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    StdGenJnl: Record "Standard General Journal";
                begin
                    //IM.GenerateAcquisitionJournal(Rec);


                     REPORT.RUN(69019,TRUE,FALSE,Employee);
                end;
            }
            action(Action1000000044)
            {
                Ellipsis = true;
                Caption = '&Generate Payslip';
                Promoted = true;
                PromotedIsBig = true;
                Image = Report;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    StdGenJnl: Record "Standard General Journal";
                begin
                    //IM.GenerateAcquisitionJournal(Rec);

                    PayPeriod.RESET;
                    PayPeriod.SETRANGE(PayPeriod.Closed,FALSE);
                    IF PayPeriod.FIND('-') THEN
                     CurrentMonth:=PayPeriod."Starting Date";
                       Employee.SETRANGE(Employee."No.","No.");
                       Employee.SETRANGE(Employee."Pay Period Filter",CurrentMonth);

                        //REPORT.RUN(50053,TRUE,FALSE,Employee);
                       // REPORT.RUN(69045,TRUE,FALSE,Employee);
                     REPORT.RUN(89028,TRUE,FALSE,Employee);
                end;
            }
            action(Action53)
            {
                Ellipsis = true;
                Caption = '&Employee Statement';
                Promoted = true;
                PromotedIsBig = true;
                Image = Report;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    StdGenJnl: Record "Standard General Journal";
                begin
                    EmployeeRec.SETRANGE(EmployeeRec."No.","No.");
                    REPORT.RUN(57016,TRUE,FALSE,EmployeeRec);
                end;
            }
            separator(Action1000000046)
            {
            }
            action(Action1000000045)
            {
                Ellipsis = true;
                Caption = '&Run Emp Payroll';
                Promoted = true;
                PromotedIsBig = true;
                Image = Calculate;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    StdGenJnl: Record "Standard General Journal";
                begin
                    //IM.GenerateRedemptionJournal(Rec);

                    PayPeriod.RESET;
                    PayPeriod.SETRANGE(PayPeriod.Closed,FALSE);
                    IF PayPeriod.FIND('-') THEN
                     CurrentMonth:=PayPeriod."Starting Date";
                       Employee.SETRANGE(Employee."No.","No.");
                       Employee.SETRANGE(Employee."Pay Period Filter",CurrentMonth);

                     REPORT.RUN(69004,TRUE,FALSE,Employee);
                end;
            }
            action("Update1.5")
            {
                Caption = 'Update 1.5';

                trigger OnAction()
                begin

                    //--------------if values are empty------------
                    IF overtimehrs2=0 THEN BEGIN
                     //overtimehrs2:="Overtime2.0";
                    END;

                    //end of if values are empty---------------------




                    assm.SETFILTER(assm."Employee No","No.");
                    assm.SETFILTER(assm.Closed,'No');
                    assm.SETFILTER(assm.Code,'E001');

                    IF assm.FINDSET THEN BEGIN
                    REPEAT
                    i+=1;
                    UNTIL assm.NEXT=0;
                    END;
                    //MESSAGE('Basic: %1',assm.Amount);
                    OT:=(assm.Amount/22)/8*1.5*overtimehrs;
                    BA:=assm.Amount;


                    //---------------------------------------------------------------------Overtime DAYS 1.5 --------------------------
                    assm.RESET;
                    assm.SETFILTER(assm."Employee No","No.");
                    assm.SETFILTER(assm.Closed,'No');
                    assm.SETFILTER(assm.Code,'E007');

                    IF assm.FINDSET THEN BEGIN
                    REPEAT
                    i+=1;
                    UNTIL assm.NEXT=0;
                    END;

                    IF NOT (assm.FINDSET) THEN BEGIN
                    assm."Employee No":="No.";
                    assm.Type:=0;
                    assm.Code:='E007';
                    assm.Description:='Overtime(1.5)';
                    assm.Amount:=0;
                    assm.INSERT;
                    END;

                    //MESSAGE('Existing Overtime 1.5: %1',assm.Amount);
                    assm.Amount:=OT;
                    assm."Hours 1.5":=overtimehrs;
                    assm.MODIFY;
                    //MESSAGE('Leave Pay: %1',assm.Amount);
                    //MESSAGE('Updated as:\Basic Pay: %1\Overtime 1.5: %2',BA,OT);
                     //}
                end;
            }
            action("Update2.0")
            {
                Caption = 'Update 2.0';

                trigger OnAction()
                begin

                    //--------------if values are empty------------

                    //end of if values are empty---------------------




                    assm.SETFILTER(assm."Employee No","No.");
                    assm.SETFILTER(assm.Closed,'No');
                    assm.SETFILTER(assm.Code,'E001');

                    IF assm.FINDSET THEN BEGIN
                    REPEAT
                    i+=1;
                    UNTIL assm.NEXT=0;
                    END;
                    //MESSAGE('Basic: %1',assm.Amount);
                    OT2:=(assm.Amount/22)/8*2*overtimehrs2;
                    BA:=assm.Amount;


                    //---------------------------------------------------------------------Overtime DAYS 2.0 --------------------------
                    assm.RESET;
                    assm.SETFILTER(assm."Employee No","No.");
                    assm.SETFILTER(assm.Closed,'No');
                    assm.SETFILTER(assm.Code,'E009');

                    IF assm.FINDSET THEN BEGIN
                    REPEAT
                    i+=1;
                    UNTIL assm.NEXT=0;
                    END;

                    IF NOT (assm.FINDSET) THEN BEGIN
                    assm."Employee No":="No.";
                    assm.Type:=0;
                    assm.Code:='E009';
                    assm.Description:='Overtime(2.0)';
                    assm.Amount:=0;
                    assm.INSERT;
                    END;

                    //MESSAGE('Existing Overtime 2.0: %1',assm.Amount);
                    assm.Amount:=OT2;
                    assm."Hours 2.0":=overtimehrs2;
                    assm.MODIFY;


                    //MESSAGE('Leave Pay: %1',assm.Amount);
                    //MESSAGE('Updated as:\Basic Pay: %1\Overtime 2.0: %2: %5',BA,OT2);
                     //}
                end;
            }
            action(UpdateLeave)
            {
                Caption = 'Update Leave';

                trigger OnAction()
                begin





                    assm.SETFILTER(assm."Employee No","No.");
                    assm.SETFILTER(assm.Closed,'No');
                    assm.SETFILTER(assm.Code,'E001');

                    IF assm.FINDSET THEN BEGIN
                    REPEAT
                    i+=1;
                    UNTIL assm.NEXT=0;
                    END;
                    //MESSAGE('Basic: %1',assm.Amount);
                    LE:=(assm.Amount/22)*leavedays;
                    BA:=assm.Amount;


                    //-----------------------------------------------------------------Leave Days-----------------------------------
                    assm.RESET;
                    assm.SETFILTER(assm."Employee No","No.");
                    assm.SETFILTER(assm.Closed,'No');
                    assm.SETFILTER(assm.Code,'E008');

                    IF assm.FINDSET THEN BEGIN
                    REPEAT
                    i+=1;
                    UNTIL assm.NEXT=0;
                    END;

                    IF NOT (assm.FINDSET) THEN BEGIN
                    assm."Employee No":="No.";
                    assm.Type:=0;
                    assm.Code:='E008';
                    assm.Description:='Leave Pay';
                    assm.Amount:=0;
                    assm.INSERT;
                    END;


                    //MESSAGE('Existing Leave Pay: %1',assm.Amount);
                    assm.Amount:=LE;
                    assm."Leave Days":=leavedays;
                    assm.MODIFY;


                    //MESSAGE('Leave Pay: %1',assm.Amount);
                    //MESSAGE('Updated as:\Basic Pay: %1\Leave Pay: %2',BA,LE);
                     //}
                end;
            }
            action(UpdateLostDays)
            {
                Caption = 'Update Lost Days';

                trigger OnAction()
                begin





                    assm.SETFILTER(assm."Employee No","No.");
                    assm.SETFILTER(assm.Closed,'No');
                    assm.SETFILTER(assm.Code,'E001');

                    IF assm.FINDSET THEN BEGIN
                    REPEAT
                    i+=1;
                    UNTIL assm.NEXT=0;
                    END;
                    //MESSAGE('Basic: %1',assm.Amount);
                    LD:=-(assm.Amount/22)*lostdays2;
                    BA:=assm.Amount;

                    //---------------------------------------------------------------------Lost Days --------------------------
                    assm.RESET;
                    assm.SETFILTER(assm."Employee No","No.");
                    assm.SETFILTER(assm.Closed,'No');
                    assm.SETFILTER(assm.Code,'E014');

                    IF assm.FINDSET THEN BEGIN
                    REPEAT
                    i+=1;
                    UNTIL assm.NEXT=0;
                    END;

                    IF NOT (assm.FINDSET) THEN BEGIN
                    assm."Employee No":="No.";
                    assm.Type:=0;
                    assm.Code:='E014';
                    assm.Description:='Lost Days';
                    assm.Amount:=0;
                    assm.INSERT;
                    END;

                    //MESSAGE('Existing Overtime 2.0: %1',assm.Amount);
                    assm.Amount:=LD;
                    assm.Lostdays:=lostdays2;
                    assm.MODIFY;


                    //MESSAGE('Leave Pay: %1',assm.Amount);
                    MESSAGE('Updated as:\Basic Pay: %1\Lost Days: %2',BA,LD);
                     //}
                end;
            }
            action(UpdateInsurance)
            {
                Caption = 'Update Insurance';

                trigger OnAction()
                begin





                    //MESSAGE('Basic: %1',assm.Amount);
                     "insurance Reliefcalc":=0.15*"insurance Relief2";

                    //---------------------------------------------------------------------Insurance Premium --------------------------
                    assm.RESET;
                    assm.SETFILTER(assm."Employee No","No.");
                    assm.SETFILTER(assm.Closed,'No');
                    assm.SETFILTER(assm.Code,'E016');

                    IF assm.FINDSET THEN BEGIN
                    REPEAT
                    i+=1;
                    UNTIL assm.NEXT=0;
                    END;

                    IF NOT (assm.FINDSET) THEN BEGIN
                    assm."Employee No":="No.";
                    assm.Type:=0;
                    assm.Code:='E016';
                    assm.Description:='Insurance Relief';
                    assm.Amount:=0;
                    assm.INSERT;
                    END;

                    //MESSAGE('Existing Overtime 2.0: %1',assm.Amount);
                    assm.Amount:="insurance Reliefcalc";

                    assm.MODIFY;


                    //MESSAGE('Leave Pay: %1',assm.Amount);
                    MESSAGE('Updated as:\Insurance Premium: %1\Insurance Relief: %2',"insurance Relief2","insurance Reliefcalc");
                     //}
                end;
            }
        }
    }

    var
        MapPointVisible: Boolean;
        PayPeriod: Record "Payroll PeriodX";
        CurrentMonth: Date;
        UserSetup: Record "User Setup";
        AssMatrix2: Record "Assignment Matrix-X";
        AssMatrix3: Record "Assignment Matrix-X";
        Mail: Codeunit Mail;
        Employee: Record Employee;
        GetGroup: Codeunit Payroll1;
        GroupCode: Code[20];
        CUser: Code[20];
        Earnings: Record EarningsX;
        Ded: Record DeductionsX;
        AssMatrix: Record "Assignment Matrix-X";
        SalaryPointer: Record "Salary Pointers";
        assm: Record "Assignment Matrix-X";
        i: Integer;
        OT: Decimal;
        LE: Decimal;
        BA: Decimal;
        overtimehrs: Integer;
        leavedays: Integer;
        OT2: Decimal;
        overtimehrs2: Integer;
        payperiod2: Date;
        sals: Record "Assignment Matrix-X";
        empp: Record Employee;
        someform: Page "Employee Card-P";
        text: Text[250];
        lostdays2: Integer;
        LD: Decimal;
        "insurance Relief2": Decimal;
        "insurance Reliefcalc": Decimal;
        PayrollRun: Report "Payroll Run";
        Text000: Label 'Are you sure you want to assign default earnings & deductions?';
        EmployeeRec: Record Employee;

    trigger OnInit()
    begin
        MapPointVisible := TRUE;
    end;

    trigger OnOpenPage()
    var
        MapMgt: Codeunit "Online Map Management";
    begin
        IF NOT MapMgt.TestSetup THEN
          MapPointVisible := FALSE;

         UserSetup.GET(USERID);

        IF UserSetup."Payroll View"=FALSE THEN

        ERROR('You do not have sufficient rights to view payroll!Please contact system administrator.');
    end;

    trigger OnAfterGetRecord()
    begin


        SETRANGE("No.");

        /*
         IF "Terminal Dues Paid?"=TRUE THEN
         CurrPage."Terminal Dues Paid?".Enabled(FALSE)
         ELSE
          CurrPage."Terminal Dues Paid?".ENABLED(TRUE);
        */
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Pays tax?":=TRUE;
    end;
}
