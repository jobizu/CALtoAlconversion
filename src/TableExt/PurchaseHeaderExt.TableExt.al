tableextension 50010 "Purchase Header Ext" extends "Purchase Header"
{
    fields
    {
        field(50000; Copied; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Debit Note"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Fully Issued"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Partially Issued"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Cancelled?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Project?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "Send To PM"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Sent By"; Code[50])
        {
            TableRelation = User;
            DataClassification = ToBeClassified;
        }
        field(50008; "Sending Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50009; "Store No"; Code[20])
        {
            // BC29: Table 'Missing Table 0' is missing
            // TableRelation = "Missing Table 0".Field12143624;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                /*
                StoreReqLines.RESET;
                StoreReqLines.SETRANGE(StoreReqLines."Requistion No","Store No");
                IF StoreReqLines.FIND('-') THEN
                BEGIN
                //Find Purchase Lines
                PurchaseLine.RESET;
                PurchaseLine.SETRANGE(PurchaseLine."Document No.","No.");
                //PurchaseLine.SETRANGE(PurchaseLine."Document Type",PurchaseLine."Document Type"::Quote);
                IF PurchaseLine.FIND('-') THEN
                BEGIN
                PurchaseLine.DELETEALL;
                  REPEAT
                    LineNo:=LineNo+1000;
                    PurchaseLine.INIT;
                    PurchaseLine."Line No.":=LineNo;
                    PurchaseLine."Document No.":="No.";
                    PurchaseLine."No.":=StoreReqLines."No.";
                    PurchaseLine."Document Type":=PurchaseLine."Document Type"::Quote;
                    PurchaseLine.Description:=StoreReqLines.Description;
                    PurchaseLine.Quantity:=StoreReqLines.Quantity;
                    PurchaseLine."Unit of Measure":=StoreReqLines."Unit of Measure";
                    PurchaseLine.INSERT;
                  UNTIL StoreReqLines.NEXT=0;
                END ELSE
                BEGIN
                    MESSAGE('NOT FOUND');

                  REPEAT
                    LineNo:=LineNo+10000;
                    PurchaseLine.INIT;
                    PurchaseLine."Line No.":=LineNo;
                    PurchaseLine."Document No.":="No.";
                    PurchaseLine."No.":=StoreReqLines."No.";
                    PurchaseLine."Document Type":=PurchaseLine."Document Type"::Quote;
                    PurchaseLine.Description:=StoreReqLines.Description;
                    PurchaseLine.Quantity:=StoreReqLines.Quantity;
                    PurchaseLine."Unit of Measure":=StoreReqLines."Unit of Measure";

                    PurchaseLine.INSERT;
                  UNTIL StoreReqLines.NEXT=0;

                  END;

                END;

                */
            end;
        }
        field(50010; Replenishment; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50011; Description; Text[250])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                //Ushindi///
                    TESTFIELD(Status,Status::Open);
            end;
        }
        field(50012; "Requisition Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Internal Use,Project,Stock Replenishment,Technical Installation,Technical Maintenance,Stock Return';
            OptionMembers = " ","Internal Use",Project,"Stock Replenishment","Technical Installation","Technical Maintenance","Stock Return";

            trigger OnValidate()
            begin

                 TESTFIELD(Status,Status::Open);
                PurchLine.RESET;
                PurchLine.SETRANGE(PurchLine."Document Type",PurchLine."Document Type"::"Store Requisition");
                PurchLine.SETRANGE(PurchLine."Document No.","No.");

                IF PurchLine.FINDFIRST THEN BEGIN
                ERROR('You must first delete the Requsisition lines below.Please check!!');
                END;

                /*
                //Ensure CTW IRs are either Internal use or Return only..
                //Ushindi...
                IF "ChargeToWork?"=TRUE THEN BEGIN
                 IF ("Requisition Type"<>"Requisition Type"::"Internal Use") AND   ("Requisition Type"<>"Requisition Type"::"Stock Return")
                 THEN ERROR('CTW Requisitions can only be of either Type Internal Use or Return, Please check!');

                END;
                //End ..Ushindi

                */
            end;
        }
        field(50013; "Taken By"; Code[60])
        {
            DataClassification = ToBeClassified;
        }
        field(50014; "Department Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Shortcut Dimension 1 Code")));
            Editable = false;
        }
        field(50015; "Project Name"; Code[60])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Shortcut Dimension 2 Code")));
            Editable = false;
        }
        field(50016; "Valid to Date"; Date)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                UserSetup: Record "User Setup";
            begin
                 /*
                //CMM 271008 CHECK RIGHTS TO CHANGE VALIDITY DATE
                   IF ("Valid to Date" <> xRec."Valid to Date") AND (xRec."Valid to Date"<>0D) THEN BEGIN
                      IF UserSetup.GET(USERID)  THEN
                          IF UserSetup."Extend Purch. Quote/LPO Period" <> TRUE THEN
                            ERROR('You do not have suuficient rights to change the validity date');
                   END;
                //END CMM
                  */
            end;
        }
        field(50017; "Request-By No."; Code[50])
        {
            TableRelation = Employee."No.";
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            begin


                //CAW 240908 EALAYER
                Empl.GET("Request-By No.");
                "Request-By Name":=Empl.FullName;
                "Shortcut Dimension 1 Code":=Empl."Global Dimension 1 Code";
                "Shortcut Dimension 2 Code":=Empl."Global Dimension 2 Code";


                TESTFIELD(Status,Status::Open);
                IF ("Request-By No." <> xRec."Request-By No.") AND
                 (xRec."Request-By No." <>'')
                 THEN BEGIN
                  IF HideValidationDialog THEN
                    ConfirmedCustom := TRUE
                  ELSE
                    ConfirmedCustom := CONFIRM(ConfirmChangeQstCustom,FALSE,FIELDCAPTION("Request-By No."));

                      IF ConfirmedCustom THEN BEGIN
                        PurchLine.SETRANGE("Document Type","Document Type");
                        PurchLine.SETRANGE("Document No.","No.");
                           IF "Request-By No." = '' THEN BEGIN
                             IF NOT PurchLine.ISEMPTY THEN BEGIN
                               ERROR(
                               Text005Custom,
                               FIELDCAPTION("Request-By No."));
                               INIT;
                               PurchSetup.GET;
                              "No. Series" := xRec."No. Series";
                               InitRecord;
                             END;

                               IF xRec."Posting No." <> '' THEN BEGIN
                                  "Posting No. Series" := xRec."Posting No. Series";
                                  "Posting No." := xRec."Posting No.";
                               END;

                               IF ("Document Type" = "Document Type"::"Store Requisition") OR ("Document Type"="Document Type"::"IEC Materials") THEN
                                  PurchLine.SETFILTER("Qty. Requested",'<>0');
                               END;

                            PurchLine.RESET;

                            END ELSE BEGIN
                            Rec := xRec;
                            EXIT;

                           END;
                      END;
            end;
        }
        field(50018; "Request-By Name"; Text[50])
        {
            Editable = false;
        }
        field(50019; "Requester ID"; Code[50])
        {
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            TestTableRelation = false;
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(50020; "Purchase Requisition No."; Code[20])
        {
            Enabled = false;
            DataClassification = ToBeClassified;
        }
        field(50021; "Created Quotes"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50022; "Store Requisition No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50023; "Budgeted  Name"; Code[10])
        {
            TableRelation = "G/L Budget Name";
            DataClassification = ToBeClassified;
        }
        field(50024; "Requisition Expense Group"; Code[10])
        {
            TableRelation = "Gen. Business Posting Group" where("Auto Link Internal Requisition" = const(true));
            DataClassification = ToBeClassified;
            Caption = 'Requisition Expense Group';
            Description = '//Track IR Expense A/C---Used to map to Inv Adj A/c...Ushindi';

            trigger OnValidate()
            begin
                /*
                IF ("Document Type" = "Document Type"::"Store Requisition") OR ("Document Type"="Document Type"::"IEC Materials")  THEN BEGIN
                  IF GenBusPostingGrp.ValidateVatBusPostingGroup(GenBusPostingGrp,"Gen. Bus. Posting Group") THEN BEGIN
                    "VAT Bus. Posting Group" := GenBusPostingGrp."Def. VAT Bus. Posting Group";
                    RecreatePurchLines(FIELDCAPTION("Gen. Bus. Posting Group"));
                     END;
                     END;

                   //Ushindi...Ensure any existing IR lines have to be deleted before changing expense group
                 TESTFIELD(Status,Status::Open);
                PurchLine.RESET;
                PurchLine.SETRANGE(PurchLine."Document Type",PurchLine."Document Type"::"Store Requisition");
                PurchLine.SETRANGE(PurchLine."Document No.","No.");

                IF PurchLine.FINDFIRST THEN BEGIN
                ERROR('You must first delete the Requsisition lines before updating the Expense Group.Please check!!');
                END;

                //Ushindi..>Ensure Gen Business PG is initialized as the Expense Category
                "Gen. Bus. Posting Group":="Requisition Expense Group";
                VALIDATE("Gen. Bus. Posting Group");
                //Ushindi

                //All other purchase documents need vendor gen business posting grp validation
                IF "Document Type" <> "Document Type"::"Store Requisition"  THEN BEGIN
                IF (xRec."Buy-from Vendor No." = "Buy-from Vendor No.") AND
                   (xRec."Gen. Bus. Posting Group" <> "Gen. Bus. Posting Group")
                THEN
                  IF GenBusPostingGrp.ValidateVatBusPostingGroup(GenBusPostingGrp,"Gen. Bus. Posting Group") THEN BEGIN
                    "VAT Bus. Posting Group" := GenBusPostingGrp."Def. VAT Bus. Posting Group";
                    RecreatePurchLines(FIELDCAPTION("Gen. Bus. Posting Group"));
                  END;
                  END;

                //
                */
            end;
        }
        field(50025; "ChargeToWork?"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = '//Track CTW IRs....Ushindi';

            trigger OnValidate()
            begin

                 /*
                 //Ushindi changes.....21st Jan 2015

                //Ensure all CTW IRs have the relevant CTW Expense Group
                TESTFIELD("Requisition Expense Group");
                //CTW IR should not be linked to Stock Replenishment IR Type
                IF "Requisition Type"="Requisition Type"::"Stock Replenishment"
                THEN ERROR('Charge To Work IRs can not be tied to Stock Replenishment Type, Please check!');
                 */
            end;
        }
        field(50027; "Beneficiary Name"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50028; "Beneficiary Address"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50029; "Beneficiary Address 2"; Text[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50030; "Beneficiary City"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50031; "IR External Document No"; Code[35])
        {
            DataClassification = ToBeClassified;
            Description = 'Track External Doc No';
        }
        field(50061; "PO Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,LSO,LPO';
            OptionMembers = " ",LSO,LPO;
        }
        field(50069; "Vote Item"; Code[20])
        {
            TableRelation = "G/L Account";
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50070; "Vote Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("G/L Budget Entry".Amount where("G/L Account No." = field("Vote Item")));
            Editable = false;
        }
        field(50072; "Budget Commitments"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = average("Purchase Line"."Budget Commitments" where("Document No." = field("No.")));
            Editable = false;
        }
        field(51001; "Inspection Team Setup?"; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = exist("Goods & Services Inspection" where("No." = field("No."), "Vendor Shipment No." = field("Vendor Shipment No.")));
            Editable = false;
        }
        field(51002; "Inspection Completed?"; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = -exist("Goods & Services Inspection" where("No." = field("No."), Decision = filter(" " | Rejected), "Vendor Shipment No." = field("Vendor Shipment No.")));
            Editable = false;
        }
        field(59000; "Contract No."; Code[25])
        {
            DataClassification = ToBeClassified;
        }
        field(59001; "Contract Name"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(59009; "Sending Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(59021; "Job Task No."; Code[20])
        {
            TableRelation = "Job Task"."Job Task No." where("Job No." = field(Job), "Job Task Type" = const(Posting), "Directorate Code" = const('DIRECTORATE CODE'), "Department Code" = const('DEPARTMENT CODE'));
            DataClassification = ToBeClassified;
            Caption = 'Job Task No.';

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

                TaskRec.RESET;
                TaskRec.SETRANGE("Job No.",Job);
                TaskRec.SETRANGE("Job Task No.","Job Task No.");
                IF TaskRec.FIND('-') THEN BEGIN
                  TaskRec.CALCFIELDS("Schedule (Total Cost)","Remaining (Total Cost)","Usage (Total Cost)",TaskRec.Commitments);
                 // "Job Task Name":=TaskRec.Description;
                  "Job Task Budget":=TaskRec."Schedule (Total Cost)";
                  "Job Task Remaining Amount":=TaskRec."Schedule (Total Cost)"-(TaskRec."Usage (Total Cost)"+TaskRec.Commitments);
                END;
            end;
        }
        field(59024; "Budget Item"; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Purchase Line"."Vote Item" where("Document No." = field("No.")));
            TableRelation = Job;
            Caption = 'Job No.';
            Editable = false;

            trigger OnValidate()
            var
                Job: Record Job;
            begin
                /*TESTFIELD("Drop Shipment",FALSE);
                TESTFIELD("Special Order",FALSE);
                TESTFIELD("Receipt No.",'');
                IF "Document Type" = "Document Type"::Order THEN
                  TESTFIELD("Quantity Received",0);

                IF ReservEntryExist THEN
                  TESTFIELD("Job No.",'');

                IF "Job No." <> xRec."Job No." THEN BEGIN
                  VALIDATE("Job Task No.",'');
                  VALIDATE("Job Planning Line No.",0);
                END;

                IF "Job No." = '' THEN BEGIN
                  CreateDim(
                    DATABASE::Job,"Job No.",
                    DimMgt.TypeToTableID3(Type),"No.",
                    DATABASE::"Responsibility Center","Responsibility Center",
                    DATABASE::"Work Center","Work Center No.");
                  EXIT;
                END;

                IF NOT (Type IN [Type::Item,Type::"G/L Account"]) THEN
                  FIELDERROR("Job No.",STRSUBSTNO(Text012,FIELDCAPTION(Type),Type));
                Job.GET("Job No.");
                Job.TestBlocked;
                "Job Currency Code" := Job."Currency Code";

                CreateDim(
                  DATABASE::Job,"Job No.",
                  DimMgt.TypeToTableID3(Type),"No.",
                  DATABASE::"Responsibility Center","Responsibility Center",
                  DATABASE::"Work Center","Work Center No.");

                */


                /*
                IF Jobs.GET("Budget Item") THEN BEGIN
                Jobs.CALCFIELDS(Jobs."Recog. Costs G/L Amount",Jobs."Actual Project Costs");

                IF Harvest=TRUE THEN
                "Total Project Cost":=Jobs."Actual Project Costs";
                END;
                */
            end;
        }
        field(59025; "Buget Desc"; Text[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("G/L Account".Name where("No." = field("Budget Item")));
        }
        field(59030; "Budgeted Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = average("Purchase Line"."Vote Amount" where("Document No." = field("No.")));
            Description = '//daudi changed for schedule to Budget as per the new structure';
            Editable = false;
        }
        field(59031; "Actual Budget Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = average("Purchase Line"."Actual To Date" where("Document No." = field("No.")));
            Editable = false;
        }
        field(59033; "Available Funds"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = average("Purchase Line"."Available Funds" where("Document No." = field("No.")));
        }
        field(59034; "Requisition Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line"."Line Amount" where("Document Type" = field("Document Type"), "Document No." = field("No.")));
            Editable = false;
        }
        field(59035; "Remaining Budget"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(59036; "Required Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(59037; "Function Name"; Text[50])
        {
            DataClassification = ToBeClassified;
            Description = 'Stores the name of the function in the database';
        }
        field(59038; "Budget Center Name"; Text[45])
        {
            DataClassification = ToBeClassified;
            Description = 'Stores the name of the budget center in the database';
        }
        field(59039; "Store Requisition Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ",Item,"Minor Asset";
        }
        field(59040; "Shortcut Dimension 3 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
            DataClassification = ToBeClassified;
            CaptionClass = '1,2,3';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(3,"Shortcut Dimension 3 Code");
            end;
        }
        field(59041; "Unit  Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Shortcut Dimension 3 Code")));
            Editable = false;
        }
        field(59042; "Total Project Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(59043; Harvest; Boolean)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                //VALIDATE("Budget Item");
            end;
        }
        field(59044; "Procurement Type"; Code[20])
        {
            TableRelation = "table";
            DataClassification = ToBeClassified;
        }
        field(59045; "Contract Number"; Code[25])
        {
            DataClassification = ToBeClassified;
        }
        field(59046; "Date received"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(59047; "Approved Requisition Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line"."Line Amount" where("Document No." = field("No.")));
            Editable = false;
        }
        field(69013; "Order types"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'LPO,LSO';
            OptionMembers = LPO,LSO;
        }
        field(69020; "Reason to reopen"; Text[20])
        {
            DataClassification = ToBeClassified;
        }
        field(69021; "Reason to Cancel"; Text[20])
        {
            DataClassification = ToBeClassified;
        }
        field(69022; "Order Number"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70000; Committed; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70001; CommittedBy; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70002; "Procurement Plan"; Code[10])
        {
            TableRelation = "Procurement Header".No;
            DataClassification = ToBeClassified;
        }
        field(70003; "Procurement Plan Item"; Code[10])
        {
            TableRelation = "Procurement Plan 1"."Plan Item No" where("Plan Year" = field("Procurement Plan"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                PlanItem.RESET;
                PlanItem.SETRANGE("Plan Item No","Procurement Plan Item");
                IF PlanItem.FIND('-') THEN
                  "Procurement Plan Item Descript":=PlanItem."Item Description";
            end;
        }
        field(70004; "Request Ref No"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(70005; "Supplier Type"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70006; "Process Type"; Code[20])
        {
            TableRelation = "Procurement Method".Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin

                PurchSetup.GET; //"Max Low Value Proc Amount"

                IF "Process Type"<>''THEN
                IF CONFIRM(Text0061,TRUE,"Process Type") THEN BEGIN
                   IF ProcCeiling.GET("Purchase Type") THEN BEGIN
                     CALCFIELDS(Amount);
                     IF Amount > ProcCeiling."Maximum Ceiling" THEN
                       ERROR(Text0059, "Process Type",ProcCeiling."Maximum Ceiling");

                      IF Amount < ProcCeiling."Minimum Ceiling" THEN
                        ERROR(Text0060, "Process Type",ProcCeiling."Minimum Ceiling");
                     END;


                  END
                  ELSE "Process Type":='';
            end;
        }
        field(70007; "Purchase Type"; Code[30])
        {
            TableRelation = "Purchases Types";
            DataClassification = ToBeClassified;
        }
        field(70008; "Requisition No"; Code[20])
        {
            TableRelation = "Purchase Header" where("Document Type" = const("Purchase Requisition"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF "Requisition No"<>'' THEN BEGIN
                   RequisitionLines.RESET;
                   RequisitionLines.SETRANGE(RequisitionLines."Requisition No","Requisition No");
                   IF RequisitionLines.FIND('-') THEN
                      //"Activity Type":=RequisitionLines."Activity Type";
                     // Activity:=RequisitionLines.Activity;
                   REPEAT
                     PurchLine."Document Type":=PurchLine."Document Type"::Order;
                     PurchLine."Document No.":="No.";


                     PurchLine.RESET;
                     PurchLine.SETRANGE(PurchLine."Document No.","No.");
                     IF PurchLine.FIND('+') THEN
                     PurchLine."Line No.":=PurchLine."Line No."+10000;

                     IF RequisitionLines.Type=RequisitionLines.Type::"G/L Account" THEN
                     PurchLine.Type:=PurchLine.Type::"G/L Account"
                     ELSE
                     PurchLine.Type:=RequisitionLines.Type;

                     PurchLine."No.":=RequisitionLines."No.";
                     PurchLine.VALIDATE(PurchLine."No.");
                     PurchLine."Buy-from Vendor No." := "Buy-from Vendor No.";
                     PurchLine."Gen. Bus. Posting Group" := "Gen. Bus. Posting Group";
                     PurchLine."VAT Bus. Posting Group" := "VAT Bus. Posting Group";
                    // PurchLine."VAT Prod. Posting Group" := ;
                     PurchLine."Pay-to Vendor No." := "Pay-to Vendor No.";
                     PurchLine.Description:=RequisitionLines.Description;
                     PurchLine.Quantity:=RequisitionLines.Quantity;
                     PurchLine."Unit of Measure":=RequisitionLines."Unit of Measure";
                     PurchLine."Shortcut Dimension 1 Code" := RequisitionLines."Shortcut Dimension 1 Code";
                     PurchLine."Shortcut Dimension 2 Code" := RequisitionLines."Shortcut Dimension 2 Code";

                    // PurchLine."Unit Price (LCY)":=RequisitionLines."Unit Price";
                    // PurchLine.Amount:=RequisitionLines.Amount;
                     PurchLine.INSERT;
                   UNTIL RequisitionLines.NEXT=0;
                END;
            end;
        }
        field(70009; Ordered; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70010; HOD; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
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

            trigger OnValidate()
            var
                JobRec: Record Job;
            begin
                IF JobRec.GET(Job) THEN BEGIN
                  "Job Name":=JobRec.Description;
                  Approver:=JobRec."Project Manager";

                END;
            end;
        }
        field(70021; "Job Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(70022; Approver; Code[30])
        {
            TableRelation = "User Setup";
            DataClassification = ToBeClassified;
        }
        field(70023; "Supplier Code"; Code[20])
        {
            TableRelation = Vendor;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF VendCustom.GET ("Supplier Code") THEN
                Supplier:=VendCustom.Name;
            end;
        }
        field(70024; Supplier; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(70025; Specifications; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(70026; "Item Category"; Code[20])
        {
            TableRelation = "Item Category".Code where(Indentation = const(0));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                /*ItemCategory.RESET;
                ItemCategory.SETRANGE("Item No","Item Category Description");
                IF ItemCategory.FIND('-') THEN
                  "Item Category Description":=ItemCategory.Description;*/
            end;
        }
        field(70027; "General Item Category"; Code[20])
        {
            TableRelation = "General Item Categories".Code;
            DataClassification = ToBeClassified;
        }
        field(70028; "Archive Requisitions"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70029; "Commitments."; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Commitment Entries1".Amount where(Job = field(Job), "Job Task No" = field("Job Task No."), Type = const(Committed)));
            Editable = false;
        }
        field(70030; "Job Task Budget"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70031; "Job Task Remaining Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70032; "Planned Commencement Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70033; "Priority Level"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Low,Normal,High,Critical';
            OptionMembers = " ",Low,Normal,High,Critical;
        }
        field(70034; "Works Length (Km)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70035; Region; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Region));
            DataClassification = ToBeClassified;
        }
        field(70036; "Funding Agency"; Code[20])
        {
            TableRelation = "Funding Agency";
            DataClassification = ToBeClassified;
        }
        field(70037; "Funding Source"; Code[20])
        {
            TableRelation = "Funding Source";
            DataClassification = ToBeClassified;
        }
        field(70038; "Solicitation Type"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70040; "Requisition Product Group"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Goods,Services,Works,Assets';
            OptionMembers = Goods,Services,Works,Assets;
            Description = 'New field used to categorize the Items further into Goods, Works, Services and Assets. NB: In most organizations, the Works, Services and Assets shall be setup under TYPE:SERVICE';
        }
        field(70041; "IFS Linked"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70042; "Requisition Template ID"; Code[30])
        {
            TableRelation = "Purchase Requisition Template".Code;
            DataClassification = ToBeClassified;
        }
        field(70043; "PRN Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Standard,Project Works';
            OptionMembers = Standard,"Project Works";
        }
        field(70044; "Project Staffing Template ID"; Code[30])
        {
            TableRelation = "Project Key Staff Template".Code;
            DataClassification = ToBeClassified;
        }
        field(70045; "Works Equipment Template ID"; Code[30])
        {
            TableRelation = "Works Equipment Template".Code;
            DataClassification = ToBeClassified;
        }
        field(70046; "Procurement Plan ID"; Code[10])
        {
            TableRelation = "Procurement Plan".Code;
            DataClassification = ToBeClassified;
        }
        field(70047; "Procurement Plan Entry No"; Integer)
        {
            TableRelation = if ("PRN Type" = const(Standard)) "Procurement Plan Entry"."Entry No." where("Procurement Plan ID" = field("Procurement Plan ID"), "Requisition Product Group" = field("Requisition Product Group"), Region = field(Region), Directorate = field("Directorate Code"), Department = field("Department Code"), "Procurement Use" = const("Standard (Internal Use)")) else if ("PRN Type" = const("Project Works")) "Procurement Plan Entry"."Entry No." where("Procurement Plan ID" = field("Procurement Plan ID"), "Requisition Product Group" = field("Requisition Product Group"), Region = field(Region), Directorate = field("Directorate Code"), Department = field("Department Code"), "Procurement Use" = const("Project-Specific Use"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                 PPlanEntry.RESET;
                  PPlanEntry.SETRANGE(PPlanEntry."Entry No.","Procurement Plan Entry No");
                 IF PPlanEntry.FIND('-') THEN BEGIN
                   PPlanEntry.CALCFIELDS("Total Purchase Commitments");
                   "PP Planning Category":=PPlanEntry."Planning Category";
                  "Procurement Plan Item Descript":=PPlanEntry.Description;
                   "PP Funding Source ID":=PPlanEntry."Funding Source ID";
                   "PP Total Budget":=PPlanEntry."Line Budget Cost";
                   "PP Total Actual Costs":=PPlanEntry."Total Actual Costs";
                   "PP Total Commitments":=PPlanEntry."Total Purchase Commitments";
                   "PP Solicitation Type":=PPlanEntry."Solicitation Type";
                   "PP Procurement Method":=PPlanEntry."Procurement Method";
                   "PP Preference/Reservation Code":=PPlanEntry."Preference/Reservation Code";
                    Job:=PPlanEntry."Budget Control Job No";
                    "Budget Item":=PPlanEntry."Budget Control Job No";
                    MESSAGE(Job);
                   "Job Task No.":=PPlanEntry."Budget Control Job Task No.";
                   MESSAGE('job No %1 job task no',Job,"Job Task No.");
                   "PP  Invitation Notice Type":=PPlanEntry."Invitation Notice Type";

                  SoliType.RESET;
                  SoliType.SETRANGE(Code,PPlanEntry."Solicitation Type");
                  IF SoliType.FINDSET THEN BEGIN
                    "PP Bid Selection Method":=SoliType."Default Bid Selection Method";
                    END;
                END;
                VALIDATE("Job Task No.");
            end;
        }
        field(70048; "PP Planning Category"; Code[20])
        {
            TableRelation = "Procurement Plan Entry"."Planning Category";
            DataClassification = ToBeClassified;
        }
        field(70049; "PP Funding Source ID"; Code[20])
        {
            TableRelation = "Procurement Plan Entry"."Funding Source ID";
            DataClassification = ToBeClassified;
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
        field(70054; "PP Solicitation Type"; Code[30])
        {
            TableRelation = "Solicitation Type".Code;
            DataClassification = ToBeClassified;
        }
        field(70055; "PP Procurement Method"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Open Tender,RFQ,RFP,Two-Stage Tender,Design Competition Tender,Restricted Tender,Direct Procurement,Low Value Procurement,Force Account,Framework Agreement,Reverse Auction';
            OptionMembers = " ","Open Tender",RFQ,RFP,"Two-Stage Tender","Design Competition Tender","Restricted Tender","Direct Procurement","Low Value Procurement","Force Account","Framework Agreement","Reverse Auction";
        }
        field(70056; "PP Preference/Reservation Code"; Code[10])
        {
            TableRelation = "Special Vendor Category".Code;
            DataClassification = ToBeClassified;
        }
        field(70057; "PRN Conversion Procedure"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Invitation For Supply,Direct PO';
            OptionMembers = "Invitation For Supply","Direct PO";
        }
        field(70058; "Ordered PRN"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70059; "Linked IFS No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70060; "Linked LPO No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70061; "Works Category"; Code[30])
        {
            TableRelation = "Works Category".Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                WorksCategory.RESET;
                WorksCategory.SETRANGE(Code,"Works Category");
                IF WorksCategory.FINDSET THEN
                  "Works Description":=WorksCategory.Description;
            end;
        }
        field(70062; "Works Description"; Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70063; "Total PRN Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70064; "Total PRN Amount (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70065; "PP  Invitation Notice Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Single  Stage Tender,Two Stage Tender,RFQ,Low Value Procurement';
            OptionMembers = " ","Single  Stage Tender","Two Stage Tender",RFQ,"Low Value Procurement";
        }
        field(70066; "PP Bid Selection Method"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70067; "PRN Order Date/Time"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(70068; "Document Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Draft,Submitted,Withdrawn,Opened,Evaluation,Awarded,Lost,Cancelled';
            OptionMembers = Draft,Submitted,Withdrawn,Opened,Evaluation,Awarded,Lost,Cancelled;
        }
        field(70069; "Bidder Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Single Entity,Joint Venture';
            OptionMembers = "Single Entity","Joint Venture";
            Description = 'Bid Response';
        }
        field(70070; "Joint Venture Partner"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70071; "Invitation For Supply No"; Code[20])
        {
            TableRelation = "Standard Purchase Code".Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                //Procurement.UpdateBidResponseFromITT(Rec);
                IFS.RESET;
                IFS.SETRANGE(Code,"Invitation For Supply No");
                IF IFS.FINDSET THEN BEGIN
                 //Purch.INIT;
                 "Document Type":="Document Type"::Quote;
                 "Invitation Notice Type":=IFS."Invitation Notice Type";
                 "Bid Envelope Type":=IFS."Bid Envelop Type";
                 "Tender Description":=IFS."Tender Summary";
                 "Responsibility Center":=IFS."Responsibility Center";
                 VALIDATE("Location Code",IFS."Location Code");
                 "Language Code":=IFS."Language Code";
                 VALIDATE("Purchaser Code",IFS."Purchaser Code");
                 "Currency Code":=IFS."Currency Code";
                "IFS Code":="Invitation For Supply No";
                "Bid Charge Code":=IFS."Bid Charge Code";
                "Bid Charge (LCY)":=IFS."Bid Charge (LCY)";
                "Works Category":=IFS."Works Category";
                "Engineer Estimate (LCY)":=IFS."Engineer Estimate (LCY)";
                "Max Works Completion Duration":=IFS."Max Works Completion Duration";
                "Max Works Kickoff Duration":=IFS."Max Works Kickoff Duration";
                "Max Works Charter Duration":=IFS."Max Works Charter Duration";
                VALIDATE("Payment Terms Code",IFS."Payment Terms Code");
                "Defects Liability Period":=IFS."Defects Liability Period";
                "Daily Liquidated Dam Unit Cost":=IFS."Daily Liquidated Dam Unit Cost";
                "Liquidated Damages Limit %":=IFS."Liquidated Damages Limit %";
                "Payment Retention %":=IFS."Payment Retention %";
                "Retention Amount Limit %":=IFS."Retention Amount Limit %";
                "Min Interim Certificate Amount":=IFS."Min Interim Certificate Amount";
                CompanyInfoCustom.GET;
                "Procuring Entity (PE) Name":=CompanyInfoCustom.Name;

                PurchLines.RESET;
                PurchLines.SETRANGE("Document No.","No.");
                IF PurchLines.FINDSET THEN BEGIN
                  PurchLines.DELETEALL;
                  END;

                IFSLines.RESET;
                IFSLines.SETRANGE("Standard Purchase Code","Invitation For Supply No");
                IF IFSLines.FINDSET THEN BEGIN
                  REPEAT

                  PurchLines.INIT;
                  PurchLines."Document Type":=PurchLines."Document Type"::Quote;
                  PurchLines."Document No.":="No.";
                  PurchLines."Line No.":=IFSLines."Line No.";
                  PurchLines."Buy-from Vendor No.":="Vendor No.";
                  PurchLines.Type:=IFSLines.Type;
                  PurchLines."No.":=IFSLines."No.";
                  //PurchLines."Location Code":=IFSLines.
                  //PurchLines."Posting Group":=IFSLines
                  PurchLines.Description:=IFSLines.Description;
                  PurchLines."Description 2":=IFSLines.Description;
                  //PurchLines."Unit of Measure":=IFSLines."Unit of Measure Code";
                  //PurchLines.VALIDATE(PurchLines.Quantity,IFSLines.Quantity);
                  PurchLines.Quantity:=IFSLines.Quantity;
                  PurchLines.Amount:=IFSLines."Amount Excl. VAT";
                  PurchLines."Unit of Measure Code":=IFSLines."Unit of Measure Code";
                  PurchLines."Shortcut Dimension 1 Code":=IFSLines."Shortcut Dimension 2 Code";
                  PurchLines."Shortcut Dimension 2 Code":=IFSLines."Shortcut Dimension 2 Code";
                  PurchLines."Variant Code":=IFSLines."Variant Code";
                  PurchLines."Dimension Set ID":=IFSLines."Dimension Set ID";
                  PurchLines."Item Category":=IFSLines."Item Category";
                  PurchLines.INSERT(TRUE);

                  UNTIL IFSLines.NEXT=0;
                  END;

                END;
            end;
        }
        field(70072; "Invitation Notice Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Single  Stage Tender,Two Stage Tender,RFQ,Low Value Procurement';
            OptionMembers = " ","Single  Stage Tender","Two Stage Tender",RFQ,"Low Value Procurement";
        }
        field(70073; "Bid Envelope Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = '1-Envelope,2-Envelope';
            OptionMembers = "1-Envelope","2-Envelope";
        }
        field(70074; "Bid Seal Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Sealed,Unsealed';
            OptionMembers = Sealed,Unsealed;
        }
        field(70075; "Tender Description"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(70076; "Bidder Representative Name"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(70077; "Bidder Representative Desgn"; Code[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Bidder Representative Designation';
            Description = 'Bidder Representative Designation';
        }
        field(70078; "Bidder Representative Address"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(70079; "Bidder Witness Name"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(70080; "Bidder Witness Designation"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70081; "Bidder Witness Address"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(70082; "Tender Document Source"; Code[50])
        {
            TableRelation = "Tender Document Source".Code;
            DataClassification = ToBeClassified;
        }
        field(70083; "Bid Charge Code"; Code[30])
        {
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
        field(70084; "Bid Charge (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70085; "Payment Reference No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70086; "Posted Direct Income Voucher"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70087; "Primary Region"; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Region));
            DataClassification = ToBeClassified;
        }
        field(70088; "Primary Directorate"; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Directorate));
            DataClassification = ToBeClassified;
        }
        field(70089; "Primary Department"; Code[30])
        {
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = const(Department), "Direct Reports To" = field("Primary Directorate"));
            DataClassification = ToBeClassified;
        }
        field(70090; "Primary Branch/Centre"; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Branch));
            DataClassification = ToBeClassified;
        }
        field(70091; "Building/House No"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70092; "Plot No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70093; Street; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70094; "Nature of Business"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(70095; "Current Trade Licence No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70096; "Trade Licence Expiry Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70097; "Max Value of Business"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70098; "Preferred Bank Account Code"; Code[20])
        {
            TableRelation = "Vendor Bank Account".Code where("Vendor No." = field("Vendor No."));
            DataClassification = ToBeClassified;
            Caption = 'Preferred Bank Account Code';
        }
        field(70099; "Bankers Name"; Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70100; "Bankers Branch"; Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70101; "KNTC Agent"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70102; "Business Type"; Code[30])
        {
            TableRelation = "Business Types".Code;
            DataClassification = ToBeClassified;
            Description = 'Used to record the different Business Types based on Ownership categories such as Companies, Partnerships, Sole Ownership etc. Linked to Business Type Table';
        }
        field(70103; "Nominal Capital LCY"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70104; "Issued Capital LCY"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70105; "Response is restricted"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Response is restricted to invited suppliers';
            Description = 'Response is restricted to invited suppliers';
        }
        field(70106; "Supplier to respond"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Supplier to respond with full quantity on each line';
            Description = 'Supplier to respond with full quantity on each line';
        }
        field(70107; "Procuring Entity can extend"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Procuring Entity can extend submission deadline through Addendum';
            Description = 'Procuring Entity can extend submission deadline through Addendum';
        }
        field(70108; "Procuring Entity can Cancel"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Procuring Entity can Cancel Invitation Notice at any stage';
            Description = 'Procuring Entity can Cancel Invitation Notice at any stage';
        }
        field(70109; "No. of Addendum Notices issued"; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70110; "Last Addendum Notice No."; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Tender Addendum Notice"."Addendum Notice No." where("Invitation Notice No." = field("Invitation For Supply No")));
            Editable = false;
        }
        field(70111; "Read-out Bid Price (A)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70112; "Arithmetic Corrections (B)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70113; "Corrected Bid Price (C=A+B)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70114; "Unconditional Discount % (D)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70115; "Unconditional Disc Amount (E)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Unconditional Discount Amount (E)';
            Description = 'Unconditional Discount Amount (E)';
        }
        field(70116; "Corrected & Disc Bid Price"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Corrected & Discounted Bid Price (F=C-E)';
            Description = 'Corrected & Discounted Bid Price (F=C-E)';
        }
        field(70117; "Any Additional Adjustments (G)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70118; "Any Priced Deviations (H))"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70119; "Final Evaluated Bid Price"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Final Evaluated Bid Price (I=F+G+H)';
            Description = 'Final Evaluated Bid Price (I=F+G+H)';
        }
        field(70120; "Financial Evaluation Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70121; "Weighted Financial Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70122; "Financial Evaluation Ranking"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70123; "Pre-bid Register No."; Code[20])
        {
            TableRelation = "IFS Prebid Register".Code;
            DataClassification = ToBeClassified;
        }
        field(70124; "Attended Pre-bid Conference"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70125; "Prebid Conference Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70126; "Bid Opening Register No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70127; "Bid Opening Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70128; "Late Bid (Opening Stage)"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70129; "Withdrawn Bid (Opening Stage)"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70130; "Withdrawal Notice No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70131; "Modified Bid (Opening Stage)"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70132; "Succesful Bid (Opening Stage)"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70133; "Preliminary Evaluation Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70134; "Responsive Bid (Evaluation)"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Responsive Bid (Preliminary Evaluation)';
            Description = 'Responsive Bid (Preliminary Evaluation)';
        }
        field(70135; "Technical Evaluation Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70136; "Weighted Tech Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70137; "Passed Tech Evaluation"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70138; "Tech Evaluation Ranking"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70139; "Aggregate Weighted Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70140; "Aggregate Ranking"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70141; "Final Tender Outcome"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Awarded,Unsuccesful,Canceled';
            OptionMembers = " ",Awarded,Unsuccesful,Canceled;
        }
        field(70142; "Engineer Estimate (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'This field is based on estimates for Works that usuallly guide bidders/contarctors in specialized industries such as Road construction';
        }
        field(70143; "Max Works Kickoff Duration"; Code[10])
        {
            DataClassification = ToBeClassified;
            Caption = 'Max Works Kickoff Duration (After Contract/Order)';
            Description = 'Max Works Kickoff Duration (After Contract/Order)';
        }
        field(70144; "Max Works Charter Duration"; Code[10])
        {
            DataClassification = ToBeClassified;
            Caption = 'Max Works Charter/Program Duration (After Contract/Order)';
            Description = 'Max Works Charter/Program Duration (After Contract/Order)';
        }
        field(70145; "Max Works Completion Duration"; Code[10])
        {
            DataClassification = ToBeClassified;
            Caption = 'Max Works Completion Duration (After Contract/Order';
            Description = 'Max Works Completion Duration (After Contract/Order';
        }
        field(70147; "Defects Liability Period"; Code[20])
        {
            DataClassification = ToBeClassified;
            Description = 'Defects Liability (Warranty) Period';
        }
        field(70148; "Daily Liquidated Dam Unit Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Daily Liquidated Damages Unit Cost (LCY)';
            Description = 'Daily Liquidated Damages Unit Cost (LCY)';
        }
        field(70149; "Liquidated Damages Limit %"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Liquidated Damages Limit % (Contract Value)';
            MinValue = 0;
            MaxValue = 100;
            Description = 'Liquidated Damages Limit % (Contract Value)';
        }
        field(70150; "Payment Retention %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(70151; "Retention Amount Limit %"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Retention Amount Limit % (Contract Value)';
            MinValue = 0;
            MaxValue = 100;
            Description = 'Retention Amount Limit % (Contract Value)';
        }
        field(70152; "Min Interim Certificate Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Minimum Interim Certificate Amount (LCY)';
        }
        field(70153; "Vendor No."; Code[20])
        {
            TableRelation = Vendor."No." where(Blocked = const(" "));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                VALIDATE("Buy-from Vendor No.","Vendor No.");
                Vendor.RESET;
                Vendor.SETRANGE("No.","Vendor No.");
                IF Vendor.FINDSET THEN BEGIN
                  //Purch.INIT;
                  "Building/House No":=Vendor."Building/House No";
                  "Plot No":=Vendor."Plot No";
                  Street:=Vendor.Street;
                  "Nature of Business":=Vendor."Nature of Business";
                  "Current Trade Licence No":=Vendor."Current Trade Licence No";
                  "Trade Licence Expiry Date":=Vendor."Trade Licence Expiry Date";
                  "Max Value of Business":=Vendor."Max Value of Business";
                  "Preferred Bank Account Code":=Vendor."Preferred Bank Account Code";
                 "Business Type":=Vendor."Business Type";
                  "Nominal Capital LCY":=Vendor."Nominal Capital LCY";
                  "Issued Capital LCY":=Vendor."Issued Capital LCY";

                  END;

                Procurement.UpdateBidResponse(Rec);
            end;
        }
        field(70154; "Sealed Bids (Technical)"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70155; "Sealed Bids (Financial)"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70156; "Contract Description"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(70157; "Contract Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70158; "Contract End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70159; "Notice of Award No."; Code[20])
        {
            TableRelation = "Bid Tabulation Header" where("Document Type" = filter("Notice of Award"));
            DataClassification = ToBeClassified;
        }
        field(70160; "Awarded Bid No"; Code[20])
        {
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Quote));
            DataClassification = ToBeClassified;
        }
        field(70161; "Award Tender Sum Inc Taxes"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Award Tender Sum Inc Taxes (LCY)';
            Description = 'Award Tender Sum Inc Taxes (LCY)';
        }
        field(70162; "IFS Code"; Code[20])
        {
            TableRelation = "Standard Purchase Code".Code;
            DataClassification = ToBeClassified;
        }
        field(70163; "Tender Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(70164; "Contract Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Original Contract,Contract Variation';
            OptionMembers = "Original Contract","Contract Variation";
        }
        field(70165; "Parent Contract ID"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70166; "Governing Laws"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(70167; "Contract Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Signed,Cancelled';
            OptionMembers = Signed,Cancelled;
        }
        field(70168; "Procuring Entity (PE) Name"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(70169; "PE Representative"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(70170; "Final Evaluation Report"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70171; "Final Evaluation Report Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70172; "Proffesion Opinion No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70173; "Proffesion Opinion Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70174; "Due Dilgence Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70175; "Due Diligence Rating"; Code[20])
        {
            DataClassification = ToBeClassified;
            Description = 'Due Diligence Assessment Rating';
        }
        field(70176; "Due Diligence Report ID"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Pass,Fail';
            OptionMembers = " ",Pass,Fail;
        }
        field(70177; "Due Diligence Voucher"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(53700; Test; Code[5])
        {
            // Field ID 8603700 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(53701; "Procurement Plan Item Descript"; Text[250])
        {
            // Field ID 8603701 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(53702; "Item Category Description"; Text[250])
        {
            // Field ID 8603702 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(53703; "Archive Document"; Boolean)
        {
            // Field ID 8603703 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF CONFIRM('Are you sure you want to archive this Purchase Invoice No. '+"No."+' ?')=TRUE THEN BEGIN
                  MESSAGE('Document archived successfully');
                  END;

            end;
        }
        field(53704; "Archived By"; Code[100])
        {
            // Field ID 8603704 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(53705; "Archived Date"; Date)
        {
            // Field ID 8603705 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(53706; "Archived Time"; Time)
        {
            // Field ID 8603706 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
    }

    var
        PurchOrderCreatedMsg: Label 'Purchase Order No %1 has been created';
        OrderVendor: Record Vendor;
        CompanyInfoCustom: Record "Company Information";
        ConfirmChangeQstCustom: Label 'Do you want to change %1?';
        ConfirmedCustom: Boolean;
        Empl: Record Employee;
        IFS: Record "Standard Purchase Code";
        IFSLines: Record "Standard Purchase Line";
        IFSfee: Record "Bid Charges Schedule";
        PPlanEntry: Record "Procurement Plan Entry";
        PlanItem: Record "Procurement Plan 1";
        ProcCeiling: Record "Procurement Financial ceilings";
        Procurement: Codeunit "Procurement Processing";
        PurchLines: Record "Purchase Line";
        RequisitionLines: Record "Purchase Line";
        SoliType: Record "Solicitation Type";
        TaskRec: Record "Job Task";
        Text0059: Label 'Process Type %1,  cannot be used when the Amount is above the set limit of %2';
        Text005Custom: Label 'You cannot reset %1 because the document still has one or more lines.';
        Text0060: Label 'Process Type %1,  cannot be used when the Amount is less than the minimum the set limit of %2';
        Text0061: Label 'Are you sure you want to select Process Type as %1 ?';
        VendCustom: Record Vendor;
        Vendor: Record Vendor;
        WorksCategory: Record "Works Category";

    procedure CreatePurchaseOrderProcMethodLines(var ProcReqLines: Record "Purchase Line")
    var
        PurchaseRec: Record "Purchase Header";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseRecLine: Record "Purchase Line";
        ProcReq: Record "Procurement Request";
        ProcReq1: Record "Procurement Request";
        ProcReqLines1: Record "Procurement Request Lines";
        ProcReqLines2: Record "Procurement Request Lines";
        Recordsupdated: Integer;
        GLSETUP: Record "General Ledger Setup";
    begin

        WITH ProcReqLines DO BEGIN

        ProcReqLines2.RESET;
        ProcReqLines2.SETRANGE("Requisition No",ProcReqLines."Requisition No");
        ProcReqLines2.SETRANGE(Select,TRUE);
        ProcReqLines2.SETRANGE(Ordered,FALSE);
        ProcReqLines2.SETRANGE("Vendor No",ProcReqLines."Buy-from Vendor No.");
        IF ProcReqLines2.FIND('-') THEN BEGIN

        //Purchase Header
        PurchaseHeader.INIT;
        PurchaseHeader."Document Type":=PurchaseHeader."Document Type"::Order;
        PurchaseHeader."No.":='';
        PurchaseHeader."Buy-from Vendor No.":=ProcReqLines2."Vendor No";
        PurchaseHeader.VALIDATE(PurchaseHeader."Buy-from Vendor No.");
        IF OrderVendor.GET(ProcReqLines2."Vendor No") THEN
        PurchaseHeader."Supplier Type":=OrderVendor."Supplier Type 1";

        ProcReq.RESET;
        ProcReq.SETRANGE(ProcReq.No,ProcReqLines2."Requisition No");
        IF ProcReq.FIND('-') THEN
        PurchaseHeader."Requisition No":=ProcReq."Requisition No";
        //IF NOT PurchaseHeader.GET(PurchaseHeader."No.") THEN
        PurchaseHeader.INSERT(TRUE);


        REPEAT
        //Purchase Lines
        PurchaseLine.RESET;
        PurchaseLine.SETRANGE(PurchaseLine."Document Type",PurchaseLine."Document Type"::Order);
        PurchaseLine.SETRANGE(PurchaseLine."Document No.",PurchaseHeader."No.");
        PurchaseLine.SETRANGE(PurchaseLine."Line No.",ProcReqLines2."Line No");
        PurchaseLine.SETRANGE(PurchaseLine."Buy-from Vendor No.",ProcReqLines2."Vendor No");
        IF NOT PurchaseLine.FINDFIRST THEN BEGIN
        PurchaseLine.INIT;
        PurchaseLine."Document Type":=PurchaseLine."Document Type"::Order;
        PurchaseLine."Document No.":=PurchaseHeader."No.";
        PurchaseLine."Line No.":=ProcReqLines2."Line No";//PurchaseLine.VALIDATE(PurchaseLine."No.");
        PurchaseLine."Buy-from Vendor No.":=ProcReqLines2."Vendor No";

        IF ProcReqLines.Type=ProcReqLines2.Type::"Non Stock Item"THEN
        PurchaseLine.Type:=PurchaseLine.Type::"G/L Account";
        IF ProcReqLines.Type=ProcReqLines2.Type::"Fixed Asset"THEN
        PurchaseLine.Type:=PurchaseLine.Type::"Fixed Asset";
        IF ProcReqLines.Type=ProcReqLines2.Type::Item THEN
        PurchaseLine.Type:=PurchaseLine.Type::Item;

        PurchaseLine."No.":=ProcReqLines2.No;
        PurchaseLine.Description:=ProcReqLines2.Description;
        PurchaseLine."Unit of Measure":=ProcReqLines2."Unit of Measure";
        PurchaseLine.Quantity:=ProcReqLines2.Quantity;
        PurchaseLine."Direct Unit Cost":=ProcReqLines2."Unit Price";
        PurchaseLine.VALIDATE(PurchaseLine."Direct Unit Cost");
        //PurchaseLine."Location Code":=PurchaseRecLine."Location Code";
        IF NOT PurchaseLine.GET(PurchaseLine."Document Type"::Order,PurchaseHeader."No.",ProcReqLines2."Line No") THEN
        PurchaseLine.INSERT(TRUE);
        END;
        //UNTIL ProcReqLines.NEXT = 0;
        //CODEUNIT.RUN(CODEUNIT::"Purch.-Quote to Order",PurchaseHeader);


        //Update the Proc Request
        /*ProcReqLines.RESET;
        ProcReqLines.SETRANGE("Requisition No",ProcReqLines."Requisition No");
        ProcReqLines.SETRANGE(Ordered,FALSE);
        ProcReqLines.SETRANGE(Select,TRUE);
        IF ProcReqLines.FIND('-') THEN BEGIN
        REPEAT*/
        ProcReqLines2.Ordered:=TRUE;
        ProcReqLines2."Order Date":=TODAY;
        ProcReqLines2.MODIFY;
        /*UNTIL ProcReqLines.NEXT =0;
        END;*/

        //END;
        UNTIL ProcReqLines2.NEXT = 0;

        MESSAGE(PurchOrderCreatedMsg,PurchaseHeader."No.");
        END;//****ProcReqLines2

            //Update Header Fully ordered*****
            Recordsupdated:=0;
            //Update Header Fully ordered
            ProcReqLines1.RESET;
            ProcReqLines1.SETRANGE("Requisition No",ProcReqLines."Requisition No");
            ProcReqLines1.SETRANGE(Ordered,FALSE);
            ProcReqLines1.SETRANGE(Select,TRUE);
            IF ProcReqLines1.FIND('-') THEN BEGIN
            REPEAT
            Recordsupdated:=Recordsupdated+1;
            UNTIL ProcReqLines1.NEXT =0;
            END;


              IF Recordsupdated = 0 THEN BEGIN
              ProcReq.Closed:=TRUE;
              ProcReq.Status:=ProcReq.Status::"Pending Approval";
              ProcReq.MODIFY;

              //Update Purch Req
              ProcReq.RESET;
              ProcReq.SETRANGE(ProcReq.No,ProcReqLines."Requisition No");
              IF ProcReq.FIND('-') THEN
              IF PurchaseRec.GET(ProcReq."Requisition No") THEN BEGIN
              PurchaseRec.Ordered:=TRUE;
              PurchaseRec.MODIFY;
              END;


            END;
            //Update Header Fully ordered*****


        END;
    end;

    procedure CreatePurchaseOrderProcMethod(var ProcReq: Record "Procurement Request")
    var
        PurchaseRec: Record "Purchase Header";
        PurchaseHeader: Record "Purchase Header";
        ProcReqLines: Record "Procurement Request Lines";
        PurchaseLine: Record "Purchase Line";
    begin

        WITH ProcReq DO BEGIN

        //Purchase Header
        PurchaseHeader.INIT;
        PurchaseHeader."Document Type":=PurchaseHeader."Document Type"::Order;
        PurchaseHeader."No.":='';
        PurchaseHeader."Buy-from Vendor No.":=ProcReq."Vendor No";
        PurchaseHeader.VALIDATE(PurchaseHeader."Buy-from Vendor No.");
        OrderVendor.RESET;
        OrderVendor.SETRANGE("No.",ProcReq."Vendor No");
        IF OrderVendor.FINDSET THEN
        PurchaseHeader."Supplier Type":=OrderVendor."Supplier Type 1";
        PurchaseHeader."Requisition No":=ProcReq."Requisition No";
        PurchaseHeader."Posting Date":=TODAY;
        PurchaseHeader."Due Date":=TODAY;
        PurchaseHeader.VALIDATE(PurchaseHeader."Posting Date");
        PurchaseHeader."Document Date":=TODAY;
        PurchaseHeader.VALIDATE(PurchaseHeader."Document Date");
        //IF NOT PurchaseHeader.GET(PurchaseHeader."No.") THEN
        PurchaseHeader.INSERT(TRUE);


        ProcReqLines.RESET;
        ProcReqLines.SETRANGE("Requisition No",ProcReq.No);
        IF ProcReqLines.FIND('-') THEN BEGIN
        REPEAT
        //Purchase Lines
        PurchaseLine.RESET;
        PurchaseLine.SETRANGE(PurchaseLine."Document Type",PurchaseLine."Document Type"::Order);
        PurchaseLine.SETRANGE(PurchaseLine."Document No.",PurchaseHeader."No.");
        PurchaseLine.SETRANGE(PurchaseLine."Line No.",ProcReqLines."Line No");
        PurchaseLine.SETRANGE(PurchaseLine."Buy-from Vendor No.",ProcReq."Vendor No");
        IF NOT PurchaseLine.FINDFIRST THEN BEGIN
        PurchaseLine.INIT;
        PurchaseLine."Document Type":=PurchaseLine."Document Type"::Order;
        PurchaseLine."Document No.":=PurchaseHeader."No.";
        PurchaseLine."Line No.":=ProcReqLines."Line No";//PurchaseLine.VALIDATE(PurchaseLine."No.");
        PurchaseLine."Buy-from Vendor No.":=ProcReq."Vendor No";
        //PurchaseLine.Type:=ProcReqLines.Type;

        IF ProcReqLines.Type=ProcReqLines.Type::"Non Stock Item"THEN
        PurchaseLine.Type:=PurchaseLine.Type::"G/L Account";
        IF ProcReqLines.Type=ProcReqLines.Type::"Fixed Asset"THEN
        PurchaseLine.Type:=PurchaseLine.Type::"Fixed Asset";
        IF ProcReqLines.Type=ProcReqLines.Type::Item THEN BEGIN
           PurchaseLine.Type:=PurchaseLine.Type::Item;
        END;
        PurchaseLine."No.":=ProcReqLines.No;
        PurchaseLine.VALIDATE(PurchaseLine."No.");
        PurchaseLine."Activity Type":=ProcReqLines."Activity Type";
        PurchaseLine.Activity:=ProcReqLines.Activity;
        PurchaseLine."Current Budget":=ProcReqLines."Current Budget";
        PurchaseLine.Description:=ProcReqLines.Description;
        PurchaseLine."Unit of Measure":=ProcReqLines."Unit of Measure";
        PurchaseLine.Quantity:=ProcReqLines.Quantity;
        PurchaseLine."Direct Unit Cost":=ProcReqLines.Amount;
        PurchaseLine.VALIDATE(PurchaseLine."Direct Unit Cost");
        //PurchaseLine."Location Code":=PurchaseRecLine."Location Code";
        PurchLine.Amount:=PurchaseLine.Quantity* PurchaseLine."Direct Unit Cost";
        PurchaseLine.VALIDATE(Quantity);
        PurchaseLine."Direct Unit Cost":=ProcReqLines.Amount;
        //IF NOT PurchaseLine.GET(PurchaseLine."Document Type"::Order,PurchaseHeader."No.",ProcReqLines."Line No.") THEN
        PurchaseLine.INSERT(TRUE);
        END;
        UNTIL ProcReqLines.NEXT = 0;
        //CODEUNIT.RUN(CODEUNIT::"Purch.-Quote to Order",PurchaseHeader);
        END;

        MESSAGE(PurchOrderCreatedMsg,PurchaseHeader."No.");
        PurchaseRec.RESET;
        PurchaseRec.SETRANGE("No.",ProcReq."Requisition No");
        IF PurchaseRec.FINDSET THEN BEGIN
        //IF PurchaseRec.GET(ProcReq."Requisition No") THEN BEGIN
        PurchaseRec.Ordered:=TRUE;
        PurchaseRec.MODIFY;
        END;

        //Update the Proc Request
        ProcReq.Closed:=TRUE;
        ProcReq.Status:=ProcReq.Status::"Pending Approval";
        ProcReq.MODIFY;


        END;
    end;
}
