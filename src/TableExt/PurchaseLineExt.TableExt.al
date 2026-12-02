tableextension 50011 "Purchase Line Ext" extends "Purchase Line"
{
    fields
    {
        field(50000; "Purchase Requisition No."; Code[20])
        {
            Enabled = false;
            Editable = false;
        }
        field(50001; "Purchase Requisition Line No."; Integer)
        {
            Editable = false;
        }
        field(50002; Status; Option)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Purchase Header".Status where("Document Type" = field("Document Type"), "No." = field("Document No.")));
            OptionCaption = 'Open,Released,Pending Approval,Pending Prepayment,Cancelled';
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment",Cancelled;
            Editable = true;
        }
        field(50003; Select; Boolean)
        {

            trigger OnValidate()
            begin
                MODIFY(FALSE);
            end;
        }
        field(50004; "Quantity To  Issue"; Decimal)
        {

            trigger OnValidate()
            begin


                MODIFY(FALSE);
                IF "Quantity To  Issue"=0 THEN

                ERROR('YOU CANNOT ISSUE ZERO QUANTITIES.PLEASE CHECK!!');
                IF"Quantity To  Issue">("Qty. Requested"-"Quantity  issued") THEN

                ERROR('YOU CANNOT ISSUE MORE THAN WHAT WAS REQUESTED.PLEASE CHECK!!');

                PurchHeaderCustom.GET("Document Type","Document No.");

                /*IF PurchHeaderCustom."Requisition Type"<>PurchHeaderCustom."Requisition Type"::"Stock Return" THEN BEGIN

                IF Type=Type::Item THEN BEGIN
                CALCFIELDS("Quantity In Store");
                  //new code to convert unit of measure
                  IF UoM.GET("No.","Unit of Measure Code")  THEN BEGIN
                    qty:="Quantity To  Issue"*UoM."Qty. per Unit of Measure";
                END
                 //   MESSAGE('%1',qty);
                IF qty>"Quantity In Store" THEN

                ERROR('INSUFFICIENT STOCK TO ISSUE FROM %1 STORE.PLEASE CHECK!!',"Location Code");
                 END;;

                END;*///*************Commented by Morris During upgrade
            end;
        }
        field(50005; Category; Option)
        {
            OptionCaption = ' ,Item,Service,Capex';
            OptionMembers = " ",Item,Service,Capex;

            trigger OnValidate()
            begin

                  //Ushindi

                TestStatusOpen;
                 IF Category=Category::Item THEN

                   BEGIN
                    Type:=Type::Item
                   END;
            end;
        }
        field(50006; "Service/Item Code"; Code[20])
        {
            TableRelation = Item."No." where(Blocked = const(false));

            trigger OnValidate()
            begin
                TestStatusOpen;
                /*IF (Category=Category::Service) THEN
                BEGIN
                       Service.RESET;
                       Service.SETRANGE(Service."Service Code","Service/Item Code");
                    IF Service.FINDSET THEN
                    BEGIN
                      Type:=Type::"G/L Account";
                      VALIDATE(Type);
                      "No.":=Service."G/L Account";
                      VALIDATE("No.");
                      Category:=Category::Service;
                      "Service/Item Code":=Service."Service Code";
                      Description:=Service."Service Name";
                   END;
                END;*/
                // IF  (Category=Category::Capex) THEN
                //  BEGIN
                //   Service.SETRANGE(Service."Service Code","Service/Item Code");
                //    IF Service.FINDSET THEN
                //    BEGIN
                //      Type:=Type::"Fixed Asset";
                //      VALIDATE(Type);
                //     "No.":=Service."G/L Account";
                //      VALIDATE("No.");
                //      Category:=Category::Capex;
                //      "Service/Item Code":=Service."Service Code";
                //      Description:=Service."Service Name";
                // END;
                // END;

                Item.RESET;
                  Item.SETRANGE("No.","Service/Item Code");
                  IF Item.FIND('-') THEN BEGIN
                     Description:=Item.Description;
                     //"Unit of Measure Code":= base unit;
                     "Unit of Measure":=Item."Base Unit of Measure";
                  END;

                //IF (Category=Category::Item) OR (Category=Category::Service)THEN BEGIN
                 Type:=Type::Item;
                 "No.":="Service/Item Code";

                  Item.RESET;
                  Item.SETRANGE("No.","Service/Item Code");
                  IF Item.FIND('-') THEN BEGIN
                     Description:=Item.Description;
                      "Unit of Measure":=Item."Base Unit of Measure";
                     //"Unit of Measure Code":=Item."Unit of Measure Id";

                  END;

                 // VALIDATE("No.");
                 "Service/Item Code":="No.";
                 //"Item Category":="Posting Group";
                  Category:=Category::Item;

                IF PurchLine2Custom.GET("Document Type","Document No.","Line No.") THEN

                  BEGIN

                   MODIFY;

                  END;

                //END;
                VALIDATE("Qty. Requested");
            end;
        }
        field(50007; "Partially Issued"; Boolean)
        {
        }
        field(50008; "Fully Issued"; Boolean)
        {
        }
        field(50009; "Quantity  issued"; Decimal)
        {
            Editable = true;
        }
        field(50010; "Quantity In Store"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("No."), "Location Code" = field("Location Code")));
            Caption = 'Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(50011; "Qty. on Purch. Order"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line"."Outstanding Qty. (Base)" where("Document Type" = const("Order"), Type = const(Item), "No." = field("No.")));
            Caption = 'Qty. on Purch. Order';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(50012; "Qty on Requisition"; Decimal)
        {
        }
        field(50013; "PO Number"; Code[20])
        {
            TableRelation = "Purchase Header"."No." where("Document Type" = filter("Order"), Status = const(Open));

            trigger OnValidate()
            begin
                MODIFY(FALSE);
            end;
        }
        field(50014; Select2; Boolean)
        {
            Caption = 'Select';

            trigger OnValidate()
            begin
                 //Ushindi
                MODIFY(FALSE);
                TESTFIELD("PO Type");
                TESTFIELD("Buy-from Vendor No.");
                "Selected By":=USERID;
            end;
        }
        field(50015; Ordered; Boolean)
        {

            trigger OnValidate()
            begin
                MODIFY(FALSE);
            end;
        }
        field(50016; "Preferred Supplier"; Code[10])
        {
            TableRelation = Vendor;
        }
        field(50017; "Ordered by"; Code[50])
        {
            TableRelation = User."User Name";
        }
        field(50018; "Order Creation date"; Date)
        {
        }
        field(50019; "Order Creation Time"; Time)
        {
        }
        field(50020; "Last Issued By"; Code[50])
        {
        }
        field(50021; "Last Issue date"; Date)
        {
        }
        field(50022; "Last Issue Time"; Time)
        {
        }
        field(50023; "Budget Amount"; Decimal)
        {
            Editable = false;
        }
        field(50024; "Actual To Date"; Decimal)
        {
            Editable = false;
        }
        field(50025; "Requisition Type"; Option)
        {
            OptionCaption = ' ,Internal Use,Project,Stock Replenishment,Technical Installation,Technical Maintenance,Stock Return';
            OptionMembers = " ","Internal Use",Project,"Stock Replenishment","Technical Installation","Technical Maintenance","Stock Return";
        }
        field(50026; "Customer No."; Code[10])
        {
            TableRelation = Customer;

            trigger OnValidate()
            begin
                  //Ushindi


                IF "Requisition Type"="Requisition Type"::"Internal Use" THEN BEGIN
                 ERROR('Your requisition is for Internal use.You cannot fill in this field!!');
                 MODIFY:=FALSE;
                END;


                IF "Requisition Type"="Requisition Type"::"Stock Replenishment" THEN BEGIN
                 ERROR('Your requisition is for Stock Replenishment.You cannot fill in this field!!');
                 MODIFY:=FALSE;
                END;
            end;
        }
        field(50027; "Requisition No."; Code[10])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Purchase Line"."Document No." where("Document Type" = const("Store Requisition"), Type = field(Type), "PO Number" = field("Document No."), "No." = field("No.")));
        }
        field(50028; "Employee No"; Code[10])
        {
            TableRelation = Employee."No.";
        }
        field(50029; "Employee Name"; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field("Employee No")));
            Editable = false;
        }
        field(50030; "Item Category"; Code[20])
        {
            TableRelation = "Item Category".Code where(Indentation = const(0));

            trigger OnValidate()
            begin

                IF ("Document Type"="Document Type"::"Store Requisition") THEN BEGIN
                  //Category:=Category::Item;
                VALIDATE(Category);
                END;
                //INSERT(TRUE);
            end;
        }
        field(50031; VendorName; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Purchase Header"."Buy-from Vendor Name" where("Document Type" = field("Document Type"), "No." = field("Document No.")));
        }
        field(50032; Branch; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Set Entry"."Dimension Value Code" where("Dimension Set ID" = field("Dimension Set ID"), "Dimension Code" = const('BRANCH')));
        }
        field(50033; Department; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Set Entry"."Dimension Value Code" where("Dimension Set ID" = field("Dimension Set ID"), "Dimension Code" = const('DEPARTMENT')));
        }
        field(50034; "G/L Name"; Text[60])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("G/L Account".Name where("No." = field("No.")));
        }
        field(50035; "IR Approval History"; Code[50])
        {
        }
        field(50036; "Selected By"; Code[50])
        {
        }
        field(50037; "Qty. Requested"; Decimal)
        {

            trigger OnValidate()
            begin

                TestStatusOpen;

                VALIDATE("Direct Unit Cost");
                Quantity:="Qty. Requested";
                "Line Amount":="Qty. Requested"*"Direct Unit Cost";

                IF "Document Type"="Document Type"::"Purchase Requisition" THEN
                      BEGIN

                         /* gEntry.RESET;
                          actualAmount:=0;
                          cSetup.GET;
                          Bcommitments.RESET;
                          gEntry.SETRANGE("G/L Account No.","Vote Item");
                          gEntry.SETFILTER(gEntry."Posting Date",'%1..%2',cSetup."Leave Posting Period[FROM]",cSetup."Leave Posting Period[TO]");
                           IF gEntry.FINDSET THEN
                             BEGIN
                               REPEAT
                                  actualAmount:=actualAmount+ABS(gEntry.Amount);
                               UNTIL gEntry.NEXT=0;
                             END;

                            "Actual To Date":=actualAmount;

                             Bcommitments.SETRANGE("Account No.","Vote Item");
                             IF Bcommitments.FINDSET THEN
                               BEGIN
                              "Vote Amount":=Bcommitments."Budgeted Amount";
                              Bcommitments.CALCFIELDS("Commited Amount Imprest","Commited Amount Orders","Commited Amount PRN","Committed Invoices");
                              "Budget Commitments":=(Bcommitments."Commited Amount Imprest"+Bcommitments."Commited Amount Orders"+Bcommitments."Commited Amount PRN"+Bcommitments."Committed Invoices");
                              "Available Funds":="Vote Amount"-actualAmount-"Budget Commitments";
                              END;*/



                ProcurementPlan.RESET;
                  ProcurementPlan.SETRANGE(ProcurementPlan."Plan Item No","Procurement Plan Item");
                 IF ProcurementPlan.FIND('-') THEN BEGIN
                 IF ProcurementPlan."Procurement Type"=ProcurementPlan."Procurement Type"::Goods THEN
                     Category:=Category::Item
                ELSE
                IF ProcurementPlan."Procurement Type"=ProcurementPlan."Procurement Type"::Service THEN
                    Category:=Category::Service;

                 ProcurementPlan.CALCFIELDS("Approved Budget",Commitment,Actual);
                    "Vote Amount":=ProcurementPlan."Approved Budget";
                    "Budget Commitments":=ProcurementPlan.Commitment;
                    "Available Funds":="Vote Amount"-ProcurementPlan.Actual-"Budget Commitments";

                    //Description:=ProcurementPlan."Item Description";
                   "Unit of Measure":=ProcurementPlan."Unit of Measure";
                   "Unit Cost":=ProcurementPlan."Unit Cost";
                    //Budgeted:=BudgetLines.Amount;
                  "Budget Amount":=ProcurementPlan."Approved Budget";
                  //"Direct Unit Cost":=ProcurementPlan."Unit Cost";
                    VALIDATE("Direct Unit Cost");
                 /*   IF Category=Category::Service THEN BEGIN
                  "Qty. Requested":=ProcurementPlan.Quantity;
                  Quantity:=ProcurementPlan.Quantity;;
                  END;*/
                  "Line Amount":="Qty. Requested"*"Direct Unit Cost";

                 END;
                  END ;
            end;
        }
        field(50038; "Include in Purch. Order"; Boolean)
        {
        }
        field(50039; "Request-By No."; Code[10])
        {
            TableRelation = Employee."No.";
        }
        field(50040; "Request-By Name"; Text[50])
        {
        }
        field(50041; "Quantity Rejected"; Decimal)
        {

            trigger OnValidate()
            begin

                   /*
                //RGK CHECK IF CURRENT USER HAS RIGHTS EDIT THIS FIELD
                UserSetup.SETFILTER(UserSetup."User ID",'%1',USERID);
                IF UserSetup.FINDFIRST THEN BEGIN
                  IF UserSetup."Perform Purchase Inspection"<>TRUE THEN
                     ERROR(AAA01);
                END ELSE BEGIN
                  EXIT;
                END;
                 */
            end;
        }
        field(50042; "Quantity Returned"; Decimal)
        {

            trigger OnValidate()
            begin

                   /*
                //RGK CHECK IF CURRENT USER HAS RIGHTS EDIT THIS FIELD
                UserSetup.SETFILTER(UserSetup."User ID",'%1',USERID);
                IF UserSetup.FINDFIRST THEN BEGIN
                  IF UserSetup."Perform Purchase Inspection"<>TRUE THEN
                     ERROR(AAA01);
                END ELSE BEGIN
                  EXIT;
                END;
                 */
            end;
        }
        field(50043; "Requestor ID"; Code[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Purchase Header".Test where("Document Type" = field("Document Type"), "No." = field("Document No.")));
            Editable = false;
        }
        field(50044; "IR Line Reference"; Code[35])
        {
        }
        field(50045; "Requisition Header Type"; Option)
        {
            FieldClass = Normal;
            OptionCaption = ' ,Internal Use,Project,Stock Replenishment,Technical Installation,Technical Maintenance,Stock Return';
            OptionMembers = " ","Internal Use",Project,"Stock Replenishment","Technical Installation","Technical Maintenance","Stock Return";
            Description = '//Ushindi...Lookup IR Type from Header';
        }
        field(50046; "Project Description"; Code[250])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Job.Description where("No." = field("Job No.")));
        }
        field(50050; "Remaining Quantity"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("No.")));
        }
        field(50061; "PO Type"; Option)
        {
            OptionCaption = ' ,LSO,LPO';
            OptionMembers = " ",LSO,LPO;

            trigger OnValidate()
            begin
                Decision := Decision::Order;
            end;
        }
        field(50062; Decision; Option)
        {
            OptionCaption = ' ,Order';
            OptionMembers = " ","Order";
        }
        field(50063; "TRF Unit of measue"; Code[20])
        {
        }
        field(50064; "Type of Vehicle"; Code[20])
        {
            TableRelation = "Transport Method".Code;

            trigger OnValidate()
            begin
                TESTFIELD(Status,Status::Open);
            end;
        }
        field(50065; "Vehicle Description"; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Transport Method".Description where(Code = field("Type of Vehicle")));
            Editable = false;
        }
        field(50066; "Date From"; Date)
        {
        }
        field(50067; "To Date"; Date)
        {

            trigger OnValidate()
            begin
                // Description:="Vehicle Description";
                // VALIDATE("Date From");
                // IF ("To Date")<("Date From") THEN
                //  ERROR(Text0010);
            end;
        }
        field(50068; "External Doc No"; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Purchase Header"."Vendor Order No." where("No." = field("Document No.")));
        }
        field(50069; "Vote Item"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(50070; "Vote Amount"; Decimal)
        {
            Editable = false;
        }
        field(50071; "Available Funds"; Decimal)
        {
            Editable = false;
        }
        field(50072; "Budget Commitments"; Decimal)
        {
            Editable = false;
        }
        field(50073; "Approved Requisition Amount"; Decimal)
        {
        }
        field(50074; "Approved Unit Cost"; Decimal)
        {

            trigger OnValidate()
            begin
                "Approved Requisition Amount":=Quantity*"Approved Unit Cost";
            end;
        }
        field(70000; "Procurement Plan"; Code[10])
        {
            TableRelation = "Procurement Header".No;
            DataClassification = ToBeClassified;
        }
        field(70001; "Procurement Plan Item"; Code[10])
        {
            TableRelation = "Procurement Plan 1"."Plan Item No" where("Plan Year" = field("Procurement Plan"), "Directorate Code" = field("Directorate Code"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin

                 ProcurementPlan.RESET;
                 ProcurementPlan.SETRANGE(ProcurementPlan."Plan Item No","Procurement Plan Item");
                IF ProcurementPlan.FIND('-') THEN BEGIN
                /*IF ProcurementPlan."Procurement Type"=ProcurementPlan."Procurement Type"::Goods THEN BEGIN
                  Type:=Type::Item;
                  "No.":=ProcurementPlan."No.";
                END;
                IF ProcurementPlan."Procurement Type"<>ProcurementPlan."Procurement Type"::Service THEN BEGIN
                 Type:=Type::"G/L Account";
                 "No.":=ProcurementPlan."Source of Funds";
                END;*/
                  //"Budget Line":=ProcurementPlan."Source of Funds";
                   /*Type:=Type::Item;
                  "No.":=ProcurementPlan."No.";*/
                  /*
                   Description:=ProcurementPlan."Item Description";
                  "Unit of Measure":=ProcurementPlan."Unit of Measure";
                  Amount:=ProcurementPlan."Estimated Cost";
                  //"Unit Cost":=ProcurementPlan."Unit Cost";
                   //Budgeted:=BudgetLines.Amount;
                 "Budget Amount":=ProcurementPlan."Estimated Cost";*/

                END;

                ProcurementPlan.RESET;
                 ProcurementPlan.SETRANGE("Plan Year","Procurement Plan");
                 ProcurementPlan.SETRANGE("Plan Item No","Procurement Plan Item");
                 IF ProcurementPlan.FINDSET THEN BEGIN
                   "General Item Category":=ProcurementPlan."General Item Category";
                   IF ProcurementPlan."Procurement Type"=ProcurementPlan."Procurement Type"::Goods THEN
                   "General Item Category":='GOODS';
                   IF ProcurementPlan."Procurement Type"=ProcurementPlan."Procurement Type"::Service THEN
                   "General Item Category":='Service';
                   IF ProcurementPlan."Procurement Type"=ProcurementPlan."Procurement Type"::Works THEN
                   "General Item Category":='Works';
                   "Item Category":=ProcurementPlan."Item Category";
                   "Job No.":=ProcurementPlan."Job ID";
                   "Job Task No.":=ProcurementPlan."Job Task No.";
                   IF GeneralItem.GET("Item Category") THEN BEGIN
                  // cc now "Service/Item Code":=GeneralItem."Item No";
                  //cc now Item.RESET;
                // cc now Item.SETRANGE("No.","Service/Item Code");
                // cc now IF Item.FIND('-') THEN BEGIN
                  // cc now  Description:=Item.Description;
                // cc now END;
                //cc now Type:=Type::Item;
                //cc now "No.":=GeneralItem."Item No";
                   END;
                   END;
            end;
        }
        field(70002; "Requisition Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ",Approved,Rejected;
        }
        field(70003; "Requisition Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70004; "Requisition Type1"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,None,Purchase Requisition,Store Requisition,Imprest,Claim-Accounting,Appointment,Payment Voucher';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,"Purchase Requisition","Store Requisition",Imprest,"Claim-Accounting",Appointment,"Payment Voucher";
        }
        field(70005; Committed; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70006; "Request Generated"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70007; "Process Type"; Code[10])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Purchase Header"."Process Type" where("No." = field("Document No.")));
        }
        field(70008; "Contract No"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(70009; "Activity Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',WorkPlan,Admin & PE,Proc Plan';
            OptionMembers = " ",WorkPlan,"Admin & PE","Proc Plan";

            trigger OnValidate()
            begin
                /*
                CashMngt.GET;
                GLSetup.GET;
                "Current Budget":=GLSetup."Current Budget";
                //message('%1',"Current Budget");
                */
            end;
        }
        field(70010; Activity; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70011; "Current Budget"; Code[20])
        {
            TableRelation = "G/L Budget Name";
            DataClassification = ToBeClassified;
        }
        field(70012; "BD Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70013; "Purchase Type"; Code[30])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Purchase Header"."Process Type" where("No." = field("Document No.")));
        }
        field(70014; "Requisition No"; Code[20])
        {
            TableRelation = "Requisition Header1";
            DataClassification = ToBeClassified;
        }
        field(70015; "Department Code"; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Department), "Direct Reports To" = field("Directorate Code"));
        }
        field(70016; "Directorate Code"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Directorate));
        }
        field(70017; Division; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const("Division/Section"), "Direct Reports To" = field("Department Code"));
            Description = 's';
        }
        field(70027; "General Item Category"; Code[20])
        {
            TableRelation = "General Item Categories".Code;
            DataClassification = ToBeClassified;
        }
        field(70028; "Item Description"; Text[60])
        {
            DataClassification = ToBeClassified;
        }
        field(70029; Specifications; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(70030; "Direct Unit Cost Inc. VAT"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Direct Unit Cost":="Direct Unit Cost Inc. VAT";
                VALIDATE("Direct Unit Cost");
            end;
        }
        field(70031; "Entry No"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(70032; "Workplan Task No."; Code[20])
        {
            TableRelation = "Job Task"."Job Task No." where("Job Task Type" = const(Posting), "Job No." = field("Job No."), "Global Dimension 1 Code" = field("Shortcut Dimension 1 Code"));
            DataClassification = ToBeClassified;
            Caption = 'Job Task No.';

            trigger OnValidate()
            begin
                VALIDATE("Job Task No.","Workplan Task No.");
            end;
        }
        field(70033; Comment; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(70034; "Linked IFS No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70035; "Linked LPO No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70036; "Procurement Plan ID"; Code[10])
        {
            TableRelation = "Procurement Plan".Code;
            DataClassification = ToBeClassified;
        }
        field(70037; "Procurement Plan Entry No"; Integer)
        {
            // BC29: Field type Code is not convertible to field type Integer.
            // TableRelation = "Procurement Plan Entry"."Entry No." where("Procurement Plan ID" = field("Procurement Plan Entry No"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                /* PlanItem.RESET;
                 PlanItem.SETRANGE("Plan Item No","Procurement Plan Item");
                 IF PlanItem.FIND('-') THEN
                   "Procurement Plan Item Descript":=PlanItem."Item Description";*/
            end;
        }
        field(70038; "Quantity Partial Issued"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70039; "Ordered PRN"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(53700; Test; Code[10])
        {
            // Field ID 8603700 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
    }

    var
        GeneralItem: Record "Item Category";
        Item: Record Item;
        ProcurementPlan: Record "Procurement Plan 1";
        PurchHeaderCustom: Record "Purchase Header";
        PurchLine2Custom: Record "Purchase Line";
}
