table 69505 "Lead Management"
{
    // BC29: Page 'Missing Page 51516972' is missing
    // LookupPageId = "Missing Page 51516972";
    // BC29: Page 'Missing Page 51516972' is missing
    // DrillDownPageId = "Missing Page 51516972";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';

            trigger OnValidate()
            begin
                IF "No." <> xRec."No." THEN BEGIN
                  LDSetup.GET;
                  NoSeriesMgt.TestManual(LDSetup."Lead Nos");
                  "No. Series" := '';
                END;
            end;
        }
        field(2; Name; Text[50])
        {
            Caption = 'Name';

            trigger OnValidate()
            begin
                //NameBreakdown;
                //ProcessNameChange;
            end;
        }
        field(3; "Search Name"; Code[50])
        {
            Caption = 'Search Name';
        }
        field(4; "Name 2"; Text[50])
        {
            Caption = 'Name 2';
        }
        field(5; Address; Text[50])
        {
            Caption = 'Address';
        }
        field(6; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
        }
        field(7; City; Text[30])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code".City else if ("Country/Region Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'City';

            trigger OnValidate()
            begin
                //PostCode.ValidateCity(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;
        }
        field(9; "Phone No."; Text[30])
        {
            ExtendedDatatype = PhoneNo;
            Caption = 'Phone No.';
        }
        field(10; "Telex No."; Text[20])
        {
            Caption = 'Telex No.';
        }
        field(15; "Territory Code"; Code[20])
        {
            TableRelation = Territory;
            Caption = 'Territory Code';
        }
        field(22; "Currency Code"; Code[20])
        {
            TableRelation = Currency;
            Caption = 'Currency Code';
        }
        field(24; "Language Code"; Code[20])
        {
            TableRelation = Language;
            Caption = 'Language Code';
        }
        field(29; "Salesperson Code"; Code[20])
        {
            TableRelation = "Salesperson/Purchaser";
            Caption = 'Salesperson Code';
        }
        field(35; "Country/Region Code"; Code[20])
        {
            TableRelation = "Country/Region";
            Caption = 'Country/Region Code';
        }
        field(38; Comment; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = exist("Rlshp. Mgt. Comment Line" where("Table Name" = const(Contact), "No." = field("No."), "Sub No." = const(0)));
            Caption = 'Comment';
            Editable = false;
        }
        field(54; "Last Date Modified"; Date)
        {
            Caption = 'Last Date Modified';
            Editable = false;
        }
        field(84; "Fax No."; Text[30])
        {
            Caption = 'Fax No.';
        }
        field(85; "Telex Answer Back"; Text[20])
        {
            Caption = 'Telex Answer Back';
        }
        field(86; "VAT Registration No."; Text[20])
        {
            Caption = 'Tax Registration No.';

            trigger OnValidate()
            var
                VATRegNoFormat: Record "VAT Registration No. Format";
                VATRegistrationLogMgt: Codeunit "VAT Registration Log Mgt.";
            begin
                /*IF VATRegNoFormat.Test("VAT Registration No.","Country/Region Code","No.",DATABASE::Contact) THEN
                  IF "VAT Registration No." <> xRec."VAT Registration No." THEN
                    VATRegistrationLogMgt.LogContact(Rec);*/
            end;
        }
        field(89; Picture; Blob)
        {
            Caption = 'Picture';
            Subtype = Bitmap;
        }
        field(91; "Post Code"; Code[20])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code" else if ("Country/Region Code" = filter(<> '')) "Post Code" where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'ZIP Code';

            trigger OnValidate()
            begin
                //PostCode.ValidatePostCode(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;
        }
        field(92; County; Text[30])
        {
            Caption = 'State';
        }
        field(102; "E-Mail"; Text[80])
        {
            ExtendedDatatype = EMail;
            Caption = 'E-Mail';

            trigger OnValidate()
            begin
                IF ("Search E-Mail" = UPPERCASE(xRec."E-Mail")) OR ("Search E-Mail" = '') THEN
                  "Search E-Mail" := "E-Mail";
            end;
        }
        field(103; "Home Page"; Text[80])
        {
            ExtendedDatatype = URL;
            Caption = 'Home Page';
        }
        field(107; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
            Caption = 'No. Series';
        }
        field(5050; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Company,Person';
            OptionMembers = Company,Person;

            trigger OnValidate()
            begin
                /*IF (CurrFieldNo <> 0) AND ("No." <> '') THEN BEGIN
                  TypeChange;
                  MODIFY;
                END;*/
            end;
        }
        field(5051; "Company No."; Code[20])
        {
            TableRelation = Contact where(Type = const(Company));
            Caption = 'Company No.';

            trigger OnValidate()
            var
                Opp: Record Opportunity;
                OppEntry: Record "Opportunity Entry";
                Todo: Record "To-do";
                InteractLogEntry: Record "Interaction Log Entry";
                SegLine: Record "Segment Line";
                SalesHeader: Record "Sales Header";
                OriginalEmail: Text[80];
            begin
                /*IF "Company No." = xRec."Company No." THEN
                  EXIT;

                OriginalEmail := "E-Mail";

                TESTFIELD(Type,Type::Person);

                SegLine.SETCURRENTKEY("Contact No.");
                SegLine.SETRANGE("Contact No.","No.");
                IF SegLine.FINDFIRST THEN
                  ERROR(Text012,FIELDCAPTION("Company No."));

                IF Cont.GET("Company No.") THEN
                  InheritCompanyToPersonData(Cont,xRec."Company No." = '')
                ELSE
                  CLEAR("Company Name");

                IF Cont.GET("No.") THEN BEGIN
                  IF xRec."Company No." <> '' THEN BEGIN
                    Opp.SETCURRENTKEY("Contact Company No.","Contact No.");
                    Opp.SETRANGE("Contact Company No.",xRec."Company No.");
                    Opp.SETRANGE("Contact No.","No.");
                    Opp.MODIFYALL("Contact No.",xRec."Company No.");
                    OppEntry.SETCURRENTKEY("Contact Company No.","Contact No.");
                    OppEntry.SETRANGE("Contact Company No.",xRec."Company No.");
                    OppEntry.SETRANGE("Contact No.","No.");
                    OppEntry.MODIFYALL("Contact No.",xRec."Company No.");
                    Todo.SETCURRENTKEY("Contact Company No.","Contact No.");
                    Todo.SETRANGE("Contact Company No.",xRec."Company No.");
                    Todo.SETRANGE("Contact No.","No.");
                    Todo.MODIFYALL("Contact No.",xRec."Company No.");
                    InteractLogEntry.SETCURRENTKEY("Contact Company No.","Contact No.");
                    InteractLogEntry.SETRANGE("Contact Company No.",xRec."Company No.");
                    InteractLogEntry.SETRANGE("Contact No.","No.");
                    InteractLogEntry.MODIFYALL("Contact No.",xRec."Company No.");
                    ContBusRel.RESET;
                    ContBusRel.SETCURRENTKEY("Link to Table","No.");
                    ContBusRel.SETRANGE("Link to Table",ContBusRel."Link to Table"::Customer);
                    ContBusRel.SETRANGE("Contact No.",xRec."Company No.");
                    SalesHeader.SETCURRENTKEY("Sell-to Customer No.","External Document No.");
                    SalesHeader.SETRANGE("Sell-to Contact No.","No.");
                    IF ContBusRel.FINDFIRST THEN
                      SalesHeader.SETRANGE("Sell-to Customer No.",ContBusRel."No.")
                    ELSE
                      SalesHeader.SETRANGE("Sell-to Customer No.",'');
                    IF SalesHeader.FIND('-') THEN
                      REPEAT
                        SalesHeader."Sell-to Contact No." := xRec."Company No.";
                        IF SalesHeader."Sell-to Contact No." = SalesHeader."Bill-to Contact No." THEN
                          SalesHeader."Bill-to Contact No." := xRec."Company No.";
                        SalesHeader.MODIFY;
                      UNTIL SalesHeader.NEXT = 0;
                    SalesHeader.RESET;
                    SalesHeader.SETCURRENTKEY("Bill-to Contact No.");
                    SalesHeader.SETRANGE("Bill-to Contact No.","No.");
                    SalesHeader.MODIFYALL("Bill-to Contact No.",xRec."Company No.");
                  END ELSE BEGIN
                    Opp.SETCURRENTKEY("Contact Company No.","Contact No.");
                    Opp.SETRANGE("Contact Company No.",'');
                    Opp.SETRANGE("Contact No.","No.");
                    Opp.MODIFYALL("Contact Company No.","Company No.");
                    OppEntry.SETCURRENTKEY("Contact Company No.","Contact No.");
                    OppEntry.SETRANGE("Contact Company No.",'');
                    OppEntry.SETRANGE("Contact No.","No.");
                    OppEntry.MODIFYALL("Contact Company No.","Company No.");
                    Todo.SETCURRENTKEY("Contact Company No.","Contact No.");
                    Todo.SETRANGE("Contact Company No.",'');
                    Todo.SETRANGE("Contact No.","No.");
                    Todo.MODIFYALL("Contact Company No.","Company No.");
                    InteractLogEntry.SETCURRENTKEY("Contact Company No.","Contact No.");
                    InteractLogEntry.SETRANGE("Contact Company No.",'');
                    InteractLogEntry.SETRANGE("Contact No.","No.");
                    InteractLogEntry.MODIFYALL("Contact Company No.","Company No.");
                  END;
                  IF OriginalEmail <> '' THEN
                    "E-Mail" := OriginalEmail;
                  IF CurrFieldNo <> 0 THEN
                    MODIFY;
                END;
                */
            end;
        }
        field(5052; "Company Name"; Text[50])
        {
            Caption = 'Company Name';
            Editable = false;
        }
        field(5053; "Lookup Contact No."; Code[20])
        {
            TableRelation = Contact;
            Caption = 'Lookup Contact No.';
            Editable = false;

            trigger OnValidate()
            begin
                IF Type = Type::Company THEN
                  "Lookup Contact No." := ''
                ELSE
                  "Lookup Contact No." := "No.";
            end;
        }
        field(5054; "First Name"; Text[30])
        {
            Caption = 'First Name';

            trigger OnValidate()
            begin
                /*Name := CalculatedName;
                ProcessNameChange;
                */
            end;
        }
        field(5055; "Middle Name"; Text[30])
        {
            Caption = 'Middle Name';

            trigger OnValidate()
            begin
                /*Name := CalculatedName;
                ProcessNameChange;*/
            end;
        }
        field(5056; Surname; Text[30])
        {
            Caption = 'Surname';

            trigger OnValidate()
            begin
                /*Name := CalculatedName;
                ProcessNameChange;
                */
            end;
        }
        field(5058; "Job Title"; Text[30])
        {
            Caption = 'Job Title';
        }
        field(5059; Initials; Text[30])
        {
            Caption = 'Initials';
        }
        field(5060; "Extension No."; Text[30])
        {
            Caption = 'Extension No.';
        }
        field(5061; "Mobile Phone No."; Text[30])
        {
            ExtendedDatatype = PhoneNo;
            Caption = 'Mobile Phone No.';
        }
        field(5062; Pager; Text[30])
        {
            Caption = 'Pager';
        }
        field(5063; "Organizational Level Code"; Code[20])
        {
            TableRelation = "Organizational Level";
            Caption = 'Organizational Level Code';
        }
        field(5064; "Exclude from Segment"; Boolean)
        {
            Caption = 'Exclude from Segment';
        }
        field(5065; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
            Caption = 'Date Filter';
        }
        field(5066; "Next Action Date"; Date)
        {
            FieldClass = FlowField;
            CalcFormula = min("Meetings Schedule"."Meeting Date" where("Lead No" = field("No."), "Meeting Status" = filter(Due)));
            Caption = 'Next To-do Date';
            Editable = false;
        }
        field(5067; "Last Date Attempted"; Date)
        {
            FieldClass = FlowField;
            CalcFormula = max("Interaction Log Entry".Date where("Contact Company No." = field("Company No."), "Contact No." = field(filter("Lookup Contact No.")), "Initiated By" = const(Us), Postponed = const(false)));
            Caption = 'Last Date Attempted';
            Editable = false;
        }
        field(5068; "Date of Last Interaction"; Date)
        {
            FieldClass = FlowField;
            CalcFormula = max("Meetings Schedule"."Meeting Date" where("Lead No" = field("No."), "Meeting Status" = filter(Done)));
            Caption = 'Date of Last Interaction';
            Editable = false;
        }
        field(5069; "No. of Job Responsibilities"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Contact Job Responsibility" where("Contact No." = field("No.")));
            Caption = 'No. of Job Responsibilities';
            Editable = false;
        }
        field(5070; "No. of Industry Groups"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Contact Industry Group" where("Contact No." = field("Company No.")));
            Caption = 'No. of Industry Groups';
            Editable = false;
        }
        field(5071; "No. of Business Relations"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Contact Business Relation" where("Contact No." = field("Company No.")));
            Caption = 'No. of Business Relations';
            Editable = false;
        }
        field(5072; "No. of Mailing Groups"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Contact Mailing Group" where("Contact No." = field("No.")));
            Caption = 'No. of Mailing Groups';
            Editable = false;
        }
        field(5073; "External ID"; Code[20])
        {
            Caption = 'External ID';
        }
        field(5074; "No. of Interactions"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Interaction Log Entry" where("Contact Company No." = field(filter("Company No.")), Canceled = const(false), "Contact No." = field(filter("Lookup Contact No.")), Date = field("Date Filter"), Postponed = const(false)));
            Caption = 'No. of Interactions';
            Editable = false;
        }
        field(5076; "Cost (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Interaction Log Entry"."Cost (LCY)" where("Contact Company No." = field("Company No."), Canceled = const(false), "Contact No." = field(filter("Lookup Contact No.")), Date = field("Date Filter"), Postponed = const(false)));
            Caption = 'Cost ($)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(5077; "Duration (Min.)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Interaction Log Entry"."Duration (Min.)" where("Contact Company No." = field("Company No."), Canceled = const(false), "Contact No." = field(filter("Lookup Contact No.")), Date = field("Date Filter"), Postponed = const(false)));
            Caption = 'Duration (Min.)';
            DecimalPlaces = 0 : 0;
            Editable = false;
        }
        field(5078; "No. of Opportunities"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Opportunity Entry" where(Active = const(true), "Contact Company No." = field("Company No."), "Estimated Close Date" = field("Date Filter"), "Contact No." = field(filter("Lookup Contact No.")), "Action Taken" = field("Action Taken Filter")));
            Caption = 'No. of Opportunities';
            Editable = false;
        }
        field(5079; "Estimated Value (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Opportunity Entry"."Estimated Value (LCY)" where(Active = const(true), "Contact Company No." = field("Company No."), "Estimated Close Date" = field("Date Filter"), "Contact No." = field(filter("Lookup Contact No.")), "Action Taken" = field("Action Taken Filter")));
            Caption = 'Estimated Value ($)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(5080; "Calcd. Current Value (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Opportunity Entry"."Calcd. Current Value (LCY)" where(Active = const(true), "Contact Company No." = field("Company No."), "Estimated Close Date" = field("Date Filter"), "Contact No." = field(filter("Lookup Contact No.")), "Action Taken" = field("Action Taken Filter")));
            Caption = 'Calcd. Current Value ($)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(5082; "Opportunity Entry Exists"; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = exist("Opportunity Entry" where(Active = const(true), "Contact Company No." = field("Company No."), "Contact No." = field(filter("Lookup Contact No.")), "Sales Cycle Code" = field("Sales Cycle Filter"), "Sales Cycle Stage" = field("Sales Cycle Stage Filter"), "Salesperson Code" = field("Salesperson Filter"), "Campaign No." = field("Campaign Filter"), "Action Taken" = field("Action Taken Filter"), "Estimated Value (LCY)" = field("Estimated Value Filter"), "Calcd. Current Value (LCY)" = field("Calcd. Current Value Filter"), "Completed %" = field("Completed % Filter"), "Chances of Success %" = field("Chances of Success % Filter"), "Probability %" = field("Probability % Filter"), "Estimated Close Date" = field("Date Filter"), "Close Opportunity Code" = field("Close Opportunity Filter")));
            Caption = 'Opportunity Entry Exists';
            Editable = false;
        }
        field(5083; "To-do Entry Exists"; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = exist("To-do" where("Contact Company No." = field("Company No."), "Contact No." = field(filter("Lookup Contact No.")), "Team Code" = field("Team Filter"), "Salesperson Code" = field("Salesperson Filter"), "Campaign No." = field("Campaign Filter"), Date = field("Date Filter"), Status = field("To-do Status Filter"), Priority = field("Priority Filter"), Closed = field("To-do Closed Filter")));
            Caption = 'To-do Entry Exists';
            Editable = false;
        }
        field(5084; "Salesperson Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Salesperson/Purchaser";
            Caption = 'Salesperson Filter';
        }
        field(5085; "Campaign Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Campaign;
            Caption = 'Campaign Filter';
        }
        field(5087; "Action Taken Filter"; Option)
        {
            FieldClass = FlowFilter;
            Caption = 'Action Taken Filter';
            OptionCaption = ' ,Next,Previous,Updated,Jumped,Won,Lost';
            OptionMembers = " ",Next,Previous,Updated,Jumped,Won,Lost;
        }
        field(5088; "Sales Cycle Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Sales Cycle";
            Caption = 'Sales Cycle Filter';
        }
        field(5089; "Sales Cycle Stage Filter"; Integer)
        {
            FieldClass = FlowFilter;
            TableRelation = "Sales Cycle Stage".Stage where("Sales Cycle Code" = field("Sales Cycle Filter"));
            Caption = 'Sales Cycle Stage Filter';
        }
        field(5090; "Probability % Filter"; Decimal)
        {
            FieldClass = FlowFilter;
            Caption = 'Probability % Filter';
            DecimalPlaces = 1 : 1;
            MinValue = 0;
            MaxValue = 100;
        }
        field(5091; "Completed % Filter"; Decimal)
        {
            FieldClass = FlowFilter;
            Caption = 'Completed % Filter';
            DecimalPlaces = 1 : 1;
            MinValue = 0;
            MaxValue = 100;
        }
        field(5092; "Estimated Value Filter"; Decimal)
        {
            FieldClass = FlowFilter;
            Caption = 'Estimated Value Filter';
            AutoFormatType = 1;
        }
        field(5093; "Calcd. Current Value Filter"; Decimal)
        {
            FieldClass = FlowFilter;
            Caption = 'Calcd. Current Value Filter';
            AutoFormatType = 1;
        }
        field(5094; "Chances of Success % Filter"; Decimal)
        {
            FieldClass = FlowFilter;
            Caption = 'Chances of Success % Filter';
            DecimalPlaces = 0 : 0;
            MinValue = 0;
            MaxValue = 100;
        }
        field(5095; "To-do Status Filter"; Option)
        {
            FieldClass = FlowFilter;
            Caption = 'To-do Status Filter';
            OptionCaption = 'Not Started,In Progress,Completed,Waiting,Postponed';
            OptionMembers = "Not Started","In Progress",Completed,Waiting,Postponed;
        }
        field(5096; "To-do Closed Filter"; Boolean)
        {
            FieldClass = FlowFilter;
            Caption = 'To-do Closed Filter';
        }
        field(5097; "Priority Filter"; Option)
        {
            FieldClass = FlowFilter;
            Caption = 'Priority Filter';
            OptionCaption = 'Low,Normal,High';
            OptionMembers = Low,Normal,High;
        }
        field(5098; "Team Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Team;
            Caption = 'Team Filter';
        }
        field(5099; "Close Opportunity Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Close Opportunity Code";
            Caption = 'Close Opportunity Filter';
        }
        field(5100; "Correspondence Type"; Option)
        {
            Caption = 'Correspondence Type';
            OptionCaption = ' ,Hard Copy,E-Mail,Fax';
            OptionMembers = " ","Hard Copy","E-Mail",Fax;
        }
        field(5101; "Salutation Code"; Code[20])
        {
            TableRelation = Salutation;
            Caption = 'Salutation Code';
        }
        field(5102; "Search E-Mail"; Code[80])
        {
            Caption = 'Search E-Mail';
        }
        field(5104; "Last Time Modified"; Time)
        {
            Caption = 'Last Time Modified';
        }
        field(5105; "E-Mail 2"; Text[80])
        {
            ExtendedDatatype = EMail;
            Caption = 'E-Mail 2';
        }
        field(5106; status; Option)
        {
            OptionCaption = 'Case,Opportunity';
            OptionMembers = "Case",Opportunity;
        }
        field(5107; "Lead Type"; Option)
        {
            OptionCaption = ',As Member,As Employer,As Non Member,As Others';
            OptionMembers = ".As Member","As Employer","As Non Member","As Others";
        }
        field(5108; "member no"; Code[20])
        {
            TableRelation = Customer;
            Caption = 'Customer No';
        }
        field(5109; "Lost Reasons"; Option)
        {
            OptionCaption = ',price,Timing,Authority,missing feature,usability,unknown,No need,Others';
            OptionMembers = " ",price,Timing,Authority,"missing feature",usability,unknown,"No need",Others;
        }
        field(5110; "Application User"; Code[50])
        {
        }
        field(5111; "Application Date"; Date)
        {
        }
        field(5112; "Application Time"; Time)
        {
        }
        field(5113; "Receive User"; Code[50])
        {
        }
        field(5114; "Receive date"; Date)
        {
        }
        field(5115; "Receive Time"; Time)
        {
        }
        field(5116; "Resolved User"; Code[50])
        {
        }
        field(5117; "Resolved Date"; Date)
        {
        }
        field(5118; "Resolved Time"; Time)
        {
        }
        field(5119; "Caller Reffered To"; Code[50])
        {
            TableRelation = User."User Name";
            Description = 's';

            trigger OnValidate()
            var
                UserMgt: Codeunit "User Management";
            begin
                BC14Compatibility.ValidateUserID("Caller Reffered To");
            end;

            trigger OnLookup()
            var
                UserMgt: Codeunit "User Management";
            begin
                BC14Compatibility.LookupUserID("Caller Reffered To");
            end;
        }
        field(5120; "Received From"; Code[50])
        {
            TableRelation = User."User Name";
        }
        field(5121; "Date Sent"; Date)
        {
        }
        field(5122; "Time Sent"; Time)
        {
        }
        field(5123; "Sent By"; Code[50])
        {
            Description = '//surestep crm';
        }
        field(5124; "ID No"; Code[20])
        {
        }
        field(5125; Description; Text[100])
        {
        }
        field(5126; Converted; Boolean)
        {
        }
        field(68035; "Terms of Employment"; Option)
        {
            OptionMembers = " ",Permanent,Contract,Casual;
        }
        field(68121; "Employment Info"; Option)
        {
            OptionCaption = ' ,Employed,Self-Employed,Contracting,Others';
            OptionMembers = " ",Employed,"Self-Employed",Contracting,Others;
        }
        field(68123; "Others Details"; Text[30])
        {
        }
        field(69167; "Employment Terms"; Option)
        {
            OptionCaption = ' ,Permanent,Casual';
            OptionMembers = " ",Permanent,Casual;
        }
        field(69168; "Employer Type"; Option)
        {
            OptionCaption = ' ,Employed,Business';
            OptionMembers = " ",Employed,Business;
        }
        field(69174; "Employer Address"; Code[20])
        {
        }
        field(69175; "Date of Employment"; Date)
        {
        }
        field(69176; "Position Held"; Code[20])
        {
        }
        field(69177; "Expected Monthly Income"; Decimal)
        {
        }
        field(69178; "Nature Of Business"; Option)
        {
            OptionCaption = 'Sole Proprietorship, Partnership';
            OptionMembers = "Sole Proprietorship"," Partnership";
        }
        field(69179; Industry; Code[20])
        {
        }
        field(69180; "Business Name"; Code[20])
        {
        }
        field(69181; "Physical Business Location"; Code[20])
        {
        }
        field(69182; "Year of Commence"; Date)
        {
        }
        field(69183; "Employer Code"; Code[20])
        {

            trigger OnValidate()
            begin
                /*IF ObjEmployers.GET("Employer Code") THEN BEGIN
                  "Employer Name":=ObjEmployers.Description;
                  END;*/
            end;
        }
        field(69184; "Employer Name"; Code[50])
        {
        }
        field(69185; Department; Code[20])
        {
        }
        field(69188; "Referee Member No"; Code[20])
        {
            TableRelation = Customer."No.";
            Caption = 'Referee Customer No';

            trigger OnValidate()
            begin
                IF Cust.GET("Referee Member No") THEN BEGIN
                  "Referee Name":=Cust.Name;
                  "Referee Mobile Phone No":=Cust."Phone No.";
                  "Referee ID No":=Cust."ID. No.";
                  END;
            end;
        }
        field(69189; "Referee Name"; Code[40])
        {
            Editable = false;
        }
        field(69190; "Referee ID No"; Code[20])
        {
            Editable = false;
        }
        field(69191; "Referee Mobile Phone No"; Code[20])
        {
            Editable = false;
        }
        field(69192; Occupation; Code[30])
        {
        }
        field(69193; "Lead Status"; Option)
        {
            OptionCaption = 'Open,Converted to Opportunity,Closed';
            OptionMembers = Open,"Converted to Opportunity",Closed;
        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        LDSetup: Record "Crm General Setup.";
        NoSeriesMgt: Codeunit "No. Series";
        PostCode: Integer;
        Cust: Record Customer;
}
