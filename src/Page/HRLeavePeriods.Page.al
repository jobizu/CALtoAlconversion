page 69215 "HR Leave Periods"
{
    Editable = false;
    SourceTable = "HR Leave Periods";
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Functions';

    layout
    {
        area(Content)
        {
            repeater(Control1102755000)
            {
                field(Code; Code)
                {
                }
                field(Starts; Starts)
                {
                    Editable = true;
                }
                field(Ends; Ends)
                {
                }
                field(Closed; Closed)
                {
                    Editable = false;
                }
                field(Locked; Locked)
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1102755013)
            {
                Caption = 'Functions';
                action(Action1102755014)
                {
                    Caption = 'Close Period';
                    Promoted = true;
                    Image = ClosePeriod;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin

                        fnGetOpenPeriod;

                        Question := 'Are you sure you want to close the' +' '+ HRLeavePeriods.Description +' '+ 'period?';

                        Answer := DIALOG.CONFIRM(Question, FALSE);
                        IF Answer=TRUE THEN
                        BEGIN

                                CurrentYear  := DATE2DMY(dtOpenPeriod,3);
                                dtNewPeriod  := CALCDATE('1Y', dtOpenPeriod);
                                intNewYear   := DATE2DMY(dtNewPeriod,3);
                                NextYear     :=intNewYear+1;
                                PeriodStartDate:= dtNewPeriod;
                                 NewPeriodRange:=FORMAT(intNewYear)+FORMAT('\')+FORMAT(NextYear);

                                //Get leave balances for active employees
                                HREmp.RESET;
                                HREmp.SETRANGE(HREmp.Status,HREmp.Status::Active);
                                HREmp.FIND('-');

                                //Get the last number in the leave ledger table
                                HRLeaveLedger.RESET;
                                IF HRLeaveLedger.FIND('+') THEN
                                  BEGIN
                                    LineNo:=HRLeaveLedger."Entry No.";
                                  END ELSE BEGIN
                                    LineNo:=0;
                                  END;
                                REPEAT     //*********start HRLeaveTypes loop
                                REPEAT     //*********start HREmp loop
                                    BEGIN

                                                  WITH HRLeaveLedger DO

                                                  BEGIN
                                                     INIT;
                                                     "Entry No.":= LineNo + 1;
                                                     "Leave Period":=FORMAT(NewPeriodRange);
                                                     "Staff No.":=HREmp."No.";
                                                     "Staff Name":=HREmp.FullName;
                                                     "Posting Date":=TODAY;
                                                     "Leave Entry Type":="Leave Entry Type":: Reimbursement;
                                                     "Leave Approval Date":=TODAY;
                                                     "Document No.":='OPENING BAL';
                                                     "Leave Posting Description":='Carry Foward';
                                                     "User ID":=USERID;
                                                     "Journal Batch Name":='N/A';
                                                     "Leave Type":='ANNUAL';
                                                     //"No. of days":= HRLeaveTypes."Max Carry Forward Days";
                                                     HRLeaveTypes.RESET;
                                                     HRLeaveTypes.SETRANGE(Code,'ANNUAL');
                                                     HRLeaveTypes.FINDFIRST();
                                                     HREmp.SETFILTER(HREmp."Leave Type Filter",HRLeaveTypes.Code);

                                                     HREmp.CALCFIELDS(HREmp."Allocated Leave Days",HREmp."Leave Outstanding Bal");
                                                     HREmp.VALIDATE(HREmp."Allocated Leave Days");
                                                     //DaysLeft:=HREmp."Leave Balance";
                                                     //ERROR(FORMAT(DaysLeft));
                                                    /*
                                                     IF HREmp."Leave Balance" >  HRLeaveTypes."Max Carry Forward Days" THEN BEGIN
                                                     "No. of days":=HRLeaveTypes."Max Carry Forward Days";
                                                     END ELSE IF
                                                     HREmp."Leave Balance" < HRLeaveTypes."Max Carry Forward Days" THEN
                                                     */
                                                     //HRLeaveTypes.RESET;

                                                     IF HREmp."Leave Outstanding Bal">  HRLeaveTypes."Max Carry Forward Days" THEN
                                                     "No. of days":= HRLeaveTypes."Max Carry Forward Days"
                                                     ELSE
                                                     "No. of days":=HREmp."Leave Outstanding Bal";
                                                     "Current Period":=TRUE;
                                                     IF "No. of days">0 THEN BEGIN
                                                     INSERT;
                                                     END;

                                                     HRLeaveLedger.RESET;
                                                     IF HRLeaveLedger.FIND('+') THEN
                                                     BEGIN
                                                       LineNo:=HRLeaveLedger."Entry No.";
                                                     END ELSE BEGIN
                                                       LineNo:=0;
                                                     END;

                                                  END;

                        //Annual leave allocation
                                              WITH HRLeaveLedger DO
                                                  BEGIN
                                                     INIT;
                                                     "Entry No.":= LineNo + 1;
                                                     "Leave Period":=FORMAT(NewPeriodRange);
                                                     "Staff No.":=HREmp."No.";
                                                     "Staff Name":=HREmp.FullName;
                                                     "Posting Date":=TODAY;
                                                     "Leave Entry Type":="Leave Entry Type"::Positive;
                                                     "Leave Approval Date":=TODAY;
                                                     "Document No.":='OPENING BAL';
                                                     "Leave Posting Description":='Annual Leave Allocation';
                                                     "User ID":=USERID;
                                                     "Journal Batch Name":='N/A';
                                                     "Leave Type":='ANNUAL';
                                                     "Current Period":=TRUE;
                                                     HRLeaveTypes.RESET;
                                                     HRLeaveTypes.SETRANGE(Code,'ANNUAL');
                                                     IF HRLeaveTypes.FIND('-') THEN
                                                     "No. of days":= HRLeaveTypes.Days;

                                                     INSERT;

                                                     HRLeaveLedger.RESET;
                                                     IF HRLeaveLedger.FIND('+') THEN
                                                     BEGIN
                                                       LineNo:=HRLeaveLedger."Entry No.";
                                                     END ELSE BEGIN
                                                       LineNo:=0;
                                                     END;

                                                  END;



                                        END;
                                UNTIL HREmp.NEXT=0;          //*********End HREmp loop
                                UNTIL HRLeaveTypes.NEXT = 0; //*********End HRLeaveTypes loop

                               //Mark Leave Ledger Entries for period being closed as 'closed'
                                HRLeaveLedger.RESET;
                               //HRLeaveLedger.SETRANGE(HRLeaveLedger."Leave Period",FORMAT(dtOpenPeriod)); //we use dtOpenPeriod because positive adjustments were made using it
                               HRLeaveLedger.SETFILTER(HRLeaveLedger."Leave Period",'<>%1',HRLeaveLedger."Leave Period",NewPeriodRange);
                               IF HRLeaveLedger.FIND('-') THEN
                                   BEGIN
                                     REPEAT
                                      HRLeaveLedger.Closed:=TRUE;
                                      HRLeaveLedger.MODIFY;
                                      UNTIL HRLeaveLedger.NEXT=0;
                                   END;

                                //Update the Period as Closed
                                HRLeavePeriods.RESET;
                                HRLeavePeriods.SETRANGE(HRLeavePeriods.Starts,dtOpenPeriod);
                                HRLeavePeriods.SETRANGE(HRLeavePeriods.Closed,FALSE);
                                IF HRLeavePeriods.FIND('-') THEN

                                BEGIN
                                   HRLeavePeriods.Closed:=TRUE;
                                   HRLeavePeriods.MODIFY;
                                END;
                                //Enter a New Period
                                WITH HRLeavePeriods DO
                                BEGIN
                                    INIT;
                                    Code:=intNewYear;
                                    Starts:=PeriodStartDate;
                                    Ends:=CALCDATE('1Y', PeriodStartDate);
                                    "Closed By":=USERID;
                                    Description:=FORMAT(NewPeriodRange);
                                    Closed :=FALSE;
                                    INSERT;
                                END;


                        MESSAGE ('Leave period closing and reimbursement has been done successfully');
                        END ELSE BEGIN
                        MESSAGE('You have selected NOT to Close the period');
                        END;
                    end;
                }
                action(Action1102755016)
                {
                    Caption = 'Print Leave Reimbursements Report';
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin

                        HRLeaveLedger.SETFILTER(HRLeaveLedger."Leave Posting Description",'Reimbursed Leave Days');
                        HRLeaveLedger.SETFILTER(HRLeaveLedger."Leave Period",FORMAT(intNewYear));
                        REPORT.RUN(39003938,TRUE,FALSE,HRLeaveLedger);
                    end;
                }
                action(Action1102755020)
                {
                    Caption = 'Re-Open Leave Period';
                    Promoted = true;
                    Image = ReopenPeriod;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin

                        CurrPage.SETSELECTIONFILTER(HRLeavePeriods);
                        IF HRLeavePeriods.FIND('-') THEN
                        BEGIN
                         HRLeavePeriods.Closed:=FALSE;
                         HRLeavePeriods.MODIFY;
                        END;
                    end;
                }
            }
        }
    }

    var
        HRLeavePeriods: Record "HR Leave Periods";
        dtOpenPeriod: Date;
        intNewYear: Integer;
        Question: Text[100];
        Answer: Boolean;
        dtNewPeriod: Date;
        HRLeaveLedger: Record "HR Leave Ledger Entries";
        CurrentYear: Integer;
        PeriodStartDate: Date;
        HREmp: Record Employee;
        HRLeaveTypes: Record "HR Leave Types";
        LineNo: Integer;
        DaysLeft: Integer;
        NewPeriodRange: Text;
        NextYear: Integer;

    procedure fnGetOpenPeriod()
    begin
        //Get the open/current period
        HRLeavePeriods.RESET;
        HRLeavePeriods.SETRANGE(HRLeavePeriods.Closed,FALSE);
        IF HRLeavePeriods.FIND('-') THEN
           dtOpenPeriod:=HRLeavePeriods.Starts
           ELSE
           ERROR('There are no open leave periods');
    end;
}
