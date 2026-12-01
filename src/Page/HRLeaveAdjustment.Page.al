page 69211 "HR Leave Adjustment"
{
    SaveValues = true;
    InsertAllowed = true;
    DeleteAllowed = true;
    ModifyAllowed = true;
    SourceTable = "HR Journal Line";
    DelayedInsert = true;
    PageType = Worksheet;
    AutoSplitKey = false;
    PromotedActionCategories = 'New,Process,Report,Functions';
    ShowFilter = true;

    layout
    {
        area(Content)
        {
            field(CurrentJnlBatchName; CurrentJnlBatchName)
            {
                Lookup = true;
                Caption = 'Batch Name';

                trigger OnValidate()
                begin

                    InsuranceJnlManagement.CheckName(CurrentJnlBatchName,Rec);
                      CurrentJnlBatchNameOnAfterVali;
                end;

                trigger OnLookup(var Text: Text): Boolean
                begin
                    CurrPage.SAVERECORD;

                    //Rec.RESET;

                    InsuranceJnlManagement.LookupName(CurrentJnlBatchName,Rec);
                    CurrPage.UPDATE(FALSE);
                end;
            }
            repeater(Control1102755000)
            {
                field("Line No."; "Line No.")
                {
                    Visible = false;
                }
                field("Leave Period"; "Leave Period")
                {
                }
                field("Staff No."; "Staff No.")
                {
                }
                field("Staff Name"; "Staff Name")
                {
                }
                field("Leave Type"; "Leave Type")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Leave Entry Type"; "Leave Entry Type")
                {
                }
                field("Leave Application No."; "Leave Application No.")
                {
                }
                field("No. of Days"; "No. of Days")
                {
                }
                field(Description; Description)
                {
                }
                field("Leave Period Start Date"; "Leave Period Start Date")
                {
                }
                field("Leave Period End Date"; "Leave Period End Date")
                {
                }
                field("Document No."; "Document No.")
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1102755001)
            {
                Caption = 'F&unctions';
                action("Post Adjustment")
                {
                    Caption = 'Post Adjustment';
                    Promoted = true;
                    Image = PostBatch;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin

                        //IF ISEMPTY THEN EXIT;

                        //RESET;
                        //SETRANGE("Journal Template Name",'ISSUE');
                        //SETRANGE("Journal Batch Name",'LEAVE');
                        //IF FIND('-') THEN BEGIN
                        CODEUNIT.RUN(CODEUNIT::"HR Leave Jnl.-Post",Rec);

                        //END;

                        CurrentJnlBatchName := GETRANGEMAX("Journal Batch Name");
                        CurrPage.UPDATE(FALSE);
                    end;
                }
                action("Batch Allocation")
                {
                    Promoted = true;
                    Image = Batch;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                               //dtOpenPeriod:=HRLeavePeriods.Starts;
                               dtOpenPeriod:=TODAY;
                               CurrentYear  := DATE2DMY(dtOpenPeriod,3);
                               dtNewPeriod  := CALCDATE('1Y', dtOpenPeriod);
                               intNewYear   := DATE2DMY(dtNewPeriod,3);
                               PeriodStartDate:= dtNewPeriod;
                               NewPeriodRange:=FORMAT(CurrentYear)+FORMAT('\')+FORMAT(intNewYear);

                        AllocationDone:=FALSE;

                        HRJournalBatch.RESET;
                        HRJournalBatch.GET("Journal Template Name","Journal Batch Name");

                        //GET THE CURRENT LEAVE PERIOD
                        HRLeavePeriods.RESET;
                        //HRLeavePeriods.SETRANGE(,TRUE);
                        HRLeavePeriods.SETRANGE(HRLeavePeriods.Closed,FALSE);
                        HRLeavePeriods.FIND('-');

                        //WE ARE ALLOCATING FOR ACTIVE EMPLOYEES ONLY
                        HREmp.RESET;
                        HREmp.SETRANGE(HREmp.Status,HREmp.Status::Active);
                        HREmp.FINDFIRST;
                        HRLeaveTypes.RESET;
                        HRLeaveTypes.FINDFIRST;
                            BEGIN
                             REPEAT

                                      //CHECK IF ALLOCATION OF CURRENT LEAVE TYPE FOR THE CURRENT PERIOD AND FOR CURRENT EMPLOYEE HAS BEEN DONE
                                      HRLeaveLedger.SETRANGE(HRLeaveLedger."Staff No.",HREmp."No.");
                                      HRLeaveLedger.SETRANGE(HRLeaveLedger."Leave Type",HRLeaveTypes.Code);
                                      HRLeaveLedger.SETRANGE(HRLeaveLedger."Leave Entry Type",HRJournalBatch.Type);
                                      //HRLeaveLedger.SETRANGE(HRLeaveLedger."Leave Period",FORMAT(HRLeavePeriods.Starts));
                                      HRLeaveLedger.SETRANGE("Leave Period",HRLeavePeriods.Description);
                                      IF NOT HRLeaveLedger.FIND('-') THEN

                                      OK:=CheckGender(HREmp,HRLeaveTypes);

                                      IF OK THEN

                                        BEGIN
                                            //INSERT INTO JOURNAL
                                             INIT;
                                            "Journal Template Name":="Journal Template Name";
                                            "Journal Batch Name":="Journal Batch Name";
                                            "Line No.":="Line No."+1000;
                                            "Leave Period":=NewPeriodRange;
                                            "Staff No.":=HREmp."No.";
                                             VALIDATE("Staff No.");
                                            "Posting Date":=TODAY;
                                             Description:=HRJournalBatch."Posting Description";
                                            "Leave Entry Type":=HRJournalBatch.Type;
                                            "Leave Type":=HRLeaveTypes.Code;
                                            /* IF HRLeaveTypes.Code='ANNUAL' THEN BEGIN
                                             IF HREmp.GET("Staff No.") THEN BEGIN
                                             Grades.RESET;
                                             Grades.SETRANGE(Grades."Salary Grade",HREmp.Grade);
                                             IF Grades.FIND('-') THEN BEGIN
                                             "No. of Days":=Grades."Leave Days";
                                             END
                                             END
                                             END ELSE*/
                                            "No. of Days":=HRLeaveTypes.Days;
                                            "Leave Period Start Date":=HRLeavePeriods.Starts;
                                            "Leave Period End Date":=HRLeavePeriods.Ends;
                                            "Document No.":='Allocation';

                                             INSERT();

                                      /*IF (HREmp."Leave Balance"<>0) AND (HRLeaveTypes."Max Carry Forward Days"<>0) THEN BEGIN
                                        IF CarryOverAll THEN BEGIN
                                            CarryForwardLeave:=HREmp."Leave Balance"
                                        END ELSE
                                        BEGIN
                                         IF HREmp."Leave Balance">=HRLeaveTypes."Max Carry Forward Days" THEN
                                            CarryForwardLeave:=HRLeaveTypes."Max Carry Forward Days"
                                           ELSE
                                           CarryForwardLeave:=HREmp."Leave Balance";

                                        END;
                                            INIT;
                                            "Journal Template Name":="Journal Template Name";
                                            "Journal Batch Name":="Journal Batch Name";
                                            "Line No.":="Line No."+1000;
                                            "Leave Period":=FORMAT(HRLeavePeriods.Starts);
                                            "Staff No.":=HREmp."No.";
                                             VALIDATE("Staff No.");
                                            "Posting Date":=TODAY;
                                             Description:=HRJournalBatch."Posting Description";
                                            "Leave Entry Type":="Leave Entry Type"::Reimbursement;
                                            "Leave Type":=HRLeaveTypes.Code;
                                            "No. of Days":=CarryForwardLeave;
                                            "Leave Period Start Date":=HRLeavePeriods.Starts;
                                            //"Leave Period End Date":=HRLeavePeriods.Ends;
                                            "Document No.":='N/A';
                                             IF CarryForwardLeave<>0 THEN
                                             INSERT();

                                      END;  */
                                            AllocationDone:=TRUE;

                                        END;


                                      //UNTIL HRLeaveTypes.NEXT=0;

                                      //HRLeaveTypes.FINDFIRST;

                              UNTIL HREmp.NEXT=0;
                            END;
                        HRLeaveTypes.FINDFIRST;

                        IF NOT AllocationDone THEN
                        MESSAGE('Allocation of leave days for '+FORMAT(HRLeavePeriods.Starts)+
                         ' period has already been done for all ACTIVE employees');
                    end;
                }
                action("Reimbursement Adjustment")
                {

                    trigger OnAction()
                    begin
                        //Get Current Year
                        HRLeavePeriods.RESET;
                        //HRLeavePeriods.SETRANGE(HRLeavePeriods."Reimbursement Clossing Date",TRUE);
                        HRLeavePeriods.SETRANGE(HRLeavePeriods.Closed,FALSE);
                        IF HRLeavePeriods.FIND('-') THEN
                        StartDate:= HRLeavePeriods.Starts;
                           IF TODAY<=(StartDate) THEN
                          ;// ERROR(Text0001);

                        HRLeavePeriods.RESET;
                        //HRLeavePeriods.SETRANGE(HRLeavePeriods."New Fiscal Year",TRUE);
                        HRLeavePeriods.SETRANGE(HRLeavePeriods.Closed,FALSE);
                        IF HRLeavePeriods.FIND('-') THEN BEGIN
                                                //CHECK IF ALLOCATION OF CURRENT LEAVE TYPE FOR THE CURRENT PERIOD AND FOR CURRENT EMPLOYEE HAS BEEN DONE
                         HRLeaveLedger.SETRANGE("Leave Entry Type",HRLeaveLedger."Leave Entry Type"::Reimbursement);
                         HRLeaveLedger.SETRANGE(HRLeaveLedger."Leave Period",FORMAT(HRLeavePeriods.Starts));
                          IF  HRLeaveLedger.FIND('-') THEN
                               BEGIN
                                 REPEAT

                               //INSERT INTO JOURNAL
                                INIT;
                                "Journal Template Name":="Journal Template Name";
                                "Journal Batch Name":="Journal Batch Name";
                                "Line No.":="Line No."+1000;
                                "Leave Period":=FORMAT(HRLeavePeriods.Starts);
                                "Staff No.":=HRLeaveLedger."Staff No.";
                                VALIDATE("Staff No.");
                                "Posting Date":=TODAY;
                                Description:='Reimbursement Rerversal as at '+FORMAT(StartDate);
                                "Leave Entry Type":="Leave Entry Type"::Reimbursement;
                                "Leave Type":=HRLeaveLedger."Leave Type";
                                "No. of Days":=-HRLeaveLedger."No. of days";
                                "Leave Period Start Date":=HRLeavePeriods.Starts;
                                //"Leave Period End Date":=HRLeavePeriods.Ends;
                                "Document No.":='N/A';
                                INSERT();
                             UNTIL HRLeaveLedger.NEXT=0;
                           END;
                         END;
                    end;
                }
            }
        }
    }

    var
        HRLeaveTypes: Record "HR Leave Types";
        HREmp: Record Employee;
        HRLeaveLedger: Record "HR Leave Ledger Entries";
        InsuranceJnlManagement: Codeunit LeaveJnlManagement;
        ReportPrint: Codeunit "Test Report-Print";
        CurrentJnlBatchName: Code[30];
        InsuranceDescription: Text[30];
        FADescription: Text[30];
        ShortcutDimCode: array[8] of Code[20];
        OpenedFromBatch: Boolean;
        HRLeavePeriods: Record "HR Leave Periods";
        AllocationDone: Boolean;
        HRJournalBatch: Record "HR Leave Journal Batch";
        OK: Boolean;
        OldHrLeaveLedger: Record "HR Leave Ledger Entries";
        CarryForwardLeave: Decimal;
        StartDate: Date;
        Text0001: Label 'Reversal cannot be done before the date of Reimbursement expiry';
        Grades: Record "Salary Scales2";
        dtOpenPeriod: Date;
        intNewYear: Integer;
        dtNewPeriod: Date;
        CurrentYear: Integer;
        PeriodStartDate: Date;
        NewPeriodRange: Text;

    procedure CheckGender(Emp: Record Employee; LeaveType: Record "HR Leave Types") Allocate: Boolean
    begin

        //CHECK IF LEAVE TYPE ALLOCATION APPLIES TO EMPLOYEE'S GENDER

        IF Emp.Gender=Emp.Gender::Male THEN BEGIN
         IF LeaveType.Gender=LeaveType.Gender::Female THEN
         Allocate:=TRUE;
        END;

        IF Emp.Gender=Emp.Gender::" " THEN BEGIN
         IF LeaveType.Gender=LeaveType.Gender::Male THEN
         Allocate:=TRUE;
        END;

        IF LeaveType.Gender=LeaveType.Gender::Both THEN
        Allocate:=TRUE;
        EXIT(Allocate);

        IF Emp.Gender<>LeaveType.Gender THEN
        Allocate:=FALSE;

        EXIT(Allocate);
    end;

    local procedure CurrentJnlBatchNameOnAfterVali()
    begin
        CurrPage.SAVERECORD;
        InsuranceJnlManagement.SetName(CurrentJnlBatchName,Rec);
        CurrPage.UPDATE(FALSE);
    end;

    procedure CarryOverAll() CarryOver: Boolean
    begin
    end;

    trigger OnOpenPage()
    var
        JnlSelected: Boolean;
        InsuranceJnlManagement: Codeunit LeaveJnlManagement;
    begin

        OpenedFromBatch := ("Journal Batch Name" <> '') AND ("Journal Template Name" = '');
        IF OpenedFromBatch THEN BEGIN
          CurrentJnlBatchName := "Journal Batch Name";
          InsuranceJnlManagement.OpenJournal(CurrentJnlBatchName,Rec);
          EXIT;
        END;
        InsuranceJnlManagement.TemplateSelection(PAGE::"HR Leave Journal Lines",Rec,JnlSelected);
        IF NOT JnlSelected THEN
          ERROR('');
        InsuranceJnlManagement.OpenJournal(CurrentJnlBatchName,Rec);
    end;
}
