table 65035 "GFA Opportunity Entry"
{
    Caption = 'Opportunity Entry';
    LookupPageId = "GFA Opportunity Entries";
    DrillDownPageId = "GFA Opportunity Entries";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Opportunity No."; Code[20])
        {
            TableRelation = "Grant Funding Application";
            Caption = 'Opportunity No.';

            trigger OnValidate()
            var
                OppEntry: Record "GFA Opportunity Entry";
            begin
                OppEntry.SETCURRENTKEY(Active,"Opportunity No.");
                OppEntry.SETRANGE(Active,TRUE);
                OppEntry.SETRANGE("Opportunity No.","Opportunity No.");
                IF OppEntry.FINDFIRST THEN BEGIN
                  "Estimated Value (LCY)" := OppEntry."Estimated Value (LCY)";
                  "Chances of Success %" := OppEntry."Chances of Success %";
                  "Date of Change" := OppEntry."Date of Change";
                  IF OppEntry."Date of Change" > WORKDATE THEN
                    "Date of Change" := OppEntry."Date of Change"
                  ELSE
                    "Date of Change" := WORKDATE;
                  "Estimated Close Date" := OppEntry."Estimated Close Date";
                  "Previous Sales Cycle Stage" := OppEntry."Sales Cycle Stage";
                  "Action Taken" := OppEntry."Action Taken";
                END ELSE
                  "Date of Change" := WORKDATE;
            end;
        }
        field(3; "Sales Cycle Code"; Code[10])
        {
            TableRelation = "Sales Cycle";
            Caption = 'Sales Cycle Code';
        }
        field(4; "Sales Cycle Stage"; Integer)
        {
            TableRelation = "Sales Cycle Stage".Stage where("Sales Cycle Code" = field("Sales Cycle Code"));
            Caption = 'Sales Cycle Stage';
            MinValue = 1;

            trigger OnValidate()
            begin
                IF SalesCycleStage.GET("Sales Cycle Code","Sales Cycle Stage") THEN
                  "Sales Cycle Stage Description" := SalesCycleStage.Description;
            end;
        }
        field(5; "Contact No."; Code[20])
        {
            TableRelation = Contact;
            Caption = 'Contact No.';
        }
        field(6; "Contact Company No."; Code[20])
        {
            TableRelation = Contact where(Type = const(Company));
            Caption = 'Contact Company No.';
        }
        field(7; "Salesperson Code"; Code[20])
        {
            TableRelation = "Salesperson/Purchaser";
            Caption = 'Salesperson Code';
        }
        field(8; "Campaign No."; Code[20])
        {
            TableRelation = Campaign;
            Caption = 'Campaign No.';
        }
        field(9; "Date of Change"; Date)
        {
            Caption = 'Date of Change';
        }
        field(10; Active; Boolean)
        {
            Caption = 'Active';
        }
        field(11; "Date Closed"; Date)
        {
            Caption = 'Date Closed';
        }
        field(12; "Days Open"; Decimal)
        {
            Caption = 'Days Open';
            DecimalPlaces = 0 : 0;
            MinValue = 0;
        }
        field(13; "Action Taken"; Option)
        {
            Caption = 'Action Taken';
            OptionCaption = ' ,Next,Previous,Updated,Jumped,successful,Not Successful';
            OptionMembers = " ",Next,Previous,Updated,Jumped,Won,Lost;

            trigger OnValidate()
            begin
                IF "Action Taken" <> xRec."Action Taken" THEN
                  CLEAR("Close Opportunity Code");
            end;
        }
        field(14; "Estimated Value (LCY)"; Decimal)
        {
            Caption = 'Estimated Value (LCY)';
            AutoFormatType = 1;
        }
        field(15; "Calcd. Current Value (LCY)"; Decimal)
        {
            Caption = 'Calcd. Current Value (LCY)';
            AutoFormatType = 1;
        }
        field(16; "Completed %"; Decimal)
        {
            Caption = 'Completed %';
            DecimalPlaces = 0 : 0;
        }
        field(17; "Chances of Success %"; Decimal)
        {
            Caption = 'Chances of Success %';
            DecimalPlaces = 0 : 0;
            MaxValue = 100;
        }
        field(18; "Probability %"; Decimal)
        {
            Caption = 'Probability %';
            DecimalPlaces = 0 : 0;
        }
        field(19; "Close Opportunity Code"; Code[10])
        {
            TableRelation = if ("Action Taken" = const(Won)) "Funding Decision Reasons" where(Type = const(Won)) else if ("Action Taken" = const(Lost)) "Funding Decision Reasons" where(Type = const(Lost));
            Caption = 'Close Opportunity Code';
        }
        field(20; "Previous Sales Cycle Stage"; Integer)
        {
            TableRelation = "Sales Cycle Stage".Stage where("Sales Cycle Code" = field("Sales Cycle Code"));
            Caption = 'Previous Sales Cycle Stage';
        }
        field(21; "Estimated Close Date"; Date)
        {
            Caption = 'Estimated Close Date';
        }
        field(9501; "Wizard Step"; Option)
        {
            Caption = 'Wizard Step';
            OptionCaption = ' ,1,2,3,4,5,6';
            OptionMembers = " ","1","2","3","4","5","6";
            Editable = false;
        }
        field(9502; "Cancel Old To Do"; Boolean)
        {
            Caption = 'Cancel Old Task';
        }
        field(9503; "Action Type"; Option)
        {
            Caption = 'Action Type';
            OptionCaption = ' ,First,Next,Previous,Skip,Update,Jump';
            OptionMembers = " ",First,Next,Previous,Skip,Update,Jump;
        }
        field(9504; "Sales Cycle Stage Description"; Text[100])
        {
            Caption = 'Sales Cycle Stage Description';
        }
        field(9505; Challenges; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(9506; "Lessons Learnt"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(9507; "Mitigating Factors"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Opportunity No.")
        {
        }
        key(Key3; "Contact Company No.", "Contact No.", Active)
        {
            SumIndexFields = "Estimated Value (LCY)", "Calcd. Current Value (LCY)";
        }
        key(Key4; "Campaign No.", Active)
        {
            SumIndexFields = "Estimated Value (LCY)", "Calcd. Current Value (LCY)";
        }
        key(Key5; Active, "Sales Cycle Code", "Sales Cycle Stage", "Estimated Close Date")
        {
            SumIndexFields = "Estimated Value (LCY)", "Calcd. Current Value (LCY)", "Days Open";
        }
        key(Key6; Active, "Opportunity No.")
        {
            SumIndexFields = "Estimated Value (LCY)", "Calcd. Current Value (LCY)", "Days Open";
        }
        key(Key7; Active, "Salesperson Code", "Date of Change")
        {
            SumIndexFields = "Estimated Value (LCY)", "Calcd. Current Value (LCY)";
        }
        key(Key8; "Close Opportunity Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Opportunity No.", Active)
        {
        }
        fieldgroup(Brick; "Opportunity No.", "Sales Cycle Stage Description")
        {
        }
    }

    var
        Text000: Label 'You can not create a Customer from contact %1 before you assign a Contact Company No. to the contact.';
        TempSalesCycleStageFirst: Record "Sales Cycle Stage" temporary;
        TempSalesCycleStageNext: Record "Sales Cycle Stage" temporary;
        TempSalesCycleStagePrevious: Record "Sales Cycle Stage" temporary;
        TempSalesCycleStageSkip: Record "Sales Cycle Stage" temporary;
        TempSalesCycleStageUpdate: Record "Sales Cycle Stage" temporary;
        TempSalesCycleStageJump: Record "Sales Cycle Stage" temporary;
        OppEntry: Record "GFA Opportunity Entry";
        SalesCycleStage: Record "Sales Cycle Stage";
        PreviousDateOfChange: Date;
        EntryExists: Boolean;
        Text005: Label 'You cannot go to this stage before you have assigned a sales quote.';
        Text006: Label 'There are no stages in sales cycle %1.';
        Text007: Label 'The Date of Change has to be after last Date of change.';
        Text008: Label '%1 must be greater than 0.';
        Text009: Label 'The Estimated closing date has to be later than this change.';
        Text011: Label 'You must select either Won or Lost.';
        Text012: Label 'Sales (LCY) must be greater than 0.';
        Text013: Label 'You must fill in the %1 field.';

    procedure InsertEntry(var OppEntry: Record "GFA Opportunity Entry"; CancelOldTask: Boolean; CreateNewTask: Boolean)
    var
        OppEntry2: Record "GFA Opportunity Entry";
        EntryNo: Integer;
    begin
        OppEntry2.RESET;
        IF OppEntry2.FINDLAST THEN
          EntryNo := OppEntry2."Entry No."
        ELSE
          EntryNo := 0;
        OppEntry2.SETCURRENTKEY(Active,"Opportunity No.");
        OppEntry2.SETRANGE(Active,TRUE);
        OppEntry2.SETRANGE("Opportunity No.",OppEntry."Opportunity No.");
        IF OppEntry2.FINDFIRST THEN BEGIN
          OppEntry2.Active := FALSE;
          OppEntry2."Days Open" := OppEntry."Date of Change" - OppEntry2."Date of Change";
          OppEntry2.MODIFY;
        END;

        OppEntry2 := OppEntry;
        OppEntry2."Entry No." := EntryNo + 1;
        OppEntry2.Active := TRUE;
        OppEntry2.CreateTask(CancelOldTask,CreateNewTask);
        OppEntry2.INSERT(TRUE);
        OppEntry := OppEntry2;
    end;

    procedure UpdateEstimates()
    var
        SalesCycle: Record "Sales Cycle";
        SalesCycleStage: Record "Sales Cycle Stage";
        Opp: Record "Grant Funding Application";
        SalesHeader: Record "Sales Header";
    begin
        IF SalesCycleStage.GET("Sales Cycle Code","Sales Cycle Stage") THEN BEGIN
          SalesCycle.GET("Sales Cycle Code");
          IF ("Chances of Success %" = 0) AND (SalesCycleStage."Chances of Success %" <> 0) THEN
            "Chances of Success %" := SalesCycleStage."Chances of Success %";
          "Completed %" := SalesCycleStage."Completed %";
          CASE SalesCycle."Probability Calculation" OF
            SalesCycle."Probability Calculation"::Multiply:
              "Probability %" := "Chances of Success %" * "Completed %" / 100;
            SalesCycle."Probability Calculation"::Add:
              "Probability %" := ("Chances of Success %" + "Completed %") / 2;
            SalesCycle."Probability Calculation"::"Chances of Success %":
              "Probability %" := "Chances of Success %";
            SalesCycle."Probability Calculation"::"Completed %":
              "Probability %" := "Completed %";
          END;
          "Calcd. Current Value (LCY)" := "Estimated Value (LCY)" * "Probability %" / 100;
          IF ("Estimated Close Date" = "Date of Change") OR ("Estimated Close Date" = 0D) THEN
            "Estimated Close Date" := CALCDATE(SalesCycleStage."Date Formula","Date of Change");
        END;

        CASE "Action Taken" OF
          "Action Taken"::Won:
            BEGIN
              Opp.GET("Opportunity No.");
             // IF SalesHeader.GET(SalesHeader."Document Type"::Quote,Opp."Sales Document No.") THEN
             //   "Calcd. Current Value (LCY)" := GetSalesDocValue(SalesHeader);

              "Completed %" := 100;
              "Chances of Success %" := 100;
              "Probability %" := 100;
            END;
          "Action Taken"::Lost:
            BEGIN
              "Calcd. Current Value (LCY)" := 0;
              "Completed %" := 100;
              "Chances of Success %" := 0;
              "Probability %" := 0;
            END;
        END;
        MODIFY;
    end;

    procedure CreateTask(CancelOldTask: Boolean; CreateNewTask: Boolean)
    var
        SalesCycleStage: Record "Sales Cycle Stage";
        Task: Record "To-do";
        Opp: Record "Grant Funding Application";
        TempRMCommentLine: Record "Rlshp. Mgt. Comment Line" temporary;
        TempAttendee: Record Attendee temporary;
        TempTaskInteractionLanguage: Record "To-do Interaction Language" temporary;
        TempAttachment: Record Attachment temporary;
    begin
        /*IF CancelOldTask THEN
          Task.CancelOpenTasks("Opportunity No.");

        IF CreateNewTask THEN
          IF SalesCycleStage.GET("Sales Cycle Code","Sales Cycle Stage") THEN
            IF SalesCycleStage."Activity Code" <> '' THEN BEGIN
              Opp.GET("Opportunity No.");
              Task."No." := '';
              Task."Campaign No." := "Campaign No.";
              Task."Segment No." := Opp."Segment No.";
              Task."Salesperson Code" := "Salesperson Code";
              Task.VALIDATE("Contact No.","Contact No.");
              Task."Opportunity No." := "Opportunity No.";
              Task."Opportunity Entry No." := "Entry No.";
              Task.Date := "Date of Change";
              Task.Duration := 1440 * 1000 * 60;
              Task.InsertTask(
                Task,TempRMCommentLine,TempAttendee,
                TempTaskInteractionLanguage,TempAttachment,
                SalesCycleStage."Activity Code",FALSE);
            END;*/
    end;

    procedure GetSalesDocValue(SalesHeader: Record "Sales Header"): Decimal
    var
        TotalSalesLine: Record "Sales Line";
        TotalSalesLineLCY: Record "Sales Line";
        SalesPost: Codeunit "Sales-Post";
        VATAmount: Decimal;
        VATAmountText: Text[30];
        ProfitLCY: Decimal;
        ProfitPct: Decimal;
        TotalAdjCostLCY: Decimal;
    begin
        SalesPost.SumSalesLines(
          SalesHeader,0,TotalSalesLine,TotalSalesLineLCY,
          VATAmount,VATAmountText,ProfitLCY,ProfitPct,TotalAdjCostLCY);
        EXIT(TotalSalesLineLCY.Amount);
    end;

    local procedure TestCust()
    var
        Cont: Record Contact;
        ContBusRel: Record "Contact Business Relation";
    begin
        //Cont.GET("Contact No.");

        /*IF Cont.Type = Cont.Type::Person THEN
          IF NOT Cont.GET(Cont."Company No.") THEN
            ERROR(Text000,Cont."No.");

        ContBusRel.SETRANGE("Contact No.",Cont."No.");
        ContBusRel.SETRANGE("Link to Table",ContBusRel."Link to Table"::Customer);

        IF NOT ContBusRel.FINDFIRST THEN
          Cont.CreateCustomer('');*/
    end;

    procedure InitOpportunityEntry(Opp: Record "Grant Funding Application")
    begin
        VALIDATE("Opportunity No.",Opp."Application No");
        /*"Sales Cycle Code" := Opp."Sales Cycle Code";
        "Contact No." := Opp."Contact No.";
        "Contact Company No." := Opp."Contact Company No.";
        "Salesperson Code" := Opp."Salesperson Code";
        "Campaign No." := Opp."Campaign No.";*/
    end;

    procedure CloseOppFromOpp(var Opp: Record "Grant Funding Application")
    begin
        Opp.TESTFIELD(Closed,FALSE);
        DELETEALL;
        INIT;
        VALIDATE("Opportunity No.",Opp."Application No");
        StartWizard;
    end;

    local procedure StartWizard()
    begin
        INSERT;
        IF PAGE.RUNMODAL(PAGE::"GFA Close Opportunity",Rec) = ACTION::OK THEN;
    end;

    procedure CheckStatus()
    begin
        IF NOT ("Action Taken" IN ["Action Taken"::Won,"Action Taken"::Lost]) THEN
          ERROR(Text011);
        IF "Close Opportunity Code" = '' THEN
          ErrorMessage(FIELDCAPTION("Close Opportunity Code"));
        IF "Date of Change" = 0D THEN
          ErrorMessage(FIELDCAPTION("Date of Change"));
        IF "Action Taken" = "Action Taken"::Won THEN
          IF "Calcd. Current Value (LCY)" <= 0 THEN
            ERROR(Text012);
    end;

    procedure FinishWizard()
    var
        OppEntry: Record "GFA Opportunity Entry";
    begin
        UpdateEstimates;
        OppEntry := Rec;
        InsertEntry(OppEntry,"Cancel Old To Do",FALSE);
        DELETE;
    end;

    local procedure ErrorMessage(FieldName: Text[1024])
    begin
        ERROR(Text013,FieldName);
    end;

    procedure UpdateOppFromOpp(var Opp: Record "Grant Funding Application")
    begin
        Opp.TESTFIELD(Closed,FALSE);
        DELETEALL;
        INIT;
        VALIDATE("Opportunity No.",Opp."Application No");
        /*"Sales Cycle Code" := Opp."Sales Cycle Code";
        "Contact No." := Opp."Contact No.";
        "Contact Company No." := Opp."Contact Company No.";
        "Salesperson Code" := Opp."Salesperson Code";
        "Campaign No." := Opp."Campaign No.";*/

        StartWizard2;
    end;

    local procedure StartWizard2()
    begin
        "Wizard Step" := "Wizard Step"::"1";
        CreateStageList;
        INSERT;
        IF PAGE.RUNMODAL(PAGE::"Update Opportunity",Rec) = ACTION::OK THEN;
    end;

    procedure CheckStatus2()
    begin
        IF "Action Type" = "Action Type"::" " THEN
          ERROR(Text006,"Sales Cycle Code");

        IF EntryExists THEN
          IF "Date of Change" < PreviousDateOfChange THEN
            ERROR(Text007);
        IF "Date of Change" = 0D THEN
          ErrorMessage(FIELDCAPTION("Date of Change"));

        ValidateStage;

        IF "Estimated Value (LCY)" <= 0 THEN
          ERROR(Text008,FIELDCAPTION("Estimated Value (LCY)"));
        IF "Chances of Success %" <= 0 THEN
          ERROR(Text008,FIELDCAPTION("Chances of Success %"));
        IF "Estimated Close Date" = 0D THEN
          ErrorMessage(FIELDCAPTION("Estimated Close Date"));
        IF "Estimated Close Date" < "Date of Change" THEN
          ERROR(Text009);
    end;

    procedure FinishWizard2()
    var
        CreateNewTask: Boolean;
        CancelOldTask: Boolean;
    begin
        /*CancelOldTask := "Cancel Old To Do";
        CreateNewTask := "Action Taken" <> "Action Taken"::Updated;
        "Wizard Step" := "Wizard Step"::" ";
        "Cancel Old To Do" := FALSE;
        UpdateEstimates;
        "Action Type" := "Action Type"::" ";
        "Sales Cycle Stage Description" := '';
        OppEntry := Rec;
        InsertEntry(OppEntry,CancelOldTask,CreateNewTask);
        DELETE;*/
    end;

    procedure WizardActionTypeValidate2()
    var
        Task: Record "To-do";
    begin
        CASE "Action Type" OF
          "Action Type"::First:
            BEGIN
              TempSalesCycleStageFirst.FINDFIRST;
              "Sales Cycle Stage" := TempSalesCycleStageFirst.Stage;
              "Sales Cycle Stage Description" := TempSalesCycleStageFirst.Description;
              "Action Taken" := "Action Taken"::" ";
              "Cancel Old To Do" := FALSE;
            END;
          "Action Type"::Next:
            BEGIN
              TempSalesCycleStageNext.FINDFIRST;
              "Sales Cycle Stage" := TempSalesCycleStageNext.Stage;
              "Sales Cycle Stage Description" := TempSalesCycleStageNext.Description;
              "Action Taken" := "Action Taken"::Next;
            END;
          "Action Type"::Previous:
            BEGIN
              TempSalesCycleStagePrevious.FINDFIRST;
              "Sales Cycle Stage" := TempSalesCycleStagePrevious.Stage;
              "Sales Cycle Stage Description" := TempSalesCycleStagePrevious.Description;
              "Action Taken" := "Action Taken"::Previous;
            END;
          "Action Type"::Skip:
            BEGIN
              TempSalesCycleStageSkip.FINDFIRST;
              "Sales Cycle Stage" := TempSalesCycleStageSkip.Stage;
              "Sales Cycle Stage Description" := TempSalesCycleStageSkip.Description;
              "Action Taken" := "Action Taken"::Jumped;
            END;
          "Action Type"::Update:
            BEGIN
              TempSalesCycleStageUpdate.FINDFIRST;
              "Sales Cycle Stage" := TempSalesCycleStageUpdate.Stage;
              "Sales Cycle Stage Description" := TempSalesCycleStageUpdate.Description;
              "Action Taken" := "Action Taken"::Updated;
              "Cancel Old To Do" := FALSE;
            END;
          "Action Type"::Jump:
            BEGIN
              TempSalesCycleStageJump.FINDLAST;
              "Sales Cycle Stage" := TempSalesCycleStageJump.Stage;
              "Sales Cycle Stage Description" := TempSalesCycleStageJump.Description;
              "Action Taken" := "Action Taken"::Jumped;
            END;
        END;
        Task.RESET;
        Task.SETCURRENTKEY("Opportunity No.");
        Task.SETRANGE("Opportunity No.","Opportunity No.");
        IF Task.FINDFIRST THEN
          "Cancel Old To Do" := FALSE;
        MODIFY;
    end;

    procedure WizardSalesCycleStageValidate2()
    begin
        CASE "Action Type" OF
          "Action Type"::Skip:
            BEGIN
              IF TempSalesCycleStageNext.GET("Sales Cycle Code","Sales Cycle Stage")THEN
                "Action Taken" := "Action Taken"::Next;
              MODIFY;
            END;
          "Action Type"::Jump:
            BEGIN
              IF TempSalesCycleStagePrevious.GET("Sales Cycle Code","Sales Cycle Stage")THEN
                "Action Taken" := "Action Taken"::Previous;
              MODIFY;
            END;
        END;
        ValidateStage;
    end;

    procedure CreateStageList()
    var
        Stop: Boolean;
    begin
        TempSalesCycleStageFirst.DELETEALL;
        TempSalesCycleStageNext.DELETEALL;
        TempSalesCycleStagePrevious.DELETEALL;
        TempSalesCycleStageSkip.DELETEALL;
        TempSalesCycleStageUpdate.DELETEALL;
        TempSalesCycleStageJump.DELETEALL;

        OppEntry.RESET;
        OppEntry.SETCURRENTKEY(Active,"Opportunity No.");
        OppEntry.SETRANGE(Active,TRUE);
        OppEntry.SETRANGE("Opportunity No.","Opportunity No.");
        SalesCycleStage.RESET;
        SalesCycleStage.SETRANGE("Sales Cycle Code","Sales Cycle Code");

        IF OppEntry.FIND('-') THEN BEGIN
          PreviousDateOfChange := OppEntry."Date of Change";
          EntryExists := TRUE;
        END ELSE BEGIN
          PreviousDateOfChange := WORKDATE;
          EntryExists := FALSE;
        END;

        // Option 1 Activate first Stage
        IF NOT OppEntry.FIND('-') THEN
          IF SalesCycleStage.FIND('-') THEN BEGIN
            TempSalesCycleStageFirst := SalesCycleStage;
            TempSalesCycleStageFirst.INSERT;
          END;

        // Option 2 Goto next Stage
        IF OppEntry.FIND('-') THEN
          IF SalesCycleStage.FIND('-') THEN BEGIN
            SalesCycleStage.GET(OppEntry."Sales Cycle Code",OppEntry."Sales Cycle Stage");
            IF SalesCycleStage.FIND('>') THEN BEGIN
              TempSalesCycleStageNext := SalesCycleStage;
              TempSalesCycleStageNext.INSERT;
            END;
            "Sales Cycle Stage" := SalesCycleStage.Stage;
            "Action Taken" := "Action Taken"::Next;
          END;

        // Option 3 Goto Previous Stage
        IF OppEntry.FIND('-') THEN
          IF SalesCycleStage.FIND('-') THEN BEGIN
            SalesCycleStage.GET(OppEntry."Sales Cycle Code",OppEntry."Sales Cycle Stage");
            IF SalesCycleStage.FIND('<') THEN BEGIN
              TempSalesCycleStagePrevious := SalesCycleStage;
              TempSalesCycleStagePrevious.INSERT;
            END;
          END;

        // Option 4 Skip Stages
        IF OppEntry.FIND('-') THEN
          IF SalesCycleStage.FIND('-') THEN BEGIN
            SalesCycleStage.GET(OppEntry."Sales Cycle Code",OppEntry."Sales Cycle Stage");
            IF SalesCycleStage.FIND('>') THEN
              IF SalesCycleStage."Allow Skip" THEN BEGIN
                Stop := FALSE;
                REPEAT
                  TempSalesCycleStageSkip := SalesCycleStage;
                  TempSalesCycleStageSkip.INSERT;
                  Stop := NOT SalesCycleStage."Allow Skip";
                UNTIL (SalesCycleStage.NEXT = 0) OR Stop;
              END;
          END ELSE
            IF SalesCycleStage.FIND('-') THEN
              IF SalesCycleStage."Allow Skip" THEN BEGIN
                Stop := FALSE;
                REPEAT
                  TempSalesCycleStageSkip := SalesCycleStage;
                  TempSalesCycleStageSkip.INSERT;
                  Stop := NOT SalesCycleStage."Allow Skip";
                UNTIL (SalesCycleStage.NEXT = 0) OR Stop;
              END;

        // Option 5 Update Current
        IF OppEntry.FIND('-') THEN
          IF SalesCycleStage.FIND('-') THEN BEGIN
            SalesCycleStage.GET(OppEntry."Sales Cycle Code",OppEntry."Sales Cycle Stage");
            TempSalesCycleStageUpdate := SalesCycleStage;
            TempSalesCycleStageUpdate.INSERT;
          END;

        // Option 6 jump to Previous Stage
        IF OppEntry.FIND('-') THEN
          IF SalesCycleStage.FIND('-') THEN BEGIN
            Stop := FALSE;
            REPEAT
              TempSalesCycleStageJump := SalesCycleStage;
              IF TempSalesCycleStageJump.Stage <> OppEntry."Sales Cycle Stage" THEN
                TempSalesCycleStageJump.INSERT
              ELSE
                Stop := TRUE;
            UNTIL (SalesCycleStage.NEXT = 0) OR Stop;
          END;

        CASE TRUE OF
          NoOfSalesCyclesFirst > 0:
            "Action Type" := "Action Type"::First;
          NoOfSalesCyclesNext > 0:
            "Action Type" := "Action Type"::Next;
          NoOfSalesCyclesUpdate > 0:
            "Action Type" := "Action Type"::Update;
          NoOfSalesCyclesPrev > 0:
            "Action Type" := "Action Type"::Previous;
          NoOfSalesCyclesSkip > 1:
            "Action Type" := "Action Type"::Skip;
          NoOfSalesCyclesJump > 1:
            "Action Type" := "Action Type"::Jump;
        END;
    end;

    local procedure TestQuote()
    var
        Opp: Record "Grant Funding Application";
        SalesHeader: Record "Sales Header";
    begin
        /*Opp.GET("Opportunity No.");
        IF NOT SalesHeader.GET(SalesHeader."Document Type"::Quote,Opp."Sales Document No.") THEN
          ERROR(Text005);*/
    end;

    procedure ValidateStage()
    begin
        CASE "Action Type" OF
          "Action Type"::First:
            TempSalesCycleStageFirst.GET("Sales Cycle Code","Sales Cycle Stage");
          "Action Type"::Next:
            BEGIN;
              TempSalesCycleStageNext.GET("Sales Cycle Code","Sales Cycle Stage");
              IF TempSalesCycleStageNext."Quote Required" THEN
                TestQuote;
            END;
          "Action Type"::Previous:
            TempSalesCycleStagePrevious.GET("Sales Cycle Code","Sales Cycle Stage");
          "Action Type"::Skip:
            BEGIN
              TempSalesCycleStageSkip.GET("Sales Cycle Code","Sales Cycle Stage");
              IF TempSalesCycleStageSkip."Quote Required" THEN
                TestQuote;
            END;
          "Action Type"::Update:
            TempSalesCycleStageUpdate.GET("Sales Cycle Code","Sales Cycle Stage");
          "Action Type"::Jump:
            TempSalesCycleStageJump.GET("Sales Cycle Code","Sales Cycle Stage");
        END;
    end;

    procedure NoOfSalesCyclesFirst(): Integer
    begin
        EXIT(TempSalesCycleStageFirst.COUNT);
    end;

    procedure NoOfSalesCyclesNext(): Integer
    begin
        EXIT(TempSalesCycleStageNext.COUNT);
    end;

    procedure NoOfSalesCyclesPrev(): Integer
    begin
        EXIT(TempSalesCycleStagePrevious.COUNT);
    end;

    procedure NoOfSalesCyclesSkip(): Integer
    begin
        EXIT(TempSalesCycleStageSkip.COUNT);
    end;

    procedure NoOfSalesCyclesUpdate(): Integer
    begin
        EXIT(TempSalesCycleStageUpdate.COUNT);
    end;

    procedure NoOfSalesCyclesJump(): Integer
    begin
        EXIT(TempSalesCycleStageJump.COUNT);
    end;

    procedure ValidateSalesCycleStage()
    begin
        CASE "Action Type" OF
          "Action Type"::First:
            TempSalesCycleStageFirst.GET("Sales Cycle Code","Sales Cycle Stage");
          "Action Type"::Next:
            BEGIN;
              TempSalesCycleStageNext.GET("Sales Cycle Code","Sales Cycle Stage");
              IF TempSalesCycleStageNext."Quote Required" THEN
                TestQuote;
            END;
          "Action Type"::Previous:
            TempSalesCycleStagePrevious.GET("Sales Cycle Code","Sales Cycle Stage");
          "Action Type"::Skip:
            BEGIN
              TempSalesCycleStageSkip.GET("Sales Cycle Code","Sales Cycle Stage");
              IF TempSalesCycleStageSkip."Quote Required" THEN
                TestQuote;
            END;
          "Action Type"::Update:
            TempSalesCycleStageUpdate.GET("Sales Cycle Code","Sales Cycle Stage");
          "Action Type"::Jump:
            TempSalesCycleStageJump.GET("Sales Cycle Code","Sales Cycle Stage");
        END;

        IF SalesCycleStage.GET("Sales Cycle Code","Sales Cycle Stage") THEN
          "Sales Cycle Stage Description" := SalesCycleStage.Description;
    end;

    procedure LookupSalesCycleStage()
    begin
        CASE "Action Type" OF
          "Action Type"::First:
            IF ACTION::LookupOK = PAGE.RUNMODAL(0,TempSalesCycleStageFirst) THEN
              "Sales Cycle Stage" := TempSalesCycleStageFirst.Stage;
          "Action Type"::Next:
            IF ACTION::LookupOK = PAGE.RUNMODAL(0,TempSalesCycleStageNext) THEN
              "Sales Cycle Stage" := TempSalesCycleStageNext.Stage;
          "Action Type"::Previous:
            IF ACTION::LookupOK = PAGE.RUNMODAL(0,TempSalesCycleStagePrevious) THEN
              "Sales Cycle Stage" := TempSalesCycleStagePrevious.Stage;
          "Action Type"::Skip:
            IF ACTION::LookupOK = PAGE.RUNMODAL(0,TempSalesCycleStageSkip) THEN
              "Sales Cycle Stage" := TempSalesCycleStageSkip.Stage;
          "Action Type"::Update:
            IF ACTION::LookupOK = PAGE.RUNMODAL(0,TempSalesCycleStageUpdate) THEN
              "Sales Cycle Stage" := TempSalesCycleStageUpdate.Stage;
          "Action Type"::Jump:
            IF ACTION::LookupOK = PAGE.RUNMODAL(0,TempSalesCycleStageJump) THEN
              "Sales Cycle Stage" := TempSalesCycleStageJump.Stage;
        END;
        VALIDATE("Sales Cycle Stage");
    end;

    trigger OnInsert()
    var
        Opp: Record "Grant Funding Application";
        SalesCycleStage: Record "Sales Cycle Stage";
    begin
        Opp.GET("Opportunity No.");
        CASE "Action Taken" OF
          "Action Taken"::" ",
          "Action Taken"::Next,
          "Action Taken"::Previous,
          "Action Taken"::Updated,
          "Action Taken"::Jumped:
            BEGIN
              IF SalesCycleStage.GET("Sales Cycle Code","Sales Cycle Stage") THEN
                "Sales Cycle Stage Description" := SalesCycleStage.Description;
              IF Opp."Application Status" <>  Opp."Application Status"::InProgress THEN BEGIN
               Opp."Application Status" := Opp."Application Status"::InProgress;
                Opp.MODIFY;
              END;
            END;
          "Action Taken"::Won:
            BEGIN
              TestCust;
              IF Opp."Application Status" <> Opp."Application Status"::Won THEN BEGIN
                Opp."Application Status" :=Opp."Application Status"::Won;
                Opp.Closed := TRUE;
                Opp."Date Closed" := "Date of Change";
                "Date Closed" := "Date of Change";
                "Estimated Close Date" := "Date of Change";
                Opp.MODIFY;
              END;
            END;
          "Action Taken"::Lost:
            IF Opp."Application Status" <> Opp."Application Status"::Lost THEN BEGIN
              Opp."Application Status" := Opp."Application Status"::Lost;
              Opp.Closed := TRUE;
              Opp."Date Closed" := "Date of Change";
              "Date Closed" := "Date of Change";
              "Estimated Close Date" := "Date of Change";
              Opp.MODIFY;
            END;
        END;
    end;
}
