table 65034 "GFA Opportunity"
{
    DataCaptionFields = "No.", Description;
    Caption = 'Opportunity';
    LookupPageId = "Opportunity List";
    DrillDownPageId = "Opportunity List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';

            trigger OnValidate()
            begin
                IF "No." <> xRec."No." THEN BEGIN
                  RMSetup.GET;
                  NoSeriesMgt.TestManual(RMSetup."Opportunity Nos.");
                  "No. Series" := '';
                END;
            end;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(3; "Salesperson Code"; Code[20])
        {
            TableRelation = "Salesperson/Purchaser";
            Caption = 'Salesperson Code';

            trigger OnValidate()
            var
                Task: Record "To-do";
                Task2: Record "To-do";
                OppEntry: Record "Opportunity Entry";
                Attendee: Record Attendee;
                Window: Dialog;
                TotalRecordsNumber: Integer;
                Counter: Integer;
            begin
                IF ("Salesperson Code" <> xRec."Salesperson Code") AND
                   (xRec."Salesperson Code" <> '') AND
                   ("No." <> '')
                THEN BEGIN
                  TESTFIELD("Salesperson Code");
                  Task.RESET;
                  Task.SETCURRENTKEY("Opportunity No.",Date,Closed);
                  Task.SETRANGE("Opportunity No.","No.");
                  Task.SETRANGE(Closed,FALSE);
                  Task.SETRANGE("Salesperson Code",xRec."Salesperson Code");
                  TotalRecordsNumber := Task.COUNT;
                  Counter := 0;
                  IF Task.FIND('-') THEN
                    IF CONFIRM(ChangeConfirmQst,FALSE,FIELDCAPTION("Salesperson Code")) THEN BEGIN
                      Window.OPEN(Text012 + Text013);
                      Window.UPDATE(2,Text014);
                      REPEAT
                        Counter := Counter + 1;
                        Window.UPDATE(1,ROUND(Counter / TotalRecordsNumber * 10000,1));
                        IF Task.Type = Task.Type::Meeting THEN BEGIN
                          Task.GetMeetingOrganizerTask(Task2);
                          IF Task."Salesperson Code" <> Task2."Salesperson Code" THEN BEGIN
                            Task.VALIDATE("Salesperson Code","Salesperson Code");
                            Task.MODIFY;
                          END;
                          Attendee.RESET;
                          Attendee.SETRANGE("To-do No.",Task2."No.");
                          Attendee.SETRANGE("Attendee No.",xRec."Salesperson Code");
                          Attendee.SETRANGE("Attendee Type",Attendee."Attendee Type"::Salesperson);
                          Attendee.SETRANGE("Attendance Type",Attendee."Attendance Type"::Required,Attendee."Attendance Type"::Optional);
                          IF Attendee.FINDFIRST THEN BEGIN
                            Attendee.VALIDATE("Attendee No.","Salesperson Code");
                            Attendee.MODIFY(TRUE);
                          END;
                        END
                        ELSE BEGIN
                          Task.VALIDATE("Salesperson Code","Salesperson Code");
                          Task.MODIFY(TRUE);
                        END;
                      UNTIL Task.NEXT = 0;
                      Window.CLOSE;
                    END;

                  OppEntry.RESET;
                  OppEntry.SETCURRENTKEY(Active,"Opportunity No.");
                  OppEntry.SETRANGE(Active,TRUE);
                  OppEntry.SETRANGE("Opportunity No.","No.");
                  IF OppEntry.FIND('-') THEN
                    REPEAT
                      OppEntry."Salesperson Code" := "Salesperson Code";
                      OppEntry.MODIFY;
                    UNTIL OppEntry.NEXT = 0;

                  MODIFY;
                END;
            end;
        }
        field(4; "Campaign No."; Code[20])
        {
            TableRelation = Campaign;
            Caption = 'Campaign No.';

            trigger OnValidate()
            var
                Task: Record "To-do";
                OppEntry: Record "Opportunity Entry";
            begin
                IF ("Campaign No." <> xRec."Campaign No.") AND
                   ("No." <> '')
                THEN BEGIN
                  CheckCampaign;
                  SetDefaultSegmentNo;
                  Task.RESET;
                  Task.SETCURRENTKEY("Opportunity No.",Date,Closed);
                  Task.SETRANGE("Opportunity No.","No.");
                  Task.SETRANGE(Closed,FALSE);
                  Task.SETRANGE("Campaign No.",xRec."Campaign No.");
                  IF Task.FIND('-') THEN
                    IF CONFIRM(ChangeConfirmQst,FALSE,FIELDCAPTION("Campaign No.")) THEN
                      REPEAT
                        Task."Campaign No." := "Campaign No.";
                        Task.MODIFY;
                      UNTIL Task.NEXT = 0;

                  OppEntry.RESET;
                  OppEntry.SETCURRENTKEY(Active,"Opportunity No.");
                  OppEntry.SETRANGE(Active,TRUE);
                  OppEntry.SETRANGE("Opportunity No.","No.");
                  IF OppEntry.FIND('-') THEN
                    REPEAT
                      OppEntry."Campaign No." := "Campaign No.";
                      OppEntry.MODIFY;
                    UNTIL OppEntry.NEXT = 0;

                  MODIFY;
                END;
            end;

            trigger OnLookup()
            begin
                LookupCampaigns;
            end;
        }
        field(5; "Contact No."; Code[20])
        {
            TableRelation = Contact;
            Caption = 'Contact No.';

            trigger OnValidate()
            var
                Cont: Record Contact;
                Task: Record "To-do";
                Task2: Record "To-do";
                OppEntry: Record "Opportunity Entry";
                SalesHeader: Record "Sales Header";
                Attendee: Record Attendee;
                Window: Dialog;
                TotalRecordsNumber: Integer;
                Counter: Integer;
            begin
                TESTFIELD("Contact No.");
                Cont.GET("Contact No.");

                IF ("Contact No." <> xRec."Contact No.") AND
                   (xRec."Contact No." <> '') AND
                   ("No." <> '')
                THEN BEGIN
                  CALCFIELDS("Contact Name");
                  IF ("Contact Company No." <> Cont."Company No.") AND
                     (Status <> Status::"Not Started")
                  THEN
                    ERROR(Text009,Cont."No.",Cont.Name);

                  IF ("Sales Document No." <> '') AND ("Sales Document Type" = "Sales Document Type"::Quote) THEN BEGIN
                    SalesHeader.GET(SalesHeader."Document Type"::Quote,"Sales Document No.");
                    IF SalesHeader."Sell-to Contact No." <> "Contact No." THEN BEGIN
                      MODIFY;
                      SalesHeader.SetHideValidationDialog(TRUE);
                      SalesHeader.VALIDATE("Sell-to Contact No.","Contact No.");
                      SalesHeader.MODIFY
                    END
                  END;
                  Task.RESET;
                  Task.SETCURRENTKEY("Opportunity No.",Date,Closed);
                  Task.SETRANGE("Opportunity No.","No.");
                  Task.SETRANGE(Closed,FALSE);
                  Task.SETRANGE("Contact No.",xRec."Contact No.");
                  TotalRecordsNumber := Task.COUNT;
                  Counter := 0;
                  IF Task.FIND('-') THEN
                    IF CONFIRM(ChangeConfirmQst,FALSE,FIELDCAPTION("Contact No.")) THEN BEGIN
                      Window.OPEN(Text012 + Text013);
                      Window.UPDATE(2,Text014);
                      REPEAT
                        Counter := Counter + 1;
                        Window.UPDATE(1,ROUND(Counter / TotalRecordsNumber * 10000,1));
                        IF Task.Type = Task.Type::Meeting THEN BEGIN
                          Task.GetMeetingOrganizerTask(Task2);
                          Task.VALIDATE("Contact No.","Contact No.");
                          Task.MODIFY;
                          Attendee.RESET;
                          Attendee.SETRANGE("To-do No.",Task2."No.");
                          Attendee.SETRANGE("Attendee No.",xRec."Contact No.");
                          Attendee.SETRANGE("Attendee Type",Attendee."Attendee Type"::Contact);
                          IF Attendee.FINDFIRST THEN BEGIN
                            Attendee.VALIDATE("Attendee No.","Contact No.");
                            Attendee.MODIFY(TRUE);
                          END;
                        END ELSE BEGIN
                          Task.VALIDATE("Contact No.","Contact No.");
                          Task.MODIFY(TRUE);
                        END;
                      UNTIL Task.NEXT = 0;
                      Window.CLOSE;
                    END;

                  OppEntry.RESET;
                  OppEntry.SETCURRENTKEY(Active,"Opportunity No.");
                  OppEntry.SETRANGE(Active,TRUE);
                  OppEntry.SETRANGE("Opportunity No.","No.");
                  IF OppEntry.FIND('-') THEN
                    REPEAT
                      OppEntry.VALIDATE("Contact No.","Contact No.");
                      OppEntry.MODIFY;
                    UNTIL OppEntry.NEXT = 0;

                  MODIFY;
                END;

                "Contact Company No." := Cont."Company No.";
                CALCFIELDS("Contact Name","Contact Company Name");
            end;

            trigger OnLookup()
            var
                Cont: Record Contact;
            begin
                IF Cont.GET("Contact No.") AND (Status <> Status::"Not Started") THEN
                  Cont.SETRANGE("Company No.",Cont."Company No.");
                IF PAGE.RUNMODAL(0,Cont) = ACTION::LookupOK THEN BEGIN
                  xRec."Contact No." := "Contact No.";
                  VALIDATE("Contact No.",Cont."No.");
                END;
            end;
        }
        field(6; "Contact Company No."; Code[20])
        {
            TableRelation = Contact where(Type = const(Company));
            Caption = 'Contact Company No.';
        }
        field(7; "Sales Cycle Code"; Code[10])
        {
            TableRelation = "Sales Cycle";
            Caption = 'Sales Cycle Code';

            trigger OnValidate()
            var
                SalesCycle: Record "Sales Cycle";
            begin
                SalesCycle.GET("Sales Cycle Code");
                SalesCycle.TESTFIELD(Blocked,FALSE);
            end;
        }
        field(8; "Sales Document No."; Code[20])
        {
            TableRelation = if ("Sales Document Type" = const(Quote)) "Sales Header"."No." where("Document Type" = const(Quote), "Sell-to Contact No." = field("Contact No.")) else if ("Sales Document Type" = const("Order")) "Sales Header"."No." where("Document Type" = const("Order"), "Sell-to Contact No." = field("Contact No.")) else if ("Sales Document Type" = const("Posted Invoice")) "Sales Invoice Header"."No." where("Sell-to Contact No." = field("Contact No."));
            Caption = 'Sales Document No.';

            trigger OnValidate()
            var
                Opp: Record Opportunity;
                SalesHeader: Record "Sales Header";
            begin
                IF "Sales Document No." = '' THEN BEGIN
                  "Sales Document Type" := "Sales Document Type"::" ";
                  IF xRec."Sales Document Type" = "Sales Document Type"::Quote THEN
                    IF SalesHeader.GET(SalesHeader."Document Type"::Quote,xRec."Sales Document No.") THEN BEGIN
                      SalesHeader."Opportunity No." := '';
                      SalesHeader.MODIFY
                    END
                END ELSE
                  IF "Sales Document No." <> xRec."Sales Document No." THEN BEGIN
                    Opp.RESET;
                    Opp.SETCURRENTKEY("Sales Document Type","Sales Document No.");
                    Opp.SETRANGE("Sales Document Type","Sales Document Type");
                    Opp.SETRANGE("Sales Document No.","Sales Document No.");
                    IF Opp.FINDFIRST THEN
                      IF Opp."No." <> "No." THEN
                        ERROR(Text006,Opp."Sales Document Type",Opp."Sales Document No.",Opp."No.");

                    IF xRec."Sales Document Type" = "Sales Document Type"::Quote THEN
                      IF SalesHeader.GET(SalesHeader."Document Type"::Quote,xRec."Sales Document No.") THEN BEGIN
                        SalesHeader."Opportunity No." := '';
                        SalesHeader.MODIFY
                      END;
                    IF "Sales Document Type" = "Sales Document Type"::Quote THEN
                      IF SalesHeader.GET(SalesHeader."Document Type"::Quote,"Sales Document No.") THEN BEGIN
                        SalesHeader."Opportunity No." := "No.";
                        SalesHeader.MODIFY
                      END
                  END;
            end;
        }
        field(9; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
        }
        field(10; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Not Started,In Progress,Successful,Not Successful';
            OptionMembers = "Not Started","In Progress",Won,Lost;
            Editable = false;
        }
        field(11; Priority; Option)
        {
            InitValue = Normal;
            Caption = 'Priority';
            OptionCaption = 'Low,Normal,High';
            OptionMembers = Low,Normal,High;
        }
        field(12; Closed; Boolean)
        {
            Caption = 'Closed';
            Editable = false;
        }
        field(13; "Date Closed"; Date)
        {
            Caption = 'Date Closed';
            Editable = false;
        }
        field(15; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
            Caption = 'No. Series';
            Editable = false;
        }
        field(16; Comment; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = exist("Rlshp. Mgt. Comment Line" where("Table Name" = const(Opportunity), "No." = field("No.")));
            Caption = 'Comment';
            Editable = false;
        }
        field(17; "Current Sales Cycle Stage"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Opportunity Entry"."Sales Cycle Stage" where("Opportunity No." = field("No."), Active = const(true)));
            Caption = 'Current Sales Cycle Stage';
            BlankZero = true;
            Editable = false;
        }
        field(18; "Estimated Value (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Opportunity Entry"."Estimated Value (LCY)" where("Opportunity No." = field("No."), Active = const(true)));
            Caption = 'Estimated Value (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(19; "Probability %"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Opportunity Entry"."Probability %" where("Opportunity No." = field("No."), Active = const(true)));
            Caption = 'Probability %';
            DecimalPlaces = 1 : 1;
            Editable = false;
        }
        field(20; "Calcd. Current Value (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Opportunity Entry"."Calcd. Current Value (LCY)" where("Opportunity No." = field("No."), Active = const(true)));
            Caption = 'Calcd. Current Value (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(21; "Chances of Success %"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Opportunity Entry"."Chances of Success %" where("Opportunity No." = field("No."), Active = const(true)));
            Caption = 'Chances of Success %';
            DecimalPlaces = 0 : 0;
            Editable = false;
        }
        field(22; "Completed %"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Opportunity Entry"."Completed %" where("Opportunity No." = field("No."), Active = const(true)));
            Caption = 'Completed %';
            DecimalPlaces = 0 : 0;
            Editable = false;
        }
        field(23; "Contact Name"; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Contact.Name where("No." = field("Contact No.")));
            Caption = 'Contact Name';
            Editable = false;
        }
        field(24; "Contact Company Name"; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Contact.Name where("No." = field("Contact Company No.")));
            Caption = 'Contact Company Name';
            Editable = false;
        }
        field(25; "Salesperson Name"; Text[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Salesperson/Purchaser".Name where(Code = field("Salesperson Code")));
            Caption = 'Salesperson Name';
            Editable = false;
        }
        field(26; "Campaign Description"; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Campaign.Description where("No." = field("Campaign No.")));
            Caption = 'Campaign Description';
            Editable = false;
        }
        field(27; "Segment No."; Code[20])
        {
            TableRelation = "Segment Header";
            TestTableRelation = false;
            Caption = 'Segment No.';

            trigger OnValidate()
            begin
                IF ("Segment No." <> xRec."Segment No.") AND ("Segment No." <> '') AND ("Campaign No." <> '') THEN
                  CheckSegmentCampaignNo;
            end;

            trigger OnLookup()
            begin
                LookupSegments;
            end;
        }
        field(28; "Estimated Closing Date"; Date)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Opportunity Entry"."Estimated Close Date" where("Opportunity No." = field("No."), Active = const(true)));
            Caption = 'Estimated Closing Date';
            Editable = false;
        }
        field(29; "Sales Document Type"; Option)
        {
            Caption = 'Sales Document Type';
            OptionCaption = ' ,Quote,Order,Posted Invoice';
            OptionMembers = " ",Quote,"Order","Posted Invoice";

            trigger OnValidate()
            begin
                IF "Sales Document Type" = xRec."Sales Document Type" THEN
                  EXIT;
                IF "Sales Document Type" = "Sales Document Type"::" " THEN
                  VALIDATE("Sales Document No.",'');
            end;
        }
        field(30; "No. of Interactions"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Interaction Log Entry" where("Opportunity No." = field(filter("No.")), Canceled = const(false), Postponed = const(false)));
            Caption = 'No. of Interactions';
            Editable = false;
        }
        field(9501; "Wizard Step"; Option)
        {
            Caption = 'Wizard Step';
            OptionCaption = ' ,1,2,3,4,5,6';
            OptionMembers = " ","1","2","3","4","5","6";
            Editable = false;
        }
        field(9502; "Activate First Stage"; Boolean)
        {
            Caption = 'Activate First Stage';
        }
        field(9503; "Segment Description"; Text[100])
        {
            Caption = 'Segment Description';
        }
        field(9504; "Wizard Estimated Value (LCY)"; Decimal)
        {
            Caption = 'Wizard Estimated Value (LCY)';
            AutoFormatType = 1;
        }
        field(9505; "Wizard Chances of Success %"; Decimal)
        {
            Caption = 'Wizard Chances of Success %';
            DecimalPlaces = 0 : 0;
        }
        field(9506; "Wizard Estimated Closing Date"; Date)
        {
            Caption = 'Wizard Estimated Closing Date';
        }
        field(9507; "Wizard Contact Name"; Text[100])
        {
            Caption = 'Wizard Contact Name';
        }
        field(9508; "Wizard Campaign Description"; Text[100])
        {
            Caption = 'Wizard Campaign Description';
        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Contact Company No.", "Contact No.", Closed)
        {
        }
        key(Key3; "Salesperson Code", Closed)
        {
        }
        key(Key4; "Campaign No.", Closed)
        {
        }
        key(Key5; "Segment No.", Closed)
        {
        }
        key(Key6; "Sales Document Type", "Sales Document No.")
        {
        }
        key(Key7; Description)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", Description, "Creation Date", Status)
        {
        }
    }

    var
        Text000: Label 'You cannot delete this opportunity while it is active.';
        Text001: Label 'You cannot create opportunities on an empty segment.';
        Text002: Label 'Do you want to create an opportunity for all contacts in the %1 segment?';
        Text003: Label 'There is no sales quote that is assigned to this opportunity.';
        Text004: Label 'Sales quote %1 does not exist.';
        Text005: Label 'You cannot assign a sales quote to the %2 record of the %1 while the %2 record of the %1 has no contact company assigned.';
        RMSetup: Record "Marketing Setup";
        Opp: Record "Grant Funding Application";
        RMCommentLine: Record "Rlshp. Mgt. Comment Line";
        SegHeader: Record "Segment Header";
        OppEntry: Record "Opportunity Entry";
        RMCommentLineTmp: Record "Rlshp. Mgt. Comment Line" temporary;
        NoSeriesMgt: Codeunit "No. Series";
        Text006: Label 'Sales %1 %2 is already assigned to opportunity %3.';
        ChangeConfirmQst: Label 'Do you want to change %1 on the related open tasks with the same %1?';
        Text009: Label 'Contact %1 %2 is related to another company.';
        Text011: Label 'A sales quote has already been assigned to this opportunity.';
        Text012: Label 'Current process @1@@@@@@@@@@@@@@@\';
        Text013: Label 'Current status  #2###############';
        Text014: Label 'Updating Tasks';
        Text022: Label 'You must fill in the %1 field.';
        Text023: Label 'You must fill in the contact that is involved in the opportunity.';
        Text024: Label '%1 must be greater than 0.';
        Text025: Label 'The Estimated closing date has to be later than this change';
        ActivateFirstStageQst: Label 'Would you like to activate first stage for this opportunity?';
        SalesCycleNotFoundErr: Label 'Sales Cycle Stage not found.';
        UpdateSalesQuoteWithCustTemplateQst: Label 'Do you want to update the sales quote with a customer template?';

    procedure CreateFromInteractionLogEntry(InteractionLogEntry: Record "Interaction Log Entry")
    begin
        INIT;
        "No." := '';
        "Creation Date" := WORKDATE;
        Description := InteractionLogEntry.Description;
        "Segment No." := InteractionLogEntry."Segment No.";
        "Segment Description" := InteractionLogEntry.Description;
        "Campaign No." := InteractionLogEntry."Campaign No.";
        "Salesperson Code" := InteractionLogEntry."Salesperson Code";
        "Contact No." := InteractionLogEntry."Contact No.";
        "Contact Company No." := InteractionLogEntry."Contact Company No.";
        SetDefaultSalesCycle;
        INSERT(TRUE);
        CopyCommentLinesFromIntLogEntry(InteractionLogEntry);
    end;

    procedure CreateFromSegmentLine(SegmentLine: Record "Segment Line")
    begin
        INIT;
        "No." := '';
        "Creation Date" := WORKDATE;
        Description := SegmentLine.Description;
        "Segment No." := SegmentLine."Segment No.";
        "Segment Description" := SegmentLine.Description;
        "Campaign No." := SegmentLine."Campaign No.";
        "Salesperson Code" := SegmentLine."Salesperson Code";
        "Contact No." := SegmentLine."Contact No.";
        "Contact Company No." := SegmentLine."Contact Company No.";
        SetDefaultSalesCycle;
        INSERT(TRUE);
    end;

    procedure CreateOppFromOpp(var Opp: Record Opportunity)
    var
        Cont: Record Contact;
        SalesPurchPerson: Record "Salesperson/Purchaser";
        Campaign: Record Campaign;
        SegHeader: Record "Segment Header";
        SegLine: Record "Segment Line";
    begin
        DELETEALL;
        INIT;
        "Creation Date" := WORKDATE;
        SetDefaultSalesCycle;
        IF Cont.GET(Opp.GETFILTER("Contact Company No.")) THEN BEGIN
          VALIDATE("Contact No.",Cont."No.");
          "Salesperson Code" := Cont."Salesperson Code";
          SETRANGE("Contact Company No.","Contact No.");
        END;
        IF Cont.GET(Opp.GETFILTER("Contact No.")) THEN BEGIN
          VALIDATE("Contact No.",Cont."No.");
          "Salesperson Code" := Cont."Salesperson Code";
          SETRANGE("Contact No.","Contact No.");
        END;
        IF SalesPurchPerson.GET(Opp.GETFILTER("Salesperson Code")) THEN BEGIN
          "Salesperson Code" := SalesPurchPerson.Code;
          SETRANGE("Salesperson Code","Salesperson Code");
        END;
        IF Campaign.GET(Opp.GETFILTER("Campaign No.")) THEN BEGIN
          "Campaign No." := Campaign."No.";
          "Salesperson Code" := Campaign."Salesperson Code";
          SETRANGE("Campaign No.","Campaign No.");
        END;
        IF SegHeader.GET(Opp.GETFILTER("Segment No.")) THEN BEGIN
          SegLine.SETRANGE("Segment No.",SegHeader."No.");
          IF SegLine.COUNT = 0 THEN
            ERROR(Text001);
          "Segment No." := SegHeader."No.";
          "Campaign No." := SegHeader."Campaign No.";
          "Salesperson Code" := SegHeader."Salesperson Code";
          SETRANGE("Segment No.","Segment No.");
        END;

        StartWizard;
    end;

    local procedure InsertOpportunity(var Opp2: Record "Grant Funding Application"; OppEntry2: Record "GFA Opportunity Entry"; var RMCommentLineTmp: Record "Rlshp. Mgt. Comment Line"; ActivateFirstStage: Boolean)
    var
        SegHeader: Record "Segment Header";
        SegLine: Record "Segment Line";
        SalesCycleStage: Record "Sales Cycle Stage";
        OppEntry: Record "GFA Opportunity Entry";
    begin
        Opp := Opp2;

        /*IF ActivateFirstStage THEN BEGIN
          SalesCycleStage.RESET;
          SalesCycleStage.SETRANGE("Sales Cycle Code",Opp."Sales Cycle Code");
          IF SalesCycleStage.FINDFIRST THEN
            OppEntry2."Sales Cycle Stage" := SalesCycleStage.Stage;
        END;*/

        /*IF SegHeader.GET(GETFILTER("Segment No.")) THEN BEGIN
          SegLine.SETRANGE("Segment No.",SegHeader."No.");
          SegLine.SETFILTER("Contact No.",'<>%1','');
          IF SegLine.FIND('-') THEN BEGIN
            IF CONFIRM(Text002,TRUE,SegHeader."No.") THEN
              REPEAT
                Opp."Contact No." := SegLine."Contact No.";
                Opp."Contact Company No." := SegLine."Contact Company No.";
                CLEAR(Opp."No.");
                Opp.INSERT(TRUE);
                CreateCommentLines(RMCommentLineTmp,Opp."No.");
                IF ActivateFirstStage THEN BEGIN
                  OppEntry.INIT;
                  OppEntry := OppEntry2;
                  OppEntry.InitOpportunityEntry(Opp);
                  OppEntry.InsertEntry(OppEntry,FALSE,TRUE);
                  OppEntry.UpdateEstimates;
                END;
              UNTIL SegLine.NEXT = 0;
          END;
        END ELSE BEGIN
          Opp.INSERT(TRUE);
          CreateCommentLines(RMCommentLineTmp,Opp."No.");
          IF ActivateFirstStage THEN BEGIN
            OppEntry.INIT;
            OppEntry := OppEntry2;
            OppEntry.InitOpportunityEntry(Opp);
            OppEntry.InsertEntry(OppEntry,FALSE,TRUE);
            OppEntry.UpdateEstimates;
          END;
        END;*/
    end;

    procedure UpdateOpportunity()
    var
        TempOppEntry: Record "Opportunity Entry" temporary;
    begin
        // BC29: Opportunity Entry functions only accept the standard Opportunity table
        // IF "No." <> '' THEN
          // TempOppEntry.UpdateOppFromOpp(Rec);
    end;

    procedure CloseOpportunity()
    var
        TempOppEntry: Record "Opportunity Entry" temporary;
    begin
        // BC29: Opportunity Entry functions only accept the standard Opportunity table
        // IF "No." <> '' THEN
          // TempOppEntry.CloseOppFromOpp(Rec);
    end;

    procedure CreateQuote()
    var
        Cont: Record Contact;
        ContactBusinessRelation: Record "Contact Business Relation";
        SalesHeader: Record "Sales Header";
        CustTemplate: Record "Customer Templ.";
        CustTemplateCode: Code[20];
    begin
        Cont.GET("Contact No.");

        IF (Cont.Type = Cont.Type::Person) AND (Cont."Company No." = '') THEN
          ERROR(
            Text005,
            Cont.TABLECAPTION,Cont."No.");

        IF SalesHeader.GET(SalesHeader."Document Type"::Quote,"Sales Document No.") THEN
          ERROR(Text011);

        IF Cont.Type = Cont.Type::Person THEN
          Cont.GET(Cont."Company No.");

        IF Cont.Type = Cont.Type::Company THEN BEGIN
          ContactBusinessRelation.SETRANGE("Contact No.",Cont."No.");
          ContactBusinessRelation.SETRANGE("Link to Table",ContactBusinessRelation."Link to Table"::Customer);
          IF ContactBusinessRelation.ISEMPTY THEN
            IF GUIALLOWED THEN BEGIN
              CustTemplateCode := Cont.ChooseNewCustomerTemplate;
              IF CustTemplateCode <> '' THEN
                Cont.CreateCustomerFromTemplate(CustTemplateCode)
              ELSE
                IF CONFIRM(UpdateSalesQuoteWithCustTemplateQst) THEN
                  IF PAGE.RUNMODAL(0,CustTemplate) = ACTION::LookupOK THEN
                    CustTemplateCode := CustTemplate.Code;
            END;
        END;

        TESTFIELD(Status,Status::"In Progress");

        SalesHeader.SETRANGE("Sell-to Contact No.","Contact No.");
        SalesHeader.INIT;
        SalesHeader."Document Type" := SalesHeader."Document Type"::Quote;
        SalesHeader.INSERT(TRUE);
        SalesHeader.VALIDATE("Salesperson Code","Salesperson Code");
        SalesHeader.VALIDATE("Campaign No.","Campaign No.");
        SalesHeader."Opportunity No." := "No.";
        SalesHeader."Order Date" := GetEstimatedClosingDate;
        SalesHeader."Shipment Date" := SalesHeader."Order Date";
        IF CustTemplateCode <> '' THEN
          SalesHeader.VALIDATE("Sell-to Customer Templ. Code",CustTemplateCode);
        SalesHeader.MODIFY;
        "Sales Document Type" := "Sales Document Type"::Quote;
        "Sales Document No." := SalesHeader."No.";
        MODIFY;

        PAGE.RUN(PAGE::"Sales Quote",SalesHeader);
    end;

    local procedure GetEstimatedClosingDate(): Date
    var
        OppEntry: Record "Opportunity Entry";
    begin
        OppEntry.SETCURRENTKEY(Active,"Opportunity No.");
        OppEntry.SETRANGE(Active,TRUE);
        OppEntry.SETRANGE("Opportunity No.","No.");
        IF OppEntry.FINDFIRST THEN
          EXIT(OppEntry."Estimated Close Date");
    end;

    procedure ShowQuote()
    var
        SalesHeader: Record "Sales Header";
    begin
        IF SalesHeader.GET(SalesHeader."Document Type"::Quote,"Sales Document No.") THEN
          PAGE.RUNMODAL(PAGE::"Sales Quote",SalesHeader);
    end;

    local procedure CreateCommentLines(var RMCommentLineTmp: Record "Rlshp. Mgt. Comment Line"; OppNo: Code[20])
    begin
        IF RMCommentLineTmp.FIND('-') THEN
          REPEAT
            RMCommentLine.INIT;
            RMCommentLine := RMCommentLineTmp;
            RMCommentLine."No." := OppNo;
            RMCommentLine.INSERT;
          UNTIL RMCommentLineTmp.NEXT = 0;
    end;

    local procedure CopyCommentLinesFromIntLogEntry(InteractionLogEntry: Record "Interaction Log Entry")
    var
        RlshpMgtCommentLine: Record "Rlshp. Mgt. Comment Line";
        InterLogEntryCommentLine: Record "Inter. Log Entry Comment Line";
    begin
        InterLogEntryCommentLine.SETRANGE("Entry No.",InteractionLogEntry."Entry No.");
        IF InterLogEntryCommentLine.FINDSET THEN
          REPEAT
            RlshpMgtCommentLine.INIT;
            RlshpMgtCommentLine."Table Name" := RlshpMgtCommentLine."Table Name"::Opportunity;
            RlshpMgtCommentLine."No." := "No.";
            RlshpMgtCommentLine."Line No." := InterLogEntryCommentLine."Line No.";
            RlshpMgtCommentLine.Date := InterLogEntryCommentLine.Date;
            RlshpMgtCommentLine.Code := InterLogEntryCommentLine.Code;
            RlshpMgtCommentLine.Comment := InterLogEntryCommentLine.Comment;
            RlshpMgtCommentLine."Last Date Modified" := InterLogEntryCommentLine."Last Date Modified";
            RlshpMgtCommentLine.INSERT;
          UNTIL InterLogEntryCommentLine.NEXT = 0;
    end;

    local procedure StartWizard()
    var
        Cont: Record Contact;
        Campaign: Record Campaign;
        SegHeader: Record "Segment Header";
    begin
        "Wizard Step" := "Wizard Step"::"1";

        IF Cont.GET(GETFILTER("Contact No.")) THEN
          "Wizard Contact Name" := Cont.Name
        ELSE
          IF Cont.GET(GETFILTER("Contact Company No.")) THEN
            "Wizard Contact Name" := Cont.Name;

        IF Campaign.GET(GETFILTER("Campaign No.")) THEN
          "Wizard Campaign Description" := Campaign.Description;
        IF SegHeader.GET(GETFILTER("Segment No.")) THEN
          "Segment Description" := SegHeader.Description;

        INSERT;
        IF PAGE.RUNMODAL(PAGE::"Create Opportunity",Rec) = ACTION::OK THEN;
    end;

    procedure CheckStatus()
    begin
        IF "Creation Date" = 0D THEN
          ErrorMessage(FIELDCAPTION("Creation Date"));
        IF Description = '' THEN
          ErrorMessage(FIELDCAPTION(Description));

        IF NOT SegHeader.GET(GETFILTER("Segment No.")) THEN
          IF "Contact No." = '' THEN
            ERROR(Text023);
        IF "Salesperson Code" = '' THEN
          ErrorMessage(FIELDCAPTION("Salesperson Code"));
        IF "Sales Cycle Code" = '' THEN
          ErrorMessage(FIELDCAPTION("Sales Cycle Code"));

        IF "Activate First Stage" THEN BEGIN
          IF "Wizard Estimated Value (LCY)" <= 0 THEN
            ERROR(Text024,FIELDCAPTION("Wizard Estimated Value (LCY)"));
          IF "Wizard Chances of Success %" <= 0 THEN
            ERROR(Text024,FIELDCAPTION("Wizard Chances of Success %"));
          IF "Wizard Estimated Closing Date" = 0D THEN
            ErrorMessage(FIELDCAPTION("Wizard Estimated Closing Date"));
          IF "Wizard Estimated Closing Date" < OppEntry."Date of Change" THEN
            ERROR(Text025);
        END;
    end;

    procedure FinishWizard()
    var
        ActivateFirstStage: Boolean;
    begin
        /*"Wizard Step" := Opp."Wizard Step"::" ";
        ActivateFirstStage := "Activate First Stage";
        "Activate First Stage" := FALSE;
        OppEntry."Chances of Success %" := "Wizard Chances of Success %";
        OppEntry."Estimated Close Date" := "Wizard Estimated Closing Date";
        OppEntry."Estimated Value (LCY)" := "Wizard Estimated Value (LCY)";

        "Wizard Chances of Success %" := 0;
        "Wizard Estimated Closing Date" := 0D;
        "Wizard Estimated Value (LCY)" := 0;
        "Segment Description" := '';
        "Wizard Contact Name" := '';
        "Wizard Campaign Description" := '';

        InsertOpportunity(Rec,OppEntry,RMCommentLineTmp,ActivateFirstStage);
        DELETE;
        */
    end;

    local procedure ErrorMessage(FieldName: Text[1024])
    begin
        ERROR(Text022,FieldName);
    end;

    procedure SetComments(var RMCommentLine: Record "Rlshp. Mgt. Comment Line")
    begin
        RMCommentLineTmp.DELETEALL;

        IF RMCommentLine.FINDSET THEN
          REPEAT
            RMCommentLineTmp := RMCommentLine;
            RMCommentLineTmp.INSERT;
          UNTIL RMCommentLine.NEXT = 0;
    end;

    procedure ShowSalesQuoteWithCheck()
    var
        SalesHeader: Record "Sales Header";
    begin
        IF ("Sales Document Type" <> "Sales Document Type"::Quote) OR
           ("Sales Document No." = '')
        THEN
          ERROR(Text003);

        IF NOT SalesHeader.GET(SalesHeader."Document Type"::Quote,"Sales Document No.") THEN
          ERROR(Text004,"Sales Document No.");
        PAGE.RUN(PAGE::"Sales Quote",SalesHeader);
    end;

    procedure SetSegmentFromFilter()
    var
        SegmentNo: Code[20];
    begin
        SegmentNo := GetFilterSegmentNo;
        IF SegmentNo = '' THEN BEGIN
          FILTERGROUP(2);
          SegmentNo := GetFilterSegmentNo;
          FILTERGROUP(0);
        END;
        IF SegmentNo <> '' THEN
          VALIDATE("Segment No.",SegmentNo);
    end;

    local procedure GetFilterSegmentNo(): Code[20]
    begin
        IF GETFILTER("Segment No.") <> '' THEN
          IF GETRANGEMIN("Segment No.") = GETRANGEMAX("Segment No.") THEN
            EXIT(GETRANGEMAX("Segment No."));
    end;

    procedure SetContactFromFilter()
    var
        ContactNo: Code[20];
    begin
        ContactNo := GetFilterContactNo;
        IF ContactNo = '' THEN BEGIN
          FILTERGROUP(2);
          ContactNo := GetFilterContactNo;
          FILTERGROUP(0);
        END;
        IF ContactNo <> '' THEN
          VALIDATE("Contact No.",ContactNo);
    end;

    local procedure GetFilterContactNo(): Code[20]
    begin
        IF (GETFILTER("Contact No.") <> '') AND (GETFILTER("Contact No.") <> '<>''''') THEN
          IF GETRANGEMIN("Contact No.") = GETRANGEMAX("Contact No.") THEN
            EXIT(GETRANGEMAX("Contact No."));
        IF GETFILTER("Contact Company No.") <> '' THEN
          IF GETRANGEMIN("Contact Company No.") = GETRANGEMAX("Contact Company No.") THEN
            EXIT(GETRANGEMAX("Contact Company No."));
    end;

    procedure StartActivateFirstStage()
    var
        SalesCycleStage: Record "Sales Cycle Stage";
        OpportunityEntry: Record "Opportunity Entry";
    begin
        /*IF CONFIRM(ActivateFirstStageQst) THEN BEGIN
          TESTFIELD("Sales Cycle Code");
          TESTFIELD(Status,Status::"Not Started");
          SalesCycleStage.SETRANGE("Sales Cycle Code","Sales Cycle Code");
          IF SalesCycleStage.FINDFIRST THEN BEGIN
            OpportunityEntry.INIT;
            OpportunityEntry."Sales Cycle Stage" := SalesCycleStage.Stage;
            OpportunityEntry."Sales Cycle Stage Description" := SalesCycleStage.Description;
            OpportunityEntry.InitOpportunityEntry(Rec);
            OpportunityEntry.InsertEntry(OpportunityEntry,FALSE,TRUE);
            OpportunityEntry.UpdateEstimates;
          END ELSE
            ERROR(SalesCycleNotFoundErr);
        END;*/
    end;

    procedure SetDefaultSalesCycle()
    var
        SalesCycle: Record "Sales Cycle";
    begin
        RMSetup.GET;
        IF RMSetup."Default Sales Cycle Code" <> '' THEN
          IF SalesCycle.GET(RMSetup."Default Sales Cycle Code") THEN
            IF NOT SalesCycle.Blocked THEN
              "Sales Cycle Code" := RMSetup."Default Sales Cycle Code";
    end;

    local procedure SetDefaultSalesperson()
    var
        UserSetup: Record "User Setup";
    begin
        IF NOT UserSetup.GET(USERID) THEN
          EXIT;

        IF UserSetup."Salespers./Purch. Code" <> '' THEN
          VALIDATE("Salesperson Code",UserSetup."Salespers./Purch. Code");
    end;

    local procedure LookupCampaigns()
    var
        Campaign: Record Campaign;
        Opportunity: Record Opportunity;
    begin
        /*Campaign.SETFILTER("Starting Date",'..%1',"Creation Date");
        Campaign.SETFILTER("Ending Date",'%1..',"Creation Date");
        Campaign.CALCFIELDS(Activated);
        Campaign.SETRANGE(Activated,TRUE);
        IF PAGE.RUNMODAL(0,Campaign) = ACTION::LookupOK THEN BEGIN
          Opportunity := Rec;
          Opportunity.VALIDATE("Campaign No.",Campaign."No.");
          Rec := Opportunity;
        END;*/
    end;

    local procedure LookupSegments()
    var
        SegmentHeader: Record "Segment Header";
    begin
        IF "Campaign No." <> '' THEN
          SegmentHeader.SETRANGE("Campaign No.","Campaign No.");
        IF PAGE.RUNMODAL(0,SegmentHeader) = ACTION::LookupOK THEN
          VALIDATE("Segment No.",SegmentHeader."No.");
    end;

    local procedure CheckCampaign()
    var
        Campaign: Record Campaign;
    begin
        IF "Campaign No." <> '' THEN BEGIN
          Campaign.GET("Campaign No.");
          IF (Campaign."Starting Date" > "Creation Date") OR (Campaign."Ending Date" < "Creation Date") THEN
            FIELDERROR("Campaign No.");
          Campaign.CALCFIELDS(Activated);
          Campaign.TESTFIELD(Activated,TRUE);
        END;
    end;

    local procedure CheckSegmentCampaignNo()
    var
        SegmentHeader: Record "Segment Header";
    begin
        SegmentHeader.GET("Segment No.");
        IF SegmentHeader."Campaign No." <> '' THEN
          SegmentHeader.TESTFIELD("Campaign No.","Campaign No.");
    end;

    local procedure SetDefaultSegmentNo()
    var
        SegmentHeader: Record "Segment Header";
    begin
        "Segment No." := '';
        IF "Campaign No." <> '' THEN BEGIN
          SegmentHeader.SETRANGE("Campaign No.","Campaign No.");
          IF SegmentHeader.FINDFIRST AND (SegmentHeader.COUNT = 1) THEN
            "Segment No." := SegmentHeader."No."
        END;
    end;

    procedure SetCampaignFromFilter()
    var
        CampaignNo: Code[20];
    begin
        CampaignNo := GetFilterCampaignNo;
        IF CampaignNo = '' THEN BEGIN
          FILTERGROUP(2);
          CampaignNo := GetFilterCampaignNo;
          FILTERGROUP(0);
        END;
        IF CampaignNo <> '' THEN
          VALIDATE("Campaign No.",CampaignNo);
    end;

    local procedure GetFilterCampaignNo(): Code[20]
    begin
        IF GETFILTER("Campaign No.") <> '' THEN
          IF GETRANGEMIN("Campaign No.") = GETRANGEMAX("Campaign No.") THEN
            EXIT(GETRANGEMAX("Campaign No."));
    end;

    trigger OnInsert()
    begin
        IF "No." = '' THEN BEGIN
          RMSetup.GET;
          RMSetup.TESTFIELD("Opportunity Nos.");
          if "No." = '' then begin
              "No. Series" := RMSetup."Opportunity Nos.";
              if NoSeriesMgt.AreRelated(RMSetup."Opportunity Nos.", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(RMSetup."Opportunity Nos.");
        END;

        IF "Salesperson Code" = '' THEN
          SetDefaultSalesperson;

        "Creation Date" := WORKDATE;
    end;

    trigger OnDelete()
    var
        OppEntry: Record "Opportunity Entry";
    begin
        IF Status = Status::"In Progress" THEN
          ERROR(Text000);

        RMCommentLine.SETRANGE("Table Name",RMCommentLine."Table Name"::Opportunity);
        RMCommentLine.SETRANGE("No.","No.");
        RMCommentLine.DELETEALL;

        OppEntry.SETCURRENTKEY("Opportunity No.");
        OppEntry.SETRANGE("Opportunity No.","No.");
        OppEntry.DELETEALL;
    end;
}
