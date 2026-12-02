table 50017 "Document Approval Delegation"
{
    // BC29: Page 'Missing Page 51511600' is missing
    // LookupPageId = "Missing Page 51511600";
    // BC29: Page 'Missing Page 51511600' is missing
    // DrillDownPageId = "Missing Page 51511600";

    fields
    {
        field(1; "Delegation No"; Code[20])
        {

            trigger OnValidate()
            begin
                IF xRec."Delegation No"<>"Delegation No" THEN BEGIN
                   SSetUp.GET;
                   SSetUp.TESTFIELD("Delegation Nos");
                   NoSeriesMgt.TestManual(SSetUp."Delegation Nos");
                   "No. Series":='';
                END;
            end;
        }
        field(2; "Current Approver ID"; Code[80])
        {
            TableRelation = "User Setup";

            trigger OnValidate()
            begin
                BC14Compatibility.ValidateUserID("Current Approver ID");
            end;

            trigger OnLookup()
            begin
                BC14Compatibility.LookupUserID("Current Approver ID");
            end;
        }
        field(3; "New Approver ID"; Code[80])
        {
            TableRelation = "User Setup";

            trigger OnValidate()
            begin
                BC14Compatibility.ValidateUserID("New Approver ID");
            end;

            trigger OnLookup()
            begin
                BC14Compatibility.LookupUserID("New Approver ID");
            end;
        }
        field(4; "Start Date"; Date)
        {

            trigger OnValidate()
            begin
                CompInfo.GET;
                IF BC14Compatibility.CheckDateStatus(CompInfo."Base Calendar Code","Start Date",Description) THEN
                     ERROR(Text003);
            end;
        }
        field(5; Duration; DateFormula)
        {

            trigger OnValidate()
            begin
                CompInfo.GET;
                EndDate:="Start Date";
                NoOfDays:=(CALCDATE(Duration,"Start Date")-"Start Date");
                //Calculate the end date based on working days
                 REPEAT
                 IF NOT BC14Compatibility.CheckDateStatus(CompInfo."Base Calendar Code",EndDate,Description) THEN
                        NoOfWorkingDays:=NoOfWorkingDays+1;
                        EndDate:=CALCDATE('1D',EndDate);

                 UNTIL  NoOfWorkingDays=NoOfDays;
                 "End Date":=EndDate;
                 IF NOT BC14Compatibility.CheckDateStatus(CompInfo."Base Calendar Code","End Date",Description) THEN
                      Loop:=TRUE
                      ELSE BEGIN
                      Loop:=FALSE;
                      REPEAT
                      "End Date":=CALCDATE('1D',"End Date");
                     IF NOT BC14Compatibility.CheckDateStatus(CompInfo."Base Calendar Code","End Date",Description) THEN
                      Loop:=TRUE;
                      UNTIL Loop=TRUE;
                 END;
            end;
        }
        field(6; "End Date"; Date)
        {
        }
        field(7; Status; Option)
        {
            OptionCaption = 'Open,Processed,Expired';
            OptionMembers = Open,Processed,Expired;
        }
        field(8; "Delegation Limits Approver ID"; Code[80])
        {
            TableRelation = "User Setup";

            trigger OnValidate()
            begin
                BC14Compatibility.ValidateUserID("Delegation Limits Approver ID");
            end;

            trigger OnLookup()
            begin
                BC14Compatibility.LookupUserID("Delegation Limits Approver ID");
            end;
        }
        field(9; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(10; Description; Text[250])
        {
        }
        field(11; "Alternate Approver ID"; Code[80])
        {
            TableRelation = "User Setup";

            trigger OnValidate()
            begin
                BC14Compatibility.ValidateUserID("Alternate Approver ID");
            end;

            trigger OnLookup()
            begin
                BC14Compatibility.LookupUserID("Alternate Approver ID");
            end;
        }
    }
    keys
    {
        key(Key1; "Delegation No")
        {
            Clustered = true;
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        LoginMgt: Codeunit "User Management";
        Text000: Label 'Processing Approval Delegation \From #1#########\ To   #2#########\ Delegated Authority #3#########';
        Text001: Label 'There is a current Delegation that is already open, Do u want to replace it?';
        NoSeriesMgt: Codeunit "No. Series";
        ApprovalSetup: Record "User Setup";
        Text002: Label 'Processing Approval Resumption \From #1######### To   #2#########\ Delegated Authority From #3########  to#4#########';
        CalendarMgmt: Codeunit "Calendar Management";
        CompInfo: Record "Company Information";
        NoOfWorkingDays: Integer;
        EndDate: Date;
        NoOfDays: Integer;
        Loop: Boolean;
        Text003: Label 'The Date you have entered is not a working day of the calendar';
        SSetUp: Record "Sales & Receivables Setup";

    procedure Delegate(Rec: Record "Document Approval Delegation")
    var
        UserSetup: Record "User Setup";
        CurrentDelegations: Record "Document Approval Delegation";
        Window: Dialog;
        ApprovalEntry: Record "Approval Entry";
        DelegationEntries: Record "Delegation Entries";
        EntryNo: Integer;
        DimensionRec: Record Dimension;
        DimensionValueRec: Record "Dimension Value";
    begin
        //Check if there is an already open delegation
        Window.OPEN(Text000,Rec."Current Approver ID",Rec."New Approver ID",Rec."Delegation Limits Approver ID");
        Rec.TESTFIELD("Start Date");
        Rec.TESTFIELD("End Date");
        Rec.TESTFIELD("Current Approver ID");
        Rec.TESTFIELD("Alternate Approver ID");

        //Change in User Setup=========================================================================================
         UserSetup.RESET;
         UserSetup.SETFILTER(UserSetup."Approver ID",Rec."Current Approver ID");
         IF UserSetup.FINDSET(TRUE) THEN BEGIN
            UserSetup."Original Approver ID":=UserSetup."Approver ID";
            UserSetup."From Date":=Rec."Start Date";
            UserSetup."To Date":=Rec."End Date";
            UserSetup."Approver ID":=Rec."New Approver ID";
            UserSetup.MODIFY;
            Window.UPDATE(3, 'User Setup');
           // MESSAGE('User Setup Done...');
         END;
        //=============================================================================================================

        //Approval Entry setup=========================================================================================
        ApprovalEntry.RESET;
        ApprovalEntry.SETFILTER(ApprovalEntry."Approver ID",Rec."Current Approver ID");
        ApprovalEntry.SETFILTER(ApprovalEntry.Status,'%1|%2',ApprovalEntry.Status::Open,ApprovalEntry.Status::Created);
        IF ApprovalEntry.FINDSET THEN
             REPEAT
              ApprovalEntry."Approver ID":=Rec."New Approver ID";
              ApprovalEntry."From Date":=Rec."Start Date";
              ApprovalEntry."To Date":=Rec."End Date";
              ApprovalEntry."Original Approver ID":=ApprovalEntry."Approver ID";
              ApprovalEntry.MODIFY;
             Window.UPDATE(3, 'Approval Entry');
          UNTIL ApprovalEntry.NEXT=0;
        //=============================================================================================================
        //Changing Current Record======================================================================================
        Rec.Status:=Rec.Status::Processed;
        Rec.MODIFY;
        Window.UPDATE(3, 'Delegation Record');
        MESSAGE('Approval Delegation Done!!');
        Window.CLOSE;
    end;

    procedure Resume(var Rec: Record "Document Approval Delegation")
    var
        UserSetup: Record "User Setup";
        CurrentDelegations: Record "Document Approval Delegation";
        Window: Dialog;
        ApprovalEntry: Record "Approval Entry";
        DelegationEntries: Record "Delegation Entries";
        EntryNo: Integer;
        DimensionRec: Record Dimension;
        DimensionValueRec: Record "Dimension Value";
        CurrentDelegation: Boolean;
        NewApprover: Code[50];
        i: Integer;
        OpenDelegations: array[100,5] of Code[50];
    begin
        Window.OPEN(Text002,Rec."New Approver ID",Rec."Current Approver ID",Rec."Delegation Limits Approver ID",Rec."Current Approver ID");
        //Change in User Setup=========================================================================================
         UserSetup.RESET;
         UserSetup.SETFILTER(UserSetup."Approver ID",Rec."Current Approver ID");
         IF UserSetup.FINDSET THEN
           BEGIN
            UserSetup."Original Approver ID":='';//UserSetup."Approver ID";
            UserSetup."From Date":=0D;
            UserSetup."To Date":=0D;
            UserSetup."Approver ID":=UserSetup."Original Approver ID";
            UserSetup.MODIFY;
            Window.UPDATE(3, 'User Setup');
          END;
        //=============================================================================================================

        //Approval Entry setup=========================================================================================
        ApprovalEntry.RESET;
        ApprovalEntry.SETFILTER(ApprovalEntry."Approver ID",Rec."Current Approver ID");
        ApprovalEntry.SETFILTER(ApprovalEntry.Status,'%1|%2',ApprovalEntry.Status::Open,ApprovalEntry.Status::Created);
        IF ApprovalEntry.FINDSET THEN REPEAT
              ApprovalEntry."Approver ID":=ApprovalEntry."Original Approver ID";//Rec."New Approver ID";
              ApprovalEntry."From Date":=0D;//Rec."Start Date";
              ApprovalEntry."To Date":=0D;//Rec."End Date";
              ApprovalEntry."Original Approver ID":='';//ApprovalEntry."Approver ID";
              ApprovalEntry.MODIFY;
             Window.UPDATE(3, 'Approval Entry');
             //MESSAGE('Approval Entry Done...');

        UNTIL ApprovalEntry.NEXT=0;
        //=============================================================================================================
        //Changing Current Record======================================================================================
        Rec.Status:=Rec.Status::Expired;
        Rec.MODIFY;
        Window.UPDATE(3, 'Delegation Resumption');
        MESSAGE('Approval Resumption Done...');
        Window.CLOSE;
        //=============================================================================================================
    end;

    procedure ResumeJobQueue(var Rec: Record "Document Approval Delegation")
    var
        UserSetup: Record "User Setup";
        CurrentDelegations: Record "Document Approval Delegation";
        Window: Dialog;
        ApprovalEntry: Record "Approval Entry";
        DelegationEntries: Record "Delegation Entries";
        EntryNo: Integer;
        DimensionRec: Record Dimension;
        DimensionValueRec: Record "Dimension Value";
        CurrentDelegation: Boolean;
        NewApprover: Code[50];
        i: Integer;
        OpenDelegations: array[100,5] of Code[50];
    begin
        CurrentDelegation:=FALSE;
           UserSetup.RESET;
           UserSetup.SETRANGE("Approver ID",Rec."New Approver ID");
           UserSetup.SETFILTER("Relieved Approver",'%1|%2',Rec."Current Approver ID",Rec."Alternate Approver ID");
           IF UserSetup.FIND('-') THEN
             BEGIN
              REPEAT
              UserSetup."Approver ID":=Rec."Current Approver ID";
              UserSetup.MODIFY;
              CurrentDelegation:=TRUE;
              UNTIL
              UserSetup.NEXT=0;
           END;


           IF NOT CurrentDelegation THEN
           CheckPriorDelegation(Rec);

           //Modify all open approval entries other than Delagated Authority
           ApprovalEntry.RESET;
           ApprovalEntry.SETFILTER(Status,'%1|%2',ApprovalEntry.Status::Open,ApprovalEntry.Status::Created);
           ApprovalEntry.SETRANGE("Approver ID",Rec."New Approver ID");
           IF ApprovalEntry.FIND('-') THEN BEGIN
              REPEAT
               IF CheckIfRelieved(Rec."New Approver ID",Rec."Current Approver ID",ApprovalEntry."Approval Code") THEN BEGIN
                ApprovalEntry."Approver ID":=Rec."Current Approver ID";
                ApprovalEntry.MODIFY;
               END;
              UNTIL
              ApprovalEntry.NEXT=0;
           END;

           IF NOT CurrentDelegation THEN BEGIN

           GetCurrentDelegation(Rec,OpenDelegations,i);

           ApprovalEntry.RESET;
           ApprovalEntry.SETFILTER(Status,'%1|%2',ApprovalEntry.Status::Open,ApprovalEntry.Status::Created);
           ApprovalEntry.SETFILTER("Approver ID",'%1|%2',OpenDelegations[i][2],OpenDelegations[i][3]);
           IF ApprovalEntry.FIND('-') THEN BEGIN
              REPEAT
               IF CheckIfRelieved(OpenDelegations[i][1],OpenDelegations[i][2],ApprovalEntry."Approval Code") THEN BEGIN
                ApprovalEntry."Approver ID":=Rec."Current Approver ID";
                ApprovalEntry.MODIFY;
               END;
              UNTIL
              ApprovalEntry.NEXT=0;
           END;

           END;

           //Insert Delegation Entries
           IF DelegationEntries.FIND('+') THEN
              EntryNo:=DelegationEntries."Entry No"
              ELSE
              EntryNo:=1;

           DelegationEntries.INIT;
           DelegationEntries."Entry No":=EntryNo+1;
           DelegationEntries."Delegation No":=Rec."Delegation No";
           DelegationEntries."Current Approver ID":=Rec."Current Approver ID";
           DelegationEntries."New Approver ID":=Rec."New Approver ID";
           DelegationEntries."Start Date":=Rec."Start Date";
           DelegationEntries.Duration:=Rec.Duration;
           DelegationEntries."End Date":=Rec."End Date";
           DelegationEntries."Delegation Limits Approver ID":=Rec."Delegation Limits Approver ID";
           DelegationEntries."No. Series":=Rec."No. Series";
           DelegationEntries.Description:=Rec.Description;
           DelegationEntries."Entry Type":=DelegationEntries."Entry Type"::Resumption;
           DelegationEntries."Alternate Approver ID":=DelegationEntries."Alternate Approver ID";
           IF NOT DelegationEntries.GET(DelegationEntries."Entry No") THEN
           DelegationEntries.INSERT;


           Rec.Status:=Rec.Status::Expired;
           Rec.MODIFY;
    end;

    procedure CheckIfRelieved(SenderID: Code[50]; ApproverID: Code[50]; ApprovalCode: Code[50]): Boolean
    var
        UserSetup: Record "User Setup";
    begin
          UserSetup.RESET;
          UserSetup.SETRANGE("Approver ID",SenderID);
          UserSetup.SETRANGE("Relieved Approver",ApproverID);
          IF UserSetup.FIND('-') THEN BEGIN
            EXIT(TRUE);
          END ELSE
        EXIT(FALSE);
    end;

    procedure CheckPriorDelegation(PriorDelegation: Record "Document Approval Delegation")
    var
        UserSetup: Record "User Setup";
        OpenDelegations: array[100,5] of Code[50];
        i: Integer;
        DelegationsRec: Record "Document Approval Delegation";
        z: Integer;
    begin

               GetCurrentDelegation(PriorDelegation,OpenDelegations,i);

               UserSetup.RESET;
               UserSetup.SETRANGE("Approver ID",OpenDelegations[i][2]);
               UserSetup.SETFILTER("Relieved Approver",'=%1',OpenDelegations[i][1]);
               IF UserSetup.FIND('-') THEN BEGIN
                  REPEAT
                  UserSetup."Approver ID":=PriorDelegation."Current Approver ID";
                  UserSetup.MODIFY;
                  UNTIL
                  UserSetup.NEXT=0;
               END;


        //Close all Open delgations related
         FOR z:=1 TO i DO BEGIN
          IF DelegationsRec.GET(OpenDelegations[z][4]) THEN BEGIN
             DelegationsRec.Status:=DelegationsRec.Status::Expired;
             DelegationsRec.MODIFY;
          END;
         END;
        //
    end;

    procedure GetCurrentDelegation(CurrentDelegation: Record "Document Approval Delegation"; var Approvers: array[100,5] of Code[50]; var i: Integer)
    var
        DelegationEntries: Record "Delegation Entries";
        DelegationEntries2: Record "Delegation Entries";
    begin
        i:=0;
        DelegationEntries.RESET;
        DelegationEntries.CALCFIELDS(Status);
        DelegationEntries.SETRANGE(Status,DelegationEntries.Status::Processed);
        DelegationEntries.SETRANGE("Entry Type",DelegationEntries."Entry Type"::Delegation);
         IF DelegationEntries.FIND('-') THEN
            REPEAT
             DelegationEntries2.RESET;
             DelegationEntries2.CALCFIELDS(Status);
             DelegationEntries2.SETRANGE(Status,DelegationEntries2.Status::Processed);
             DelegationEntries2.SETRANGE("Entry Type",DelegationEntries2."Entry Type"::Delegation);
             DelegationEntries2.SETFILTER("Current Approver ID",'%1|%2',DelegationEntries."New Approver ID",
                                          DelegationEntries."Alternate Approver ID");
              IF DelegationEntries2.FIND('-') THEN BEGIN
                 i:=i+1;
                 Approvers[i][1]:=DelegationEntries2."Current Approver ID";
                 Approvers[i][2]:=DelegationEntries2."New Approver ID";
                 Approvers[i][3]:=DelegationEntries2."Alternate Approver ID";
                 Approvers[i][4]:=DelegationEntries2."Delegation No";
              END;
            UNTIL
             DelegationEntries.NEXT=0;
    end;

    trigger OnInsert()
    begin
        IF "Delegation No"='' THEN BEGIN
            SSetUp.GET;
            SSetUp.TESTFIELD("Delegation Nos");
            if "Delegation No" = '' then begin
                "No. Series" := SSetUp."Delegation Nos";
                if NoSeriesMgt.AreRelated(SSetUp."Delegation Nos", xRec."No. Series") then
                    "No. Series" := xRec."No. Series";
                "Delegation No" := NoSeriesMgt.GetNextNo("No. Series", 0D);
            end else
                NoSeriesMgt.TestManual(SSetUp."Delegation Nos");
        END;
    end;
}
