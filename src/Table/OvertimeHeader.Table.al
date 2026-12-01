table 69126 "Overtime Header"
{

    fields
    {
        field(1; "EMp No."; Code[10])
        {
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin

                IF "Application Code" <> xRec."Application Code" THEN BEGIN
                  hrsetup.GET;
                  NoSeriesMgt.TestManual(hrsetup."Overtime Req Nos.");
                  "No. series" := '';
                END;


                IF "EMp No."='' THEN Name:='';

                employee.RESET;
                IF employee.GET("EMp No.") THEN BEGIN
                Name:=employee."First Name"+' '+employee."Middle Name"+' '+employee."Last Name";
                "Responsibility Center":=employee."Job Title";
                "Dim Code 1":=employee."Global Dimension 1 Code";
                "Dim Code 2":=employee."Global Dimension 2 Code";
                //MODIFY
                END

                /*employee.SETRANGE(employee."No.",OT."EMp No.");
                IF employee.FIND('-') THEN BEGIN
                OT.Name:=employee."First Name"+' '+employee."Middle Name"+' '+employee."Last Name";
                OT.MODIFY
                END*/
            end;
        }
        field(2; Name; Text[50])
        {
        }
        field(3; "Convert to pay"; Boolean)
        {
        }
        field(4; "Convert to Leave"; Boolean)
        {
        }
        field(5; "Application Code"; Code[10])
        {
        }
        field(6; Status; Option)
        {
            OptionMembers = Open,Pending,Approved,Rejected;
        }
        field(7; "No. series"; Code[10])
        {
        }
        field(8; "Weekend Hours"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Overtime lines".Hours where("Application Code" = field("Application Code"), "Overtime Type" = filter(Holiday | Weekend)));
        }
        field(9; "Application Date"; Date)
        {
        }
        field(10; "Responsibility Center"; Code[10])
        {
        }
        field(11; "Dim Code 1"; Code[10])
        {
        }
        field(12; "Dim Code 2"; Code[10])
        {
        }
        field(13; "Weekday Hours"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Overtime lines".Hours where("Application Code" = field("Application Code"), "Overtime Type" = filter("Extra Hours")));
        }
        field(14; "Total Hours"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Overtime lines".Hours where("Application Code" = field("Application Code")));
        }
        field(15; Converted; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; "Application Code")
        {
            Clustered = true;
        }
    }

    var
        employee: Record Employee;
        hrsetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        OT: Record "Overtime Header";
        usersetup: Record "User Setup";
        HrLeavePeriods: Record "HR Leave Periods";
        LeaveGjline: Record "HR Journal Line";
        "LineNo.": Integer;
        "Days Applied": Decimal;
        "Hours Earned": Decimal;
        "Amount Earned": Decimal;
        EmpTrans: Record "Assignment Matrix-X";

    procedure "Convert Overtime"()
    begin
        //GET OPEN LEAVE PERIOD
        HrLeavePeriods.RESET;
        HrLeavePeriods.SETRANGE(HrLeavePeriods.Closed,FALSE);
        HrLeavePeriods.FIND('-');


        //HRJournalBatch.RESET;
        hrsetup.GET;
        //HRJournalBatch.GET(HRSetup."Default Leave Posting Template",HRSetup."Default Leave Posting Batch");

        /*OT.RESET;
        OT.SETRANGE(OT."Application Code","Application Code");
        IF OT.FIND('-') THEN BEGIN
        OT.CALCFIELDS(OT."Total Hours");
        MESSAGE('test, %1,%2',"Application Code",OT."Total Hours");
        "Hours Earned":=OT."Total Hours"*hrsetup."Leave Hours per Hour";
        IF "Hours Earned">0 THEN
        "Days Applied":="Hours Earned"/8;
        END; */

        MESSAGE('"Days Applied","Hours Earned",%1,%2,%3',"Days Applied","Hours Earned","Total Hours");

        LeaveGjline.RESET;
        LeaveGjline.SETRANGE(LeaveGjline."Journal Template Name",'LEAVE');
        LeaveGjline.SETRANGE(LeaveGjline."Journal Batch Name",'LEAVE');
        IF LeaveGjline.FIND ('-')=FALSE THEN
        BEGIN
         LeaveGjline.INIT;
         LeaveGjline."Journal Template Name":='LEAVE';
         LeaveGjline."Journal Batch Name":='LEAVE';
         LeaveGjline.INSERT;
        END;

        LeaveGjline.SETRANGE(LeaveGjline."Journal Batch Name",'SALARIES');
        IF LeaveGjline.FIND('-') THEN
        LeaveGjline.DELETEALL;

        //POPULATE JOURNAL LINES
        /*LeaveGjline.RESET;
        LeaveGjline.SETRANGE(LeaveGjline."Journal Template Name",HRSetup."Default Leave Posting Template");
        LeaveGjline.SETRANGE(LeaveGjline."Journal Batch Name",HRSetup."Default Leave Posting Batch");
        IF LeaveGjline.FIND('-') THEN
        HRSetup.DELETEALL
        //LeaveGjline."Line No." := 1000
        ELSE*/

        LeaveGjline."Line No." := 1000;

        "LineNo.":= LeaveGjline."Line No.";


        LeaveGjline.INIT;
        LeaveGjline."Journal Template Name":=hrsetup."Default Leave Posting Template";
        LeaveGjline."Journal Batch Name":=hrsetup."Default Leave Posting Batch";
        LeaveGjline."Line No.":="LineNo."+1000;
        LeaveGjline."Leave Period":=FORMAT(HrLeavePeriods.Code);
        LeaveGjline."Document No.":="Application Code";
        LeaveGjline."Staff No.":="EMp No.";
        LeaveGjline.VALIDATE(LeaveGjline."Staff No.");
        LeaveGjline."Posting Date":=TODAY;
        LeaveGjline."Leave Entry Type":=LeaveGjline."Leave Entry Type"::Positive;
        LeaveGjline."Leave Approval Date":=TODAY;
        LeaveGjline.Description:='Leave Days from Overtime';//HRJournalBatch."Posting Description";
        LeaveGjline."Leave Type":='ANNUAL';//"Leave Type";
        LeaveGjline."Leave Period Start Date":=HrLeavePeriods.Starts;
        LeaveGjline."Leave Period End Date":=HrLeavePeriods.Ends;
        LeaveGjline."No. of Days":="Days Applied";
        //GET NO. OF DAYS FROM APPROVAL COMMENTS
        /*ApprovalComments.RESET;
        ApprovalComments.SETRANGE(ApprovalComments."Document No.","Application Code");
        ApprovalComments.SETRANGE(ApprovalComments."User ID",Supervisor);
        IF ApprovalComments.FIND('-') THEN
        LeaveGjline."No. of Days":=ApprovalComments."Approved Days";*/


        LeaveGjline.INSERT(TRUE);
        MESSAGE('Lines copied to HR Journal');


        //Post Journal

        /*LeaveGjline.RESET;
        LeaveGjline.SETRANGE("Journal Template Name",'LEAVE');
        LeaveGjline.SETRANGE("Journal Batch Name",'DEFAULT');
        IF LeaveGjline.FIND('-') THEN BEGIN
        CODEUNIT.RUN(CODEUNIT::"HR Leave Jnl.-Post",LeaveGjline);
        END;*/
    end;

    procedure "Convert Payroll"()
    begin
        hrsetup.RESET;
        hrsetup.GET();


        OT.RESET;
        OT.SETRANGE(OT."Application Code","Application Code");
        IF OT.FIND('-') THEN BEGIN
        OT.CALCFIELDS(OT."Total Hours");
        MESSAGE('test, %1,%2',"Application Code",OT."Total Hours");
        "Amount Earned":=OT."Total Hours"*hrsetup."Amount Per Hour";
        //IF "Hours Earned">0 THEN
        //"Days Applied":="Hours Earned"/8;
        END;

        IF "Amount Earned"<>0 THEN BEGIN
        EmpTrans.RESET;
        EmpTrans.SETRANGE(EmpTrans."Employee No","EMp No.");

        IF EmpTrans.FIND('-') THEN BEGIN
        EmpTrans.INIT;
        EmpTrans."Employee No":="EMp No.";
        /*EmpTrans."Transaction Code":=
        EmpTrans."Period Month":=
        EmpTrans."Period Year":=
        EmpTrans."Transaction Name":=*/
        EmpTrans.Amount:="Amount Earned";

        EmpTrans.INSERT;


        END

        END
    end;

    trigger OnInsert()
    begin

        IF "Application Code"= '' THEN BEGIN
          hrsetup.GET();
          hrsetup.TESTFIELD(hrsetup."Overtime Req Nos.");
          if "Application Code" = '' then begin
              "No. series" := hrsetup."Overtime Req Nos.";
              if NoSeriesMgt.AreRelated(hrsetup."Overtime Req Nos.", xRec."No. series") then
                  "No. series" := xRec."No. series";
              "Application Code" := NoSeriesMgt.GetNextNo("No. series", 0D);
          end else
              NoSeriesMgt.TestManual(hrsetup."Overtime Req Nos.");
        END;



        /*IF usersetup.GET(USERID) THEN BEGIN
          IF NOT usersetup."Assigned to Employee" THEN
             ERROR('Your USERID should be linked to an employee account contact your system administrator');

        {Employee.GET(Employee."No.");
        Employee.CALCFIELDS(Employee.Picture);
        Picture:=Employee.Picture;
         "User ID":=USERID;
        END ELSE BEGIN
         ERROR('User id'+' '+'['+USERID+']'+' has not been assigned to any employee. Please consult the HR officer for assistance')
        END; }*/


            employee.RESET;
            employee.SETRANGE(employee."User ID",USERID);
              IF employee.FIND('-') THEN BEGIN
               "EMp No.":=employee."No."
              END ELSE BEGIN
         ERROR('User id'+' '+'['+USERID+']'+' has not been assigned to any employee. Please consult the HR officer for assistance')
            END;

        "Application Date":=TODAY;

        VALIDATE("EMp No.");
        /*employee.RESET;
        employee.SETRANGE(employee."No.","EMp No.");
        IF employee.FIND('-') THEN BEGIN
        Name:=employee."First Name"+' '+employee."Middle Name"+' '+employee."Last Name";
        MODIFY
        END*/
    end;
}
