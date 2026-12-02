tableextension 50028 "Standard Purchase Code Ext" extends "Standard Purchase Code"
{
    fields
    {
        field(70014; "Department Code"; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Department), "Direct Reports To" = field("Directorate Code"));
            DataClassification = ToBeClassified;
        }
        field(70018; "Directorate Code"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Directorate));
            DataClassification = ToBeClassified;
        }
        field(70019; Division; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const("Division/Section"), "Direct Reports To" = field("Department Code"));
            DataClassification = ToBeClassified;
        }
        field(70020; Job; Code[50])
        {
            TableRelation = Job;
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            var
                JobRec: Record Job;
            begin
                /*IF JobRec.GET(Job) THEN BEGIN
                  "Job Name":=JobRec.Description;
                  Approver:=JobRec."Project Manager";

                END;
                */
            end;
        }
        field(70042; "Requisition Template ID"; Code[30])
        {
            TableRelation = "Purchase Requisition Template".Code;
            DataClassification = ToBeClassified;
        }
        field(70046; "Procurement Plan ID"; Code[10])
        {
            TableRelation = "Procurement Plan".Code;
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70047; "Procurement Plan Entry No"; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            begin
                 PPlanEntry.RESET;
                  PPlanEntry.SETRANGE("Entry No.","Procurement Plan Entry No");
                 IF PPlanEntry.FIND('-') THEN BEGIN
                   "PP Planning Category":=PPlanEntry."Planning Category";
                   "PP Funding Source ID":=PPlanEntry."Funding Source ID";
                   "PP Total Budget":=PPlanEntry."Available Procurement Budget";
                   "PP Total Actual Costs":=PPlanEntry."Total Actual Costs";
                   "PP Total Commitments":=PPlanEntry."Total Purchase Commitments";
                   "PP Solicitation Type":=PPlanEntry."Solicitation Type";
                   "PP Procurement Method":=PPlanEntry."Procurement Method";
                   "PP Preference/Reservation Code":=PPlanEntry."Preference/Reservation Code";


                END;
            end;
        }
        field(70048; "PP Planning Category"; Code[20])
        {
            TableRelation = "Procurement Plan Entry"."Planning Category";
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70049; "PP Funding Source ID"; Code[20])
        {
            TableRelation = "Funding Source".Code;
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70050; "PP Total Budget"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70051; "PP Total Actual Costs"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70052; "PP Total Commitments"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70053; "PP Total Available Budget"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70054; "Stage 1 EOI Invitation"; Code[30])
        {
            TableRelation = "Request For Information";
            DataClassification = ToBeClassified;
        }
        field(70055; "Prebid Meeting Address"; Text[60])
        {
            DataClassification = ToBeClassified;
        }
        field(70056; "Prebid Meeting Register ID"; Code[30])
        {
            TableRelation = "IFS Prebid Register";
            DataClassification = ToBeClassified;
        }
        field(70057; "Date/Time Published"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(70058; "Cancelled By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70060; "PP Solicitation Type"; Code[30])
        {
            TableRelation = "Solicitation Type".Code;
            DataClassification = ToBeClassified;
        }
        field(70061; "PP Procurement Method"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Open Tender,RFQ,RFP,Two-Stage Tender,Design Competition Tender,Restricted Tender,Direct Procurement,Low Value Procurement,Force Account,Framework Agreement,Reverse Auction';
            OptionMembers = " ","Open Tender",RFQ,RFP,"Two-Stage Tender","Design Competition Tender","Restricted Tender","Direct Procurement","Low Value Procurement","Force Account","Framework Agreement","Reverse Auction";
        }
        field(70062; "PP Preference/Reservation Code"; Code[10])
        {
            TableRelation = "Special Vendor Category".Code;
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70066; "Bid Selection Method"; Code[20])
        {
            TableRelation = "Bid Selection Method".Code;
            DataClassification = ToBeClassified;
        }
        field(70067; "Job Task No."; Code[20])
        {
            TableRelation = "Job Task"."Job Task No." where("Job No." = field(Job), "Job Task Type" = const(Posting), "Directorate Code" = field("Directorate Code"), "Department Code" = field("Department Code"));
            DataClassification = ToBeClassified;
            Caption = 'Job Task No.';
            Editable = false;

            trigger OnValidate()
            begin
                /*
                TESTFIELD("Receipt No.",'');

                IF "Job Task No." <> xRec."Job Task No." THEN BEGIN
                  VALIDATE("Job Planning Line No.",0);
                  IF "Document Type" = "Document Type"::Order THEN
                    TESTFIELD("Quantity Received",0);
                END;

                IF "Job Task No." = '' THEN BEGIN
                  CLEAR(JobJnlLine);
                  "Job Line Type" := "Job Line Type"::" ";
                  UpdateJobPrices;
                  EXIT;
                END;

                JobSetCurrencyFactor;
                IF JobTaskIsSet THEN BEGIN
                  CreateTempJobJnlLine(TRUE);
                  UpdateJobPrices;
                END;
                UpdateDimensionsFromJobTask;

                */
            end;
        }
        field(70068; "Sent Cancellation Secret Code"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70154; "Sealed Bids (Technical)"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70155; "Sealed Bids (Financial)"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70156; "Bid Opening Register"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70157; "Finance Opening Register"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70158; "Finance Bid Opening Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Procurement Method"; Option)
        {
            // Field ID 4 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            OptionCaption = ',Open Tender,RFQ,RFP,Two-Stage Tender,Design Competition Tender,Restricted Tender,Direct Procurement,Low Value Procurement,Force Account,Framework Agreement,Reverse Auction,Public Private Partnership';
            OptionMembers = " ","Open Tender",RFQ,RFP,"Two-Stage Tender","Design Competition Tender","Restricted Tender","Direct Procurement","Low Value Procurement","Force Account","Framework Agreement","Reverse Auction","Public Private Partnership";
        }
        field(50005; "Solicitation Type"; Code[30])
        {
            // Field ID 5 in the C/AL database (outside the extension ID range).
            TableRelation = "Solicitation Type".Code;
            DataClassification = ToBeClassified;
            Description = 'When the Solicitation Type is selcted, the system shall auto-populate the Bid Selection Method and Procurement Method fields';
        }
        field(50006; "External Document No"; Code[50])
        {
            // Field ID 6 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50007; "Procurement Type"; Code[30])
        {
            // Field ID 7 in the C/AL database (outside the extension ID range).
            TableRelation = "Procurement Types".Code;
            DataClassification = ToBeClassified;
        }
        field(50008; "Procurement Category ID"; Code[50])
        {
            // Field ID 8 in the C/AL database (outside the extension ID range).
            TableRelation = "Procurement Category".Code;
            DataClassification = ToBeClassified;
        }
        field(50009; "Project ID"; Code[20])
        {
            // Field ID 9 in the C/AL database (outside the extension ID range).
            TableRelation = Job;
            DataClassification = ToBeClassified;
        }
        field(50010; "Assigned Procurement Officer"; Code[10])
        {
            // Field ID 10 in the C/AL database (outside the extension ID range).
            TableRelation = "Salesperson/Purchaser".Code where("Role Type" = const("Procurement Officer"));
            DataClassification = ToBeClassified;
            Description = 'Used to record the assigned Procurement Officer. Mapped to Sales Person/Purchaser table (Filter Role type: Procurement Officer)';
        }
        field(50011; "Road Code"; Code[20])
        {
            // Field ID 11 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Roads.RESET;
                Roads.SETRANGE("No.","Road Code");
                IF Roads.FINDSET THEN
                  "Road Link Name":=Roads.Description
            end;
        }
        field(50012; "Road Link Name"; Text[150])
        {
            // Field ID 12 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50013; "Constituency ID"; Code[40])
        {
            // Field ID 13 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50014; "Requesting Region"; Code[30])
        {
            // Field ID 14 in the C/AL database (outside the extension ID range).
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Region));
            DataClassification = ToBeClassified;
        }
        field(50015; "Requesting Directorate"; Code[30])
        {
            // Field ID 15 in the C/AL database (outside the extension ID range).
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Directorate));
            DataClassification = ToBeClassified;
        }
        field(50016; "Requesting Department"; Code[30])
        {
            // Field ID 16 in the C/AL database (outside the extension ID range).
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = const(Department), "Direct Reports To" = field("Requesting Directorate"));
            DataClassification = ToBeClassified;
        }
        field(50017; "Engineer Estimate (LCY)"; Decimal)
        {
            // Field ID 17 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Description = 'This field is based on estimates for Works that usuallly guide bidders/contarctors in specialized industries such as Road construction';
        }
        field(50018; "Tender Name"; Text[100])
        {
            // Field ID 18 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50019; "Tender Summary"; Text[250])
        {
            // Field ID 19 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50020; "Document Date"; Date)
        {
            // Field ID 20 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50021; Status; Option)
        {
            // Field ID 21 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Status';
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
            Editable = true;
        }
        field(50022; Name; Text[100])
        {
            // Field ID 22 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Name';
        }
        field(50023; "Name 2"; Text[50])
        {
            // Field ID 23 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Name 2';
        }
        field(50024; Address; Text[100])
        {
            // Field ID 24 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Address';
        }
        field(50025; "Address 2"; Text[50])
        {
            // Field ID 25 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Address 2';
        }
        field(50026; "Post Code"; Code[20])
        {
            // Field ID 26 in the C/AL database (outside the extension ID range).
            TableRelation = if ("Country/Region Code" = const('')) "Post Code" else if ("Country/Region Code" = filter(<> '')) "Post Code" where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            DataClassification = ToBeClassified;
            Caption = 'Post Code';

            trigger OnValidate()
            begin
                PostCode.ValidatePostCode(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;

            trigger OnLookup()
            begin
                PostCode.LookupPostCode(City,"Post Code",County,"Country/Region Code");
            end;
        }
        field(50027; City; Text[30])
        {
            // Field ID 27 in the C/AL database (outside the extension ID range).
            TableRelation = if ("Country/Region Code" = const('')) "Post Code".City else if ("Country/Region Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            DataClassification = ToBeClassified;
            Caption = 'City';

            trigger OnValidate()
            begin
                PostCode.ValidateCity(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;

            trigger OnLookup()
            begin
                PostCode.LookupPostCode(City,"Post Code",County,"Country/Region Code");
            end;
        }
        field(50028; "Country/Region Code"; Code[10])
        {
            // Field ID 28 in the C/AL database (outside the extension ID range).
            TableRelation = "Country/Region";
            DataClassification = ToBeClassified;
            Caption = 'Country/Region Code';

            trigger OnValidate()
            begin
                PostCode.CheckClearPostCodeCityCounty(City,"Post Code",County,"Country/Region Code",xRec."Country/Region Code");
            end;
        }
        field(50029; "Phone No."; Text[30])
        {
            // Field ID 29 in the C/AL database (outside the extension ID range).
            ExtendedDatatype = PhoneNo;
            DataClassification = ToBeClassified;
            Caption = 'Phone No.';

            trigger OnValidate()
            var
                Char: DotNet "System.Char";
                i: Integer;
            begin
                FOR i := 1 TO STRLEN("Phone No.") DO
                  IF Char.IsLetter("Phone No."[i]) THEN
                    ERROR(PhoneNoCannotContainLettersErr);
            end;
        }
        field(50030; "E-Mail"; Text[80])
        {
            // Field ID 30 in the C/AL database (outside the extension ID range).
            ExtendedDatatype = EMail;
            DataClassification = ToBeClassified;
            Caption = 'Email';
            Description = 'Copy default Procurement Email from E-Procurement Setup Table';

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                MailManagement.ValidateEmailAddressField("E-Mail");
            end;
        }
        field(50031; "Tender Box Location Code"; Code[50])
        {
            // Field ID 31 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Tender Box Location Code';
        }
        field(50032; "Bid Charge Code"; Code[30])
        {
            // Field ID 32 in the C/AL database (outside the extension ID range).
            TableRelation = "Bid Charges Schedule".Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IFSfee.RESET;
                IFSfee.SETRANGE(Code,"Bid Charge Code");
                IF IFSfee.FINDSET THEN BEGIN
                  "Bid Charge (LCY)":=IFSfee.Amount
                  END;
            end;
        }
        field(50033; "Bid Charge (LCY)"; Decimal)
        {
            // Field ID 33 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50034; "Bid Charge Bank Code"; Code[20])
        {
            // Field ID 34 in the C/AL database (outside the extension ID range).
            TableRelation = "Bank Account"."No.";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Bank.RESET;
                Bank.SETRANGE("No.","Bid Charge Bank Code");
                IF Bank.FINDSET THEN BEGIN
                  "Bank Name":=Bank.Name;
                  "Bank Account Name":=Bank.Name;
                  "Bid Charge Bank Branch":=Bank."Bank Branch Name";
                  "Bid Charge Bank A/C No":=Bank."Bank Account No.";
                  END;
            end;
        }
        field(50035; "Bank Name"; Text[50])
        {
            // Field ID 35 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50036; "Bank Account Name"; Text[50])
        {
            // Field ID 36 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50037; "Bid Charge Bank Branch"; Text[50])
        {
            // Field ID 37 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50038; "Bid Charge Bank A/C No"; Code[30])
        {
            // Field ID 38 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50039; Published; Boolean)
        {
            // Field ID 39 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50040; "Created by"; Code[50])
        {
            // Field ID 40 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50041; "Submission Start Date"; Date)
        {
            // Field ID 41 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50042; "Submission Start Time"; Time)
        {
            // Field ID 42 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50043; "Submission End Date"; Date)
        {
            // Field ID 43 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Tender Validity Expiry Date":=CALCDATE("Tender Validity Duration","Submission End Date");
                "Bid Security Expiry Date":=CALCDATE("Bid Security Validity Duration","Submission End Date");
            end;
        }
        field(50044; "Submission End Time"; Time)
        {
            // Field ID 44 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50045; "No. of Submission"; Integer)
        {
            // Field ID 45 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50046; "Enforce Mandatory E-Receipt"; Boolean)
        {
            // Field ID 46 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50047; "Bid Document Template"; Code[10])
        {
            // Field ID 47 in the C/AL database (outside the extension ID range).
            TableRelation = "Procurement Document Template"."Template ID";
            DataClassification = ToBeClassified;
        }
        field(50048; "Display Scoring Criteria Vendo"; Boolean)
        {
            // Field ID 48 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50049; "Bid Scoring Template"; Code[30])
        {
            // Field ID 49 in the C/AL database (outside the extension ID range).
            TableRelation = "Bid Scoring Template".Code;
            DataClassification = ToBeClassified;
        }
        field(50050; "Created Date/Time"; DateTime)
        {
            // Field ID 50 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50051; County; Text[30])
        {
            // Field ID 51 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'County';
            CaptionClass = '5,1,' + "Country/Region Code";
        }
        field(50052; "Invitation Notice Type"; Option)
        {
            // Field ID 52 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            OptionCaption = ',Single  Stage Tender,Two Stage Tender,RFQ,Low Value Procurement';
            OptionMembers = " ","Single  Stage Tender","Two Stage Tender",RFQ,"Low Value Procurement";
        }
        field(50053; "Bid Envelop Type"; Option)
        {
            // Field ID 53 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            OptionCaption = '1-Envelop,2-Envelop';
            OptionMembers = "1-Envelop","2-Envelop";
        }
        field(50054; "Sealed Bids"; Boolean)
        {
            // Field ID 54 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50055; "PRN No."; Code[30])
        {
            // Field ID 55 in the C/AL database (outside the extension ID range).
            TableRelation = "Purchase Header"."No." where("Document Type" = const("Purchase Requisition"), Status = const(Released));
            DataClassification = ToBeClassified;
        }
        field(50056; "Bid Submission Method"; Option)
        {
            // Field ID 56 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            OptionCaption = 'Manual Bids,Hybrid (Electronic Summary+Hardcopy Submissions),Fully E-Bid';
            OptionMembers = "Manual Bids","Hybrid (Electronic Summary+Hardcopy Submissions)","Fully E-Bid";
        }
        field(50057; "Lot No."; Code[30])
        {
            // Field ID 57 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Description = 'Field used to track the different Lots for a given tender. On the system, each tender lot shall be created as a separate Tender record but the Lot No used for informational and tracking purposes only';
        }
        field(50058; "LCY Currency Code"; Code[20])
        {
            // Field ID 58 in the C/AL database (outside the extension ID range).
            TableRelation = Currency.Code;
            DataClassification = ToBeClassified;
            Description = 'Linked to General Ledger Setup (LCY Code)';
        }
        field(50059; "Works Category"; Code[20])
        {
            // Field ID 59 in the C/AL database (outside the extension ID range).
            TableRelation = "Works Category".Code;
            DataClassification = ToBeClassified;
        }
        field(50060; "Annual Procurement Plan ID"; Code[30])
        {
            // Field ID 60 in the C/AL database (outside the extension ID range).
            TableRelation = "Procurement Plan".Code;
            DataClassification = ToBeClassified;
            Description = 'Field auto-populated based on selected PP Entry No';
        }
        field(50061; "Procurement Plan Line No."; Code[30])
        {
            // Field ID 61 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Description = 'Field auto-populated based on selected PP Entry No';
        }
        field(50062; "Procurement Plan Entry No1"; Code[30])
        {
            // Field ID 62 in the C/AL database (outside the extension ID range).
            TableRelation = "Procurement Plan Entry"."Entry No.";
            DataClassification = ToBeClassified;
            Description = 'Mapped to Procurement Plan Entry No Table';
        }
        field(50063; "Financial Year Code"; Code[30])
        {
            // Field ID 63 in the C/AL database (outside the extension ID range).
            TableRelation = "Financial Year Code".Code;
            DataClassification = ToBeClassified;
            Description = 'Linked to Procurement Plan.Financial Year Code';
            Editable = false;
        }
        field(50064; "Budget Narration"; Text[100])
        {
            // Field ID 64 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50065; "Available Procurement Budget"; Decimal)
        {
            // Field ID 65 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Available Procurement Budget (LCY)';
            Description = 'Linked to PP ENtry';
        }
        field(50066; "Publish Engineers Estimate"; Boolean)
        {
            // Field ID 66 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Description = 'Used to determine whether the Engineers Estimate should be published or not. When this is being activated, the system checks to ensure that the Estimate is equal to or less than the stated available budget. If it exceeds the budget, the user is notified and an error notification message is generated';
        }
        field(50067; "Procuring Entity Name/Contact"; Text[80])
        {
            // Field ID 67 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50068; "Bid Opening Date"; Date)
        {
            // Field ID 68 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50069; "Bid Opening Time"; Time)
        {
            // Field ID 69 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50070; "Bid Opening Venue"; Code[50])
        {
            // Field ID 70 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50071; "Tender Validity Duration"; Code[10])
        {
            // Field ID 71 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50072; "Tender Validity Expiry Date"; Date)
        {
            // Field ID 72 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50073; "Enforce Mandatory Pre-bid Visi"; Boolean)
        {
            // Field ID 73 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Enforce Mandatory Pre-bid Visit/Meeting';
            Description = 'Enforce Mandatory Pre-bid Visit/Meeting';
        }
        field(50074; "Mandatory Pre-bid Visit Date"; Date)
        {
            // Field ID 74 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50075; "Domestic Bidder Preference"; Boolean)
        {
            // Field ID 75 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50076; "Mandatory Special Group Reserv"; Boolean)
        {
            // Field ID 76 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Mandatory Special Group Reserved';
        }
        field(50077; "Bid/Tender Security Required"; Boolean)
        {
            // Field ID 77 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50078; "Bid Security %"; Decimal)
        {
            // Field ID 78 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(50079; "Bid Security Amount (LCY)"; Decimal)
        {
            // Field ID 79 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50080; "Special Group Bid Security"; Boolean)
        {
            // Field ID 80 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Special Group Bid Security Waiver';
            Description = '[ Waiver]';
        }
        field(50081; "Bid Security Validity Duration"; Code[10])
        {
            // Field ID 81 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50082; "Bid Security Expiry Date"; Date)
        {
            // Field ID 82 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Bid Security Validity Expiry Date';
            Description = 'Bid Security Validity Expiry Date';
            Editable = false;
        }
        field(50083; "Insurance Cover Required"; Boolean)
        {
            // Field ID 83 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50084; "Performance Security Required"; Boolean)
        {
            // Field ID 84 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50085; "Performance Security %"; Decimal)
        {
            // Field ID 85 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Performance Security % (Of Bid Sum)';
            MinValue = 0;
            MaxValue = 100;
            Description = 'Performance Security % (Of Bid Sum)';
        }
        field(50086; "Special Group Performance Secu"; Boolean)
        {
            // Field ID 86 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Special Group Performance Security Waiver';
            Description = 'Special Group Performance Security Waiver';
        }
        field(50087; "Advance Payment Security Req"; Boolean)
        {
            // Field ID 87 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Advance Payment Security Required';
            Description = 'Advance Payment Security Required';
        }
        field(50088; "Advance Payment Security %"; Decimal)
        {
            // Field ID 88 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Advance Payment Security % (Of Bid Sum)';
            MinValue = 0;
            MaxValue = 100;
            Description = 'Advance Payment Security % (Of Bid Sum)';
        }
        field(50089; "Advance Amount Limit %"; Decimal)
        {
            // Field ID 89 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Advance Amount Limit % (Of Bid Sum)';
            MinValue = 0;
            MaxValue = 100;
            Description = 'Advance Amount Limit % (Of Bid Sum)';
        }
        field(50090; "Max Works Kickoff Duration"; Code[10])
        {
            // Field ID 90 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Max Works Kickoff Duration (After Contract/Order)';
            Description = 'Max Works Kickoff Duration (After Contract/Order)';
        }
        field(50091; "Max Works Charter Duration"; Code[10])
        {
            // Field ID 91 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Max Works Charter/Program Duration (After Contract/Order)';
            Description = 'Max Works Charter/Program Duration (After Contract/Order)';
        }
        field(50092; "Max Works Completion Duration"; Code[10])
        {
            // Field ID 92 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Max Works Completion Duration (After Contract/Order';
            Description = 'Max Works Completion Duration (After Contract/Order';
        }
        field(50093; "Payment Terms Code"; Code[20])
        {
            // Field ID 93 in the C/AL database (outside the extension ID range).
            TableRelation = "Payment Terms".Code;
            DataClassification = ToBeClassified;
            Description = 'Used to determine duration within which settlements shall be done for invoiced/completed works (submission of payment certificate for Works). It is linked to the Payment Terms table (T3)';
        }
        field(50094; "Defects Liability Period"; Code[20])
        {
            // Field ID 94 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Description = 'Defects Liability (Warranty) Period';
        }
        field(50095; "Daily Liquidated Dam Unit Cost"; Decimal)
        {
            // Field ID 95 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Daily Liquidated Damages Unit Cost (LCY)';
            Description = 'Daily Liquidated Damages Unit Cost (LCY)';
        }
        field(50096; "Liquidated Damages Limit %"; Decimal)
        {
            // Field ID 96 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Liquidated Damages Limit % (Contract Value)';
            MinValue = 0;
            MaxValue = 100;
            Description = 'Liquidated Damages Limit % (Contract Value)';
        }
        field(50097; "Payment Retention %"; Decimal)
        {
            // Field ID 97 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(50098; "Retention Amount Limit %"; Decimal)
        {
            // Field ID 98 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Retention Amount Limit % (Contract Value)';
            MinValue = 0;
            MaxValue = 100;
            Description = 'Retention Amount Limit % (Contract Value)';
        }
        field(50099; "Min Interim Certificate Amount"; Decimal)
        {
            // Field ID 99 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Minimum Interim Certificate Amount (LCY)';
        }
        field(50100; "Appointer of Bid Arbitrator"; Text[80])
        {
            // Field ID 100 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50101; "Display Scoring Criteria Vend"; Boolean)
        {
            // Field ID 101 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Display Scoring Criteria to Vendors';
            Description = 'Display Scoring Criteria to Vendors';
        }
        field(50102; "Document Status"; Option)
        {
            // Field ID 102 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            OptionCaption = 'Draft,Published,Evaluation,Closed,Cancelled';
            OptionMembers = Draft,Published,Evaluation,Closed,Cancelled;
        }
        field(50103; "Cancel Reason Code"; Code[30])
        {
            // Field ID 103 in the C/AL database (outside the extension ID range).
            TableRelation = "Tender Cancel Reason Code".Code;
            DataClassification = ToBeClassified;
        }
        field(50104; "Parent Invitation No"; Code[20])
        {
            // Field ID 104 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Description = 'It shall be used to track the Parent ITT in case an Addendum has been done. When the user creates an addendum, the system shall require them to map it to the original ITT (System creates a new ITT that references, the original ITT, and then blocks the Parent ITT. A user can view all the Addenda against a Parent ITT)';
        }
        field(50105; "Target Bidder Group"; Option)
        {
            // Field ID 105 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            OptionCaption = 'All Bidders,Local Bidders,International Bidders';
            OptionMembers = "All Bidders","Local Bidders","International Bidders";
        }
        field(50106; "Location Code"; Code[10])
        {
            // Field ID 106 in the C/AL database (outside the extension ID range).
            TableRelation = Location where("Use As In-Transit" = const(false));
            DataClassification = ToBeClassified;
            Caption = 'Location Code';

            trigger OnValidate()
            begin
                /*TestStatusOpen;
                IF ("Location Code" <> xRec."Location Code") AND
                   (xRec."Buy-from Vendor No." = "Buy-from Vendor No.")
                THEN
                  MessageIfPurchLinesExist(FIELDCAPTION("Location Code"));

                UpdateShipToAddress;

                IF "Location Code" = '' THEN BEGIN
                  IF InvtSetup.GET THEN
                    "Inbound Whse. Handling Time" := InvtSetup."Inbound Whse. Handling Time";
                END ELSE BEGIN
                  IF Location.GET("Location Code") THEN;
                  "Inbound Whse. Handling Time" := Location."Inbound Whse. Handling Time";
                END;
                */
            end;
        }
        field(50107; "Responsibility Center"; Code[10])
        {
            // Field ID 107 in the C/AL database (outside the extension ID range).
            TableRelation = "Responsibility Center";
            DataClassification = ToBeClassified;
            Caption = 'Responsibility Center';

            trigger OnValidate()
            begin
                TestStatusOpen;
                IF NOT UserSetupMgt.CheckRespCenter(1,"Responsibility Center") THEN
                  ERROR(
                    Text028,
                    RespCenter.TABLECAPTION,UserSetupMgt.GetPurchasesFilter);

                "Location Code" := UserSetupMgt.GetLocation(1,'',"Responsibility Center");


                UpdateAddress("Responsibility Center");
            end;
        }
        field(50108; "Requisition Product Group"; Option)
        {
            // Field ID 108 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            OptionCaption = 'Goods,Services,Works,Assets';
            OptionMembers = Goods,Services,Works,Assets;
        }
        field(50109; "Language Code"; Code[10])
        {
            // Field ID 109 in the C/AL database (outside the extension ID range).
            TableRelation = Language;
            DataClassification = ToBeClassified;
            Caption = 'Language Code';

            trigger OnValidate()
            begin
                //MessageIfPurchLinesExist(FIELDCAPTION("Language Code"));
            end;
        }
        field(50110; "Purchaser Code"; Code[20])
        {
            // Field ID 110 in the C/AL database (outside the extension ID range).
            TableRelation = "Salesperson/Purchaser";
            DataClassification = ToBeClassified;
            Caption = 'Purchaser Code';

            trigger OnValidate()
            var
                ApprovalEntry: Record "Approval Entry";
            begin
                /*ValidatePurchaserOnPurchHeader(Rec,FALSE,FALSE);

                ApprovalEntry.SETRANGE("Table ID",DATABASE::"Purchase Header");
                ApprovalEntry.SETRANGE("Document Type","Document Type");
                ApprovalEntry.SETRANGE("Document No.","No.");
                ApprovalEntry.SETFILTER(Status,'%1|%2',ApprovalEntry.Status::Created,ApprovalEntry.Status::Open);
                IF NOT ApprovalEntry.ISEMPTY THEN
                  ERROR(Text042,FIELDCAPTION("Purchaser Code"));

                CreateDim(
                  DATABASE::"Salesperson/Purchaser","Purchaser Code",
                  DATABASE::Vendor,"Pay-to Vendor No.",
                  DATABASE::Campaign,"Campaign No.",
                  DATABASE::"Responsibility Center","Responsibility Center");*/
            end;
        }
        field(50111; "No. Series"; Code[10])
        {
            // Field ID 111 in the C/AL database (outside the extension ID range).
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Caption = 'No. Series';
            Editable = false;
        }
        field(50112; "Global Dimension 1 Code"; Code[20])
        {
            // Field ID 112 in the C/AL database (outside the extension ID range).
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            DataClassification = ToBeClassified;
            Caption = 'Department';
            CaptionClass = '1,1,1';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,"Global Dimension 1 Code");

                /*PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");

                IF PurchaseReqDet.FIND('-') THEN BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 1 Code":="Global Dimension 1 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;
                END;

                PurchaseReqDet.VALIDATE(PurchaseReqDet."No."); */
            end;
        }
        field(50113; "Global Dimension 2 Code"; Code[20])
        {
            // Field ID 113 in the C/AL database (outside the extension ID range).
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            DataClassification = ToBeClassified;
            Caption = 'Global Dimension 1 Code';
            CaptionClass = '1,1,2';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,"Global Dimension 1 Code");

                /*PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");

                IF PurchaseReqDet.FIND('-') THEN  BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 2 Code":="Global Dimension 2 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;
                 END;*/
            end;
        }
        field(50114; "Global Dimension 3 Code"; Code[20])
        {
            // Field ID 114 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Global Dimension 3 Code';
            CaptionClass = '1,2,3';

            trigger OnValidate()
            begin
                Dimen:="Global Dimension 3 Code";
                Dimen:=COPYSTR(Dimen, 1, 3);
                "Global Dimension 2 Code":=Dimen;
                Dimens:="Global Dimension 3 Code";
                Dimens:=COPYSTR(Dimens, 1 , 1);
                "Global Dimension 1 Code":=Dimens;

                /*PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");

                IF PurchaseReqDet.FIND('-') THEN BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 3 Code":="Global Dimension 3 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;

                 END;

                {IF "Global Dimension 2 Code" = '' THEN
                  EXIT;
                GetGLSetup;
                ValidateDimValue(GLSetup."Global Dimension 2 Code","Global Dimension 2 Code");

                }  */
            end;
        }
        field(50115; "Primary Tender Submission"; Text[80])
        {
            // Field ID 115 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Primary Tender Submission Address';
            Description = 'Primary Tender Submission Address';
        }
        field(50116; "Primary Engineer Contact"; Text[80])
        {
            // Field ID 116 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Primary Engineer Contact Address';
            Description = 'Primary Engineer Contact Address';
        }
        field(50117; "Cancellation Date"; Date)
        {
            // Field ID 117 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50118; "Cancellation Secret Code"; Code[50])
        {
            // Field ID 118 in the C/AL database (outside the extension ID range).
            ExtendedDatatype = Masked;
            DataClassification = ToBeClassified;
        }
        field(50119; "Bid Opening Committe"; Code[20])
        {
            // Field ID 119 in the C/AL database (outside the extension ID range).
            TableRelation = "IFS Tender Committee"."Document No.";
            DataClassification = ToBeClassified;
        }
        field(50120; "Bid Evaluation Committe"; Code[20])
        {
            // Field ID 120 in the C/AL database (outside the extension ID range).
            TableRelation = "IFS Tender Committee"."Document No.";
            DataClassification = ToBeClassified;
        }
        field(50480; "Dimension Set ID"; Integer)
        {
            // Field ID 480 in the C/AL database (outside the extension ID range).
            TableRelation = "Dimension Set Entry";
            DataClassification = ToBeClassified;
            Caption = 'Dimension Set ID';
            Editable = false;

            trigger OnValidate()
            begin
                DimMgt.UpdateGlobalDimFromDimSetID("Dimension Set ID","Global Dimension 1 Code","Global Dimension 2 Code");
            end;

            trigger OnLookup()
            begin
                ShowDocDim;
            end;
        }
    }

    var
        Bank: Record "Bank Account";
        DimMgt: Codeunit DimensionManagement;
        Dimen: Text;
        Dimens: Text;
        IFSfee: Record "Bid Charges Schedule";
        PPlanEntry: Record "Procurement Plan Entry";
        PhoneNoCannotContainLettersErr: Label 'You cannot enter letters in this field.';
        PostCode: Record "Post Code";
        RespCenter: Record "Responsibility Center";
        Roads: Record "Fixed Asset";
        Text028: Label 'Your identification is set up to process from %1 %2 only.';
        UserSetupMgt: Codeunit "User Setup Management";

    procedure ShowDocDim()
    var
        OldDimSetID: Integer;
    begin
        OldDimSetID := "Dimension Set ID";
        "Dimension Set ID" :=
          DimMgt.EditDimensionSet(
            "Dimension Set ID",STRSUBSTNO('%1 %2','',Code),
            "Global Dimension 1 Code","Global Dimension 2 Code");

        /*IF OldDimSetID <> "Dimension Set ID" THEN BEGIN
          MODIFY;
          IF PurchLinesExist THEN
            UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;*/
    end;

    procedure TestStatusOpen()
    begin



        TESTFIELD(Status,Status::Open);

    end;

    procedure UpdateAddress(Respcode: Code[10])
    var
        Resp: Record "Responsibility Center";
    begin
        Resp.RESET;
        Resp.SETRANGE(Code,Respcode);
        IF Resp.FINDSET THEN BEGIN

        "Procuring Entity Name/Contact":=Resp.Name;
        VALIDATE(Address,Resp.Address);
        VALIDATE("Address 2",Resp."Address 2");
        VALIDATE("Post Code",Resp."Post Code");
        VALIDATE(City,Resp.City);
        VALIDATE("Country/Region Code",Resp."Country/Region Code");
        VALIDATE("Phone No.",Resp."Phone No.");
        VALIDATE("E-Mail",Resp."E-Mail");

        END;
    end;
}
