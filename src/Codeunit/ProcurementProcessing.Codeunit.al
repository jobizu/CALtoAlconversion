codeunit 70000 "Procurement Processing"
{

    trigger OnRun()
    begin
    end;

    var
        Text000: Label 'Purchases Setup doesn''''nt exist';
        ConfirmManagement: Codeunit "Confirm Management";
        ProctSetup: Record "Procurement Setup";
        Text001: Label 'Are you sure you want to Post?';

    procedure LPOCommittment(var PurchHeader: Record "Purchase Header")
    var
        PurchaseLines: Record "Purchase Line";
        Committments: Record "Commitment Entries1";
        Item: Record Item;
        GLAccount: Record "G/L Account";
        FixedAsset: Record "Fixed Asset";
        EntryNo: Integer;
        InventoryPostingSetup: Record "Inventory Posting Setup";
        FixedAssetPG: Record "FA Posting Group";
        GenLedSetup: Record "General Ledger Setup";
        InventoryAccount: Code[20];
        AcquisitionAccount: Code[20];
        BudgetAmount: Decimal;
        Expenses: Decimal;
        BudgetAvailable: Decimal;
        CommitmentEntries: Record "Commitment Entries1";
        CommittedAmount: Decimal;
        Vendor: Record Vendor;
        Procurementplan: Record "Procurement Plan 1";
    begin


        PurchaseLines.RESET;
        PurchaseLines.SETRANGE(PurchaseLines."Document No.",PurchHeader."No.");
        //PurchaseLines.SETRANGE(PurchaseLines."Document Type",PurchaseLines."Document Type"::Order);
         IF PurchaseLines.FINDFIRST THEN BEGIN
           IF Committments.FINDLAST THEN
             EntryNo:=Committments."Entry No";
           REPEAT
             Committments.INIT;
             Committments."Commitment No":=PurchHeader."No.";
             Committments.Type:=Committments.Type::Committed;
            // PurchHeader.VALIDATE("Order Date");
             IF PurchHeader."Order Date"=0D THEN
             ERROR('Please enter the order date');
             Committments."Commitment Date":=PurchHeader."Order Date";
             Committments."Global Dimension 1 Code":=PurchaseLines."Shortcut Dimension 1 Code";
             Committments."Global Dimension 2 Code":=PurchaseLines."Shortcut Dimension 2 Code";
             //Case of G/L Account,Item,Fixed Asset
             CASE PurchaseLines.Type OF
             PurchaseLines.Type::Item:
             BEGIN
             Item.RESET;
              IF Item.GET(PurchaseLines."No.") THEN
                IF Item."Inventory Posting Group"='' THEN
                    ERROR('Assign Posting Group to Item No %1',Item."No.");
                   InventoryPostingSetup.GET(PurchaseLines."Location Code",Item."Inventory Posting Group");
                   InventoryAccount:=InventoryPostingSetup."Inventory Account";
                   Committments.GLAccount:=InventoryAccount;
             END;
             PurchaseLines.Type::"G/L Account":
             BEGIN
              Committments.GLAccount:=PurchaseLines."No.";
             END;
             PurchaseLines.Type::"Fixed Asset":
             BEGIN
               IF FixedAssetPG.GET(PurchaseLines."Posting Group") THEN BEGIN
                  FixedAssetPG.TESTFIELD("Acquisition Cost Account");
               AcquisitionAccount:=FixedAssetPG."Acquisition Cost Account";
               Committments.GLAccount:=AcquisitionAccount;
               END;
             END;
             END;
            Committments.Amount:=PurchaseLines."Line Amount";
            Committments."Procurement Plan":=PurchaseLines."Procurement Plan";
            Committments."Vote Item":=PurchaseLines."Procurement Plan Item";

            //Confirm the Amount to be issued does not exceed the budget and amount Committed
             //Get Budget for the G/L
             /*GenLedSetup.GET;
             GLAccount.SETFILTER(GLAccount."Budget Filter",GenLedSetup."Current Budget");
             CASE PurchaseLines.Type OF
             PurchaseLines.Type::Item:
             BEGIN
                  GLAccount.SETRANGE(GLAccount."No.",InventoryAccount);
             END;
             PurchaseLines.Type::"G/L Account":
             BEGIN
               GLAccount.SETRANGE(GLAccount."No.",PurchaseLines."No.");
             END;
             PurchaseLines.Type::"Fixed Asset":
               GLAccount.SETRANGE(GLAccount."No.",AcquisitionAccount);
             END;

             GLAccount.CALCFIELDS(GLAccount."Budgeted Amount",GLAccount."Net Change");


             //Get budget amount avaliable
           // GLAccount.SETRANGE(GLAccount."Date Filter",GenLedSetup."Current Budget Start Date",PurchHeader."Order Date");
             IF GLAccount.FIND('-') THEN BEGIN
              GLAccount.CALCFIELDS(GLAccount."Budgeted Amount",GLAccount."Net Change");
              BudgetAmount:=GLAccount."Budgeted Amount";
              Expenses:=GLAccount."Net Change";
              BudgetAvailable:=GLAccount."Budgeted Amount"-GLAccount."Net Change";
             END;*/
           //Get Budget for the G/L
          // MESSAGE('Hie');
           Procurementplan.RESET;
           Procurementplan.SETRANGE("Plan Year",PurchaseLines."Procurement Plan");
           Procurementplan.SETRANGE("Plan Item No",PurchaseLines."Procurement Plan Item");
           IF Procurementplan.FINDSET THEN BEGIN
           Procurementplan.CALCFIELDS(Actual,Commitment);
           BudgetAmount:=Procurementplan."Estimated Cost";
              Expenses:=Procurementplan.Actual;
              BudgetAvailable:=Procurementplan."Estimated Cost"-Procurementplan.Actual;
              CommittedAmount:=Procurementplan.Commitment;
             END;

          /*//Get committed Amount
          CommittedAmount:=0;
          CommitmentEntries.RESET;
          CommitmentEntries.SETCURRENTKEY(CommitmentEntries.GLAccount);
          IF PurchaseLines.Type=PurchaseLines.Type::Item THEN
           CommitmentEntries.SETRANGE(CommitmentEntries.GLAccount,InventoryAccount);
          IF PurchaseLines.Type=PurchaseLines.Type::"G/L Account" THEN
           CommitmentEntries.SETRANGE(CommitmentEntries.GLAccount,PurchaseLines."No.");
          IF PurchaseLines.Type=PurchaseLines.Type::"Fixed Asset" THEN
           CommitmentEntries.SETRANGE(CommitmentEntries.GLAccount,AcquisitionAccount);
          {CommitmentEntries.SETRANGE(CommitmentEntries."Commitment Date",GenLedSetup."Current Budget Start Date",
                                     PurchHeader."Order Date");}
          CommitmentEntries.CALCSUMS(CommitmentEntries.Amount);
          CommittedAmount:=CommitmentEntries.Amount;*/

          IF LineCommitted(PurchHeader."No.",PurchaseLines."No.",PurchaseLines."Line No.")THEN
             MESSAGE('Line No %1 has been commited',PurchaseLines."Line No.")
          ELSE

          IF CommittedAmount+PurchaseLines."Line Amount">BudgetAvailable THEN
             ERROR('You have Exceeded Budget for G/L Account No %1 By %2 Budget Available %3 CommittedAmount %4'
             ,Committments.GLAccount,
             ABS(BudgetAvailable-(CommittedAmount+PurchaseLines."Line Amount")),BudgetAvailable,CommittedAmount);

            Committments."User ID":=USERID;
            Committments."Document No.":=PurchHeader."No.";
            Committments.No:=PurchaseLines."No.";
            Committments."Line No.":=PurchaseLines."Line No.";
            Committments."Account Type":=Committments."Account Type"::Vendor;
            Committments."Commitment Type":=Committments."Commitment Type"::LPO;
            Committments."Account No.":=PurchaseLines."Buy-from Vendor No.";
            IF Vendor.GET(PurchaseLines."Buy-from Vendor No.") THEN
            Committments."Account Name":=Vendor.Name;
            Committments.Description:=PurchaseLines.Description;

            //Check whether line is committed.
           IF NOT LineCommitted(PurchHeader."No.",PurchaseLines."No.",PurchaseLines."Line No.")THEN BEGIN
                EntryNo:=EntryNo+1;
                Committments."Entry No":=EntryNo;
                Committments.INSERT;
                PurchaseLines.Committed:=TRUE;
                PurchaseLines.MODIFY;
            END;
           UNTIL PurchaseLines.NEXT=0;
           END;
           MESSAGE('Items Committed Successfully and the balance is %1',
           ABS(BudgetAvailable-(CommittedAmount+PurchaseLines."Line Amount")));
    end;

    procedure LineCommitted(var CommittmentNo: Code[20]; var No: Code[20]; var LineNo: Integer) Exists: Boolean
    var
        Committed: Record "Commitment Entries1";
    begin

        Exists:=FALSE;
        Committed.RESET;
        Committed.SETRANGE(Committed."Commitment No",CommittmentNo);
        Committed.SETRANGE(Committed.No,No);
        Committed.SETRANGE(Committed."Line No.",LineNo);
        IF Committed.FIND('-') THEN
        Exists:=TRUE;
    end;

    procedure ReverseLPOCommittment(var PurchHeader: Record "Purchase Header")
    var
        Committment: Record "Commitment Entries1";
        PurchLine: Record "Purchase Line";
        EntryNo: Integer;
        Item: Record Item;
        InventoryPostingSetup: Record "Inventory Posting Setup";
        FixedAssetPG: Record "FA Posting Group";
        GenLedSetup: Record "General Ledger Setup";
        InventoryAccount: Code[20];
        AcquisitionAccount: Code[20];
        Vendor: Record Vendor;
        FixedAsset: Record "Fixed Asset";
    begin

        IF CONFIRM('Are you sure you want to reverse the committed entries for Document no '+PurchHeader."No."+'?',FALSE)=TRUE THEN BEGIN
           Committment.RESET;
           Committment.SETRANGE(Committment."Commitment No",PurchHeader."No.");
           IF Committment.FIND('-') THEN BEGIN
              Committment.DELETEALL;
           END;
           PurchLine.RESET;
           //PurchLine.SETRANGE(PurchLine."Document Type",PurchLine."Document Type"::Order);
           PurchLine.SETRANGE(PurchLine."Document No.",PurchHeader."No.");
           IF PurchLine.FINDFIRST THEN BEGIN
            REPEAT

            //Insert Reversal entries in the committment entries table
            IF Committment.FIND('+') THEN
               EntryNo:=Committment."Entry No";
               EntryNo:=EntryNo+1;
             IF LineCommitted(PurchHeader."No.",PurchLine."No.",PurchLine."Line No.")THEN BEGIN
                Committment.INIT;
                Committment."Entry No":=EntryNo;
                Committment."Commitment No":=PurchHeader."No.";
                Committment.Type:=Committment.Type::Reversal;
                Committment."Commitment Date":=PurchLine."Order Date";
                //Dimensions
                Committment."Global Dimension 1 Code":=PurchLine."Shortcut Dimension 1 Code";
                Committment."Global Dimension 2 Code":=PurchLine."Shortcut Dimension 2 Code";
                //Dimensions
                //Case of G/L Account,Item,Fixed Asset
                CASE PurchLine.Type OF
                PurchLine.Type::Item:
                BEGIN
                Item.RESET;
                 IF Item.GET(PurchLine."No.") THEN
                   IF Item."Inventory Posting Group"='' THEN
                       ERROR('Assign Posting Group to Item No %1',Item."No.");
                      InventoryPostingSetup.GET(PurchLine."Location Code",Item."Inventory Posting Group");
                      InventoryAccount:=InventoryPostingSetup."Inventory Account";
                      Committment.GLAccount:=InventoryAccount;
                END;
                PurchLine.Type::"G/L Account":
                BEGIN
                 Committment.GLAccount:=PurchLine."No.";
                END;
                PurchLine.Type::"Fixed Asset":
                BEGIN
                  FixedAsset.RESET;
                  FixedAsset.GET(PurchLine."No.");
                  FixedAssetPG.GET(FixedAsset."FA Posting Group");
                  AcquisitionAccount:=FixedAssetPG."Acquisition Cost Account";
                  Committment.GLAccount:=AcquisitionAccount;
                END;
                END;
               Committment.Amount:=-PurchLine."Line Amount";

               Committment."User ID":=USERID;
               Committment."Document No.":=PurchHeader."No.";
               Committment.No:=PurchLine."No.";
               Committment."Account Type":=Committment."Account Type"::Vendor;
               Committment."Account No.":=PurchLine."Buy-from Vendor No.";
               IF Vendor.GET(PurchLine."Buy-from Vendor No.") THEN
               Committment."Account Name":=Vendor.Name;
               Committment.Description:=PurchLine.Description;

               Committment.INSERT;

            //Mark entries as uncommited
            PurchLine.Committed:=FALSE;
            PurchLine.MODIFY;
            END;

            UNTIL PurchLine.NEXT=0;
            END;
           MESSAGE('Committed entries for Order No %1 Have been reversed Successfully',PurchHeader."No.");
        END;
    end;

    procedure UncommitLPO(var PurchHeader: Record "Purchase Header")
    var
        Committment: Record "Commitment Entries1";
        PurchLine: Record "Purchase Line";
        EntryNo: Integer;
        Item: Record Item;
        InventoryPostingSetup: Record "Inventory Posting Setup";
        FixedAssetPG: Record "FA Posting Group";
        GenLedSetup: Record "General Ledger Setup";
        InventoryAccount: Code[20];
        AcquisitionAccount: Code[20];
        Vendor: Record Vendor;
        FixedAsset: Record "Fixed Asset";
    begin
        /*//Post Reversals to committment entries
           PurchLine.RESET;
           PurchLine.SETRANGE(PurchLine."Document Type",PurchLine."Document Type"::Order);
           PurchLine.SETRANGE(PurchLine."Document No.",PurchHeader."No.");
           IF PurchLine.FIND('-') THEN BEGIN
            IF Committment.FIND('+') THEN
               EntryNo:=Committment."Time Stamp";
               EntryNo:=EntryNo+1;
              REPEAT
              IF LineCommitted(PurchHeader."No.",PurchLine."No.",PurchLine."Line No.") THEN BEGIN
                Committment.INIT;
                Committment."Time Stamp":=EntryNo;
                Committment."Entry No":=PurchHeader."No.";
                Committment."Document No.":=Committment."Document No."::"1";
                Committment."Commitment Date":=PurchLine."Order Date";
                //Dimensions
                Committment.Description:=PurchLine."Shortcut Dimension 1 Code";
                Committment."Global Dimension 2":=PurchLine."Shortcut Dimension 2 Code";
                //Dimensions
                //Case of G/L Account,Item,Fixed Asset
                CASE PurchLine.Type OF
                PurchLine.Type::Item:
                BEGIN
                Item.RESET;
                 IF Item.GET(PurchLine."No.") THEN
                   IF Item."Inventory Posting Group"='' THEN
                       ERROR('Assign Posting Group to Item No %1',Item."No.");
                      InventoryPostingSetup.GET(PurchLine."Location Code",Item."Inventory Posting Group");
                      InventoryAccount:=InventoryPostingSetup."Inventory Account";
                      Committment.Amount:=InventoryAccount;
                END;
                PurchLine.Type::"G/L Account":
                BEGIN
                 Committment.Amount:=PurchLine."No.";
                END;
                PurchLine.Type::"Fixed Asset":
                BEGIN
                  FixedAsset.RESET;
                  FixedAsset.GET(PurchLine."No.");
                  FixedAssetPG.GET(FixedAsset."FA Posting Group");
                  AcquisitionAccount:=FixedAssetPG."Acquisition Cost Account";
                  Committment.Amount:=AcquisitionAccount;
                END;
                END;
               Committment."Budget Line":=-PurchLine."Line Amount";

               Committment."Global Dimension 1 Code":=USERID;
               Committment."Commitment Type":=PurchHeader."No.";
               Committment."User ID":=PurchLine."No.";
               Committment."Line No.":=PurchLine."Line No.";
               Committment."Account Type":=Committment."Account Type"::"2";
               Committment."Account No.":=PurchLine."Buy-from Vendor No.";
               IF Vendor.GET(PurchLine."Buy-from Vendor No.") THEN
               Committment."Account Name":=Vendor.Name;
               Committment.Description:=PurchLine.Description;

               Committment.INSERT;
            END;
            UNTIL PurchLine.NEXT=0;
          END;
          //End Post Reversal to Committment entries
        */
    end;

    procedure LastCommittment(var CommittmentNo: Code[20]; var No: Code[20]; var LineNo: Integer) CommittmentAmt: Decimal
    var
        Committed: Record "Commitment Entries1";
    begin

        Committed.RESET;
        Committed.SETRANGE(Committed."Commitment No",CommittmentNo);
        Committed.SETRANGE(Committed.No,No);
        Committed.SETRANGE(Committed."Line No.",LineNo);
        IF Committed.FIND('-') THEN
        EXIT(Committed.Amount);
    end;

    procedure ImprestCommittment(var ImprestHeader: Record Payments)
    var
        ImprestLines: Record "Imprest Lines";
        Committments: Record "Commitment Entries1";
        EntryNo: Integer;
        BudgetAmount: Decimal;
        Expenses: Decimal;
        BudgetAvailable: Decimal;
        CommittedAmount: Decimal;
        CommitmentEntries: Record "Commitment Entries1";
        GenLedSetup: Record "General Ledger Setup";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        BudgetBal: Decimal;
        CommittedAmntSoFar: Decimal;
        WorkCode: Code[30];
        comm: Record "Commitment Entries1";
        EntryN: Integer;
    begin
         comm.RESET;
        IF  comm.FINDLAST THEN BEGIN
         IF comm."Entry No"=0 THEN
           EntryNo:=1
         ELSE
           EntryNo:=comm."Entry No"+1;
         END ELSE
         EntryNo:=1;

         Committments.INIT;
         Committments."Commitment No":=ImprestHeader."No.";
         Committments.Type:=Committments.Type::Committed;
         Committments."Commitment Type":=Committments."Commitment Type"::IMPREST;
         Committments."Commitment Date":=ImprestHeader.Date;
         Committments."Global Dimension 1 Code":=ImprestHeader."Shortcut Dimension 1 Code";
         Committments."Global Dimension 2 Code":=ImprestHeader."Shortcut Dimension 2 Code";
         Committments."User ID":=USERID;
         Committments."Document No.":=ImprestHeader."No.";
         Committments."Account Type":=Committments."Account Type"::Employee;
         Committments.Job:=ImprestHeader.Job;
         ImprestHeader.CALCFIELDS(ImprestHeader."Imprest Amount");
         Committments.Amount:=ImprestHeader."Imprest Amount";
         Committments."Job Task No":=ImprestHeader."Job Task No";
         Committments."Account No.":=ImprestHeader."Account No.";
         Committments."Account Name":=ImprestHeader."Account Name";
         Committments.Description:=ImprestHeader."Account Name";
        //Check whether line is committed.
        //IF NOT LineCommitted(PurchHeader."No.",PurchaseLines."No.",PurchaseLines."Line No.")THEN BEGIN
         Committments."Entry No":=EntryNo;
         Committments.INSERT;
    end;

    procedure ImprestUnCommittment(var ImprestHeader: Record Payments)
    var
        ImprestLines: Record "Imprest Lines";
        Committments: Record "Commitment Entries1";
        EntryNo: Integer;
        BudgetAmount: Decimal;
        Expenses: Decimal;
        BudgetAvailable: Decimal;
        CommittedAmount: Decimal;
        CommitmentEntries: Record "Commitment Entries1";
        GenLedSetup: Record "General Ledger Setup";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        CashMngt: Record "Cash Management  Setup";
        UncommittmentDate: Date;
    begin

        ImprestLines.RESET;
          IF ImprestLines.FINDFIRST THEN BEGIN
            IF Committments.FINDLAST THEN
              EntryNo:=Committments."Entry No";

               Committments.RESET;
               Committments.SETRANGE(Committments."Commitment No",ImprestHeader."Imprest Issue Doc. No");
               Committments.SETRANGE(Committments.Type,Committments.Type::Committed);
               IF Committments.FIND('-') THEN
                 Committments.Type:=Committments.Type::Reversal;
                 Committments."Uncommittment Date":=TODAY;
                 Committments.MODIFY;

           END;
    end;

    procedure CheckLPOCommittment(var PurchHeader: Record "Purchase Header")
    var
        PurchaseLines: Record "Purchase Line";
        Committments: Record "Commitment Entries1";
        Item: Record Item;
        GLAccount: Record "G/L Account";
        FixedAsset: Record "Fixed Asset";
        EntryNo: Integer;
        InventoryPostingSetup: Record "Inventory Posting Setup";
        FixedAssetPG: Record "FA Posting Group";
        GenLedSetup: Record "General Ledger Setup";
        InventoryAccount: Code[20];
        AcquisitionAccount: Code[20];
        BudgetAmount: Decimal;
        Expenses: Decimal;
        BudgetAvailable: Decimal;
        CommitmentEntries: Record "Commitment Entries1";
        CommittedAmount: Decimal;
        Vendor: Record Vendor;
        Procurementplan: Record "Procurement Plan 1";
    begin


        PurchaseLines.RESET;
        PurchaseLines.SETRANGE(PurchaseLines."Document No.",PurchHeader."No.");
        //PurchaseLines.SETRANGE(PurchaseLines."Document Type",PurchaseLines."Document Type"::Order);
         IF PurchaseLines.FINDFIRST THEN BEGIN
           REPEAT

           Procurementplan.RESET;
           Procurementplan.SETRANGE("Plan Year",PurchaseLines."Procurement Plan");
           Procurementplan.SETRANGE("Plan Item No",PurchaseLines."Procurement Plan Item");
           IF Procurementplan.FINDSET THEN BEGIN
           Procurementplan.CALCFIELDS(Actual,Commitment);
           BudgetAmount:=Procurementplan."Estimated Cost";
              Expenses:=Procurementplan.Actual;
              BudgetAvailable:=Procurementplan."Estimated Cost"-Procurementplan.Actual;
              CommittedAmount:=Procurementplan.Commitment;
             END;
           IF LineCommitted(PurchHeader."No.",PurchaseLines."No.",PurchaseLines."Line No.")THEN
             MESSAGE('Line No %1 has been commited',PurchaseLines."Line No.")
          ELSE

          IF CommittedAmount+PurchaseLines."Line Amount">BudgetAvailable THEN
             ERROR('You have Exceeded Budget for G/L Account No %1 By %2 Budget Available %3 CommittedAmount %4'
             ,Committments.GLAccount,
             ABS(BudgetAvailable-(CommittedAmount+PurchaseLines."Line Amount")),BudgetAvailable,CommittedAmount);

           UNTIL PurchaseLines.NEXT=0;
           END;
           MESSAGE('Budget is available for the item and the balance is %1',
           ABS(BudgetAvailable-(CommittedAmount+PurchaseLines."Line Amount")));
    end;

    procedure GenerateRFQ(PurchLines: Record "Purchase Line")
    var
        RequestRec: Record "Procurement Request";
        RequestLine: Record "Procurement Request Lines";
        RequestLines: Record "Purchase Line";
        RequisitionHeader: Record "Purchase Header";
        ProcurementRequest: Record "Procurement Request";
        ProcurementRequestLine: Record "Procurement Request Lines";
        LineNo: Integer;
        NoSeriesMgt: Codeunit "No. Series";
        PPSetup: Record "Purchases & Payables Setup";
    begin
        //WITH PurchLines DO BEGIN
          PurchLines.RESET;
          //PurchLines.SETRANGE(PurchLines.Select2,TRUE);
          //PurchLines.SETRANGE(PurchLines."Request Generated",FALSE);
          PurchLines.SETRANGE("Document No.",PurchLines."Document No.");
          IF PurchLines.FIND('-') THEN
          BEGIN
          RequisitionHeader.RESET;
          RequisitionHeader.SETRANGE("No.",PurchLines."Document No.");
          IF RequisitionHeader.FINDSET THEN
          BEGIN
            PurchLines.CALCFIELDS(PurchLines."Process Type");
          ProcurementRequest.INIT;
          IF PurchLines."Process Type"='RFP' THEN
          ProcurementRequest."Process Type":=ProcurementRequest."Process Type"::RFP
          ELSE
          ProcurementRequest."Process Type":=ProcurementRequest."Process Type"::RFQ;
          IF NOT PPSetup.GET THEN
           ERROR(Text000);
           CASE ProcurementRequest."Process Type" OF
             ProcurementRequest."Process Type"::RFQ:
              BEGIN
                PPSetup.TESTFIELD("Request for Quotation Nos.");
                ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Request for Quotation Nos.", TODAY);
              END;
             ProcurementRequest."Process Type"::RFP:
              BEGIN
                PPSetup.TESTFIELD("Request for Proposals Nos.");
                ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Request for Proposals Nos.", TODAY);
              END;
             ProcurementRequest."Process Type"::Tender:
              BEGIN
                PPSetup.TESTFIELD("Tenders Nos");

                ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Tenders Nos", TODAY);
              END;
           END;
           RequisitionHeader.RESET;
           RequisitionHeader.SETRANGE("No.",PurchLines."Document No.");
           IF RequisitionHeader.FINDSET THEN
          ProcurementRequest.Title:=RequisitionHeader.Description;
          ProcurementRequest."Requisition No":=PurchLines."Document No.";
          ProcurementRequest."Issued Date":=TODAY;
          ProcurementRequest."Creation Date":=TODAY;
          ProcurementRequest."Procurement Plan No":=PurchLines."Procurement Plan";
          //ProcurementRequest."Procurement Plan Item":=PurchLines."Procurement Plan Item";
          ProcurementRequest."User ID":=USERID;
          ProcurementRequest.INSERT(TRUE);
          END;
          REPEAT
          LineNo:=LineNo+10000;
          ProcurementRequestLine.INIT;
         // ProcurementRequestLine.TRANSFERFIELDS(PurchLines);
          ProcurementRequestLine."Requisition No":=ProcurementRequest.No;
          ProcurementRequestLine."Line No":=LineNo;
          ProcurementRequestLine.Type:=PurchLines.Type;
          ProcurementRequestLine.No:=PurchLines."No.";
          ProcurementRequestLine.Description:=PurchLines.Description;
          ProcurementRequestLine.Quantity:=PurchLines.Quantity;
          ProcurementRequestLine."Unit of Measure":=PurchLines."Unit of Measure";
          ProcurementRequestLine."Unit Price":=PurchLines."Unit Price (LCY)";
          //ProcurementRequestLine.Amount:=PurchLines."Line Amount";
          ProcurementRequestLine."Procurement Plan":=PurchLines."Procurement Plan";
          ProcurementRequestLine."Procurement Plan Item":=PurchLines."Procurement Plan Item";
          ProcurementRequestLine."Budget Line":=PurchLines."Procurement Plan";
          ProcurementRequestLine."Global Dimension 1 Code":=PurchLines."Shortcut Dimension 1 Code";
          //ProcurementRequestLine."Amount LCY":=PurchLines.Amount;
          ProcurementRequestLine.Select:=PurchLines.Select2;
          ProcurementRequestLine."Request Generated":=PurchLines."Request Generated";
          //ProcurementRequestLine."Supplier Category":=PurchLines.Subtyp
          //ProcurementRequestLine."Vendor No":=PurchLines.ve
          ProcurementRequestLine.Ordered:=PurchLines.Ordered;
          ProcurementRequestLine."Order Date":=PurchLines."Order Creation date";
          ProcurementRequestLine."Current Budget":=PurchLines."Procurement Plan";
          ProcurementRequestLine.Specifications:=PurchLines.Specifications;
          //ProcurementRequestLine.TRANSFERFIELDS(PurchLines);
          IF NOT ProcurementRequestLine.GET(ProcurementRequest.No,LineNo) THEN
          ProcurementRequestLine.INSERT;
          PurchLines."Request Generated":=TRUE;
          PurchLines.MODIFY;
          UNTIL PurchLines.NEXT=0;
          END;

          MESSAGE('Document %1 Created successfully, Kindly Proceed to Quotations List',ProcurementRequest.No);
          PAGE.RUN(70026,ProcurementRequest);
         // END;
    end;

    procedure GenerateDirect(PurchLines: Record "Purchase Line")
    var
        RequestRec: Record "Procurement Request";
        RequestLine: Record "Procurement Request Lines";
        RequestLines: Record "Purchase Line";
        RequisitionHeader: Record "Purchase Header";
        ProcurementRequest: Record "Procurement Request";
        ProcurementRequestLine: Record "Procurement Request Lines";
        LineNo: Integer;
        NoSeriesMgt: Codeunit "No. Series";
        PPSetup: Record "Purchases & Payables Setup";
    begin
        //WITH PurchLines DO BEGIN
          PurchLines.RESET;
          //PurchLines.SETRANGE(PurchLines.Select2,TRUE);
          //PurchLines.SETRANGE(PurchLines."Request Generated",FALSE);
          PurchLines.SETRANGE("Document No.",PurchLines."Document No.");
          IF PurchLines.FIND('-') THEN
          BEGIN
          RequisitionHeader.RESET;
          RequisitionHeader.SETRANGE("No.",PurchLines."Document No.");
          IF RequisitionHeader.FINDSET THEN
          BEGIN
            PurchLines.CALCFIELDS(PurchLines."Process Type");
          ProcurementRequest.INIT;

          ProcurementRequest."Process Type":=ProcurementRequest."Process Type"::Direct;
          IF NOT PPSetup.GET THEN
           ERROR(Text000);


                PPSetup.TESTFIELD("Direct Prcmnt Nos");
                ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Direct Prcmnt Nos", TODAY);
             //END;
           END;
          ProcurementRequest.Title:=PurchLines.Description;
          ProcurementRequest."Requisition No":=PurchLines."Document No.";
          ProcurementRequest."Issued Date":=TODAY;
          ProcurementRequest."Creation Date":=TODAY;
          ProcurementRequest."Procurement Plan No":=PurchLines."Procurement Plan";
          //ProcurementRequest."Procurement Plan Item":=PurchLines."Procurement Plan Item";
          ProcurementRequest."User ID":=USERID;
          ProcurementRequest.INSERT(TRUE);
          //END;
          REPEAT
          LineNo:=LineNo+10000;
          ProcurementRequestLine.INIT;
         // ProcurementRequestLine.TRANSFERFIELDS(PurchLines);
          ProcurementRequestLine."Requisition No":=ProcurementRequest.No;
          ProcurementRequestLine."Line No":=LineNo;
          ProcurementRequestLine.Type:=PurchLines.Type;
          ProcurementRequestLine.No:=PurchLines."No.";
          ProcurementRequestLine.Description:=PurchLines.Description;
          ProcurementRequestLine.Quantity:=PurchLines.Quantity;
          ProcurementRequestLine."Unit of Measure":=PurchLines."Unit of Measure";
          ProcurementRequestLine."Unit Price":=PurchLines."Unit Price (LCY)";
          ProcurementRequestLine.Amount:=PurchLines."Line Amount";
          ProcurementRequestLine."Procurement Plan":=PurchLines."Procurement Plan";
          ProcurementRequestLine."Procurement Plan Item":=PurchLines."Procurement Plan Item";
          ProcurementRequestLine."Budget Line":=PurchLines."Procurement Plan";
          ProcurementRequestLine."Global Dimension 1 Code":=PurchLines."Shortcut Dimension 1 Code";
          ProcurementRequestLine."Amount LCY":=PurchLines.Amount;
          ProcurementRequestLine.Select:=PurchLines.Select2;
          ProcurementRequestLine."Request Generated":=PurchLines."Request Generated";
          //ProcurementRequestLine."Supplier Category":=PurchLines.Subtyp
          //ProcurementRequestLine."Vendor No":=PurchLines.ve
          ProcurementRequestLine.Ordered:=PurchLines.Ordered;
          ProcurementRequestLine."Order Date":=PurchLines."Order Creation date";
          ProcurementRequestLine."Current Budget":=PurchLines."Procurement Plan";
          ProcurementRequestLine.Specifications:=PurchLines.Specifications;
          //ProcurementRequestLine.TRANSFERFIELDS(PurchLines);
          IF NOT ProcurementRequestLine.GET(ProcurementRequest.No,LineNo) THEN
          ProcurementRequestLine.INSERT;
          PurchLines."Request Generated":=TRUE;
          PurchLines.MODIFY;
          UNTIL PurchLines.NEXT=0;
          END;

          MESSAGE('Direct Procurement Document %1 Created successfully, Kindly Proceed to Document no. List',ProcurementRequest.No);
         // END;
    end;

    procedure GenerateRFQDoc(PurchHeader: Record "Purchase Header")
    var
        RequestRec: Record "Procurement Request";
        RequestLine: Record "Procurement Request Lines";
        RequestLines: Record "Purchase Line";
        RequisitionHeader: Record "Purchase Header";
        ProcurementRequest: Record "Procurement Request";
        ProcurementRequestLine: Record "Procurement Request Lines";
        LineNo: Integer;
        NoSeriesMgt: Codeunit "No. Series";
        PPSetup: Record "Purchases & Payables Setup";
        PurchLines: Record "Purchase Line";
    begin
        //WITH PurchLines DO BEGIN
          PurchHeader.RESET;
          //PurchLines.SETRANGE(PurchLines.Select2,TRUE);
          //PurchLines.SETRANGE(PurchLines."Request Generated",FALSE);
          PurchHeader.SETRANGE("No.",PurchHeader."No.");
          IF PurchHeader.FIND('-') THEN
          BEGIN
          RequisitionHeader.RESET;
          RequisitionHeader.SETRANGE("No.",PurchHeader."No.");
          IF RequisitionHeader.FINDSET THEN
          BEGIN
            //PurchLines.CALCFIELDS(PurchLines."Process Type");
          ProcurementRequest.INIT;
          IF PurchHeader."Process Type"='RFP' THEN
          ProcurementRequest."Process Type":=ProcurementRequest."Process Type"::RFP
          ELSE
          ProcurementRequest."Process Type":=ProcurementRequest."Process Type"::RFQ;
          IF NOT PPSetup.GET THEN
           ERROR(Text000);
           CASE ProcurementRequest."Process Type" OF
             ProcurementRequest."Process Type"::RFQ:
              BEGIN
                PPSetup.TESTFIELD("Request for Quotation Nos.");
                ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Request for Quotation Nos.", TODAY);
              END;
             ProcurementRequest."Process Type"::RFP:
              BEGIN
                PPSetup.TESTFIELD("Request for Proposals Nos.");
                ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Request for Proposals Nos.", TODAY);
              END;
             ProcurementRequest."Process Type"::Tender:
              BEGIN
                PPSetup.TESTFIELD("Tenders Nos");
                ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Tenders Nos", TODAY);
              END;
           END;
          ProcurementRequest.Title:=PurchHeader.Description;
          ProcurementRequest."Requisition No":=PurchHeader."No.";
          ProcurementRequest."Issued Date":=TODAY;
          ProcurementRequest."Creation Date":=TODAY;
          ProcurementRequest."Procurement Plan No":=PurchLines."Procurement Plan";


          ProcurementRequest.Status:=  ProcurementRequest.Status::Open;
          //ProcurementRequest."Procurement Plan Item":=PurchLines."Procurement Plan Item";
          ProcurementRequest."User ID":=USERID;
          ProcurementRequest.INSERT(TRUE);
          END;
          //PurchLines.SETRANGE(PurchLines.Select2,TRUE);
          //PurchLines.SETRANGE(PurchLines."Request Generated",FALSE);
          PurchLines.RESET;
          PurchLines.SETRANGE("Document No.",PurchHeader."No.");
          IF PurchLines.FIND('-') THEN BEGIN
          REPEAT
          LineNo:=LineNo+10000;
          ProcurementRequestLine.INIT;
         // ProcurementRequestLine.TRANSFERFIELDS(PurchLines);
          ProcurementRequestLine."Requisition No":=ProcurementRequest.No;
          //ProcurementRequestLine."Line No":=LineNo;
          ProcurementRequestLine."Line No":=PurchLines."Line No.";
          ProcurementRequestLine.Type:=PurchLines.Type;
          ProcurementRequestLine.No:=PurchLines."No.";
          ProcurementRequestLine.Description:=PurchLines.Description;
          ProcurementRequestLine.Quantity:=PurchLines.Quantity;
          ProcurementRequestLine."Unit of Measure":=PurchLines."Unit of Measure";
          //ProcurementRequestLine."Unit Price":=PurchLines."Unit Price (LCY)";//commented by Morris
          ProcurementRequestLine."Unit Price":=PurchLines."Direct Unit Cost";
          ProcurementRequestLine.Amount:=PurchLines."Line Amount";
          ProcurementRequestLine."Procurement Plan":=PurchLines."Procurement Plan";
          ProcurementRequestLine."Procurement Plan Item":=PurchLines."Procurement Plan Item";
          ProcurementRequestLine."Budget Line":=PurchLines."Procurement Plan";
          ProcurementRequestLine."Global Dimension 1 Code":=PurchLines."Shortcut Dimension 1 Code";
          ProcurementRequestLine."Amount LCY":=PurchLines.Amount;
          ProcurementRequestLine.Select:=PurchLines.Select2;
          ProcurementRequestLine."Request Generated":=PurchLines."Request Generated";
          //ProcurementRequestLine."Supplier Category":=PurchLines.Subtyp
          //ProcurementRequestLine."Vendor No":=PurchLines.ve
          ProcurementRequestLine.Ordered:=PurchLines.Ordered;
          ProcurementRequestLine."Order Date":=PurchLines."Order Creation date";
          ProcurementRequestLine."Current Budget":=PurchLines."Procurement Plan";
          ProcurementRequestLine.Specifications:=PurchLines.Specifications;
          ProcurementRequestLine."Job No.":=PurchLines."Job No."; //*****Hunaina 28.11.2019 Job No. from PRN to RFQ
          ProcurementRequestLine."Job Task No.":=PurchLines."Job Task No."; //*****Hunaina 28.11.2019 Job Task No. from PRN to RFQ
          //ProcurementRequestLine.TRANSFERFIELDS(PurchLines);
          IF NOT ProcurementRequestLine.GET(ProcurementRequest.No,LineNo) THEN
          ProcurementRequestLine.INSERT;
          PurchLines."Request Generated":=TRUE;
          PurchLines.MODIFY;
          UNTIL PurchLines.NEXT=0;
          END;
          END;

          MESSAGE('Document %1 Created successfully',ProcurementRequest.No);
          PAGE.RUN(70026,ProcurementRequest);
        //END;
    end;

    procedure GenerateDirectDOC(PurchHeader: Record "Purchase Header")
    var
        RequestRec: Record "Procurement Request";
        RequestLine: Record "Procurement Request Lines";
        RequestLines: Record "Purchase Line";
        RequisitionHeader: Record "Purchase Header";
        ProcurementRequest: Record "Procurement Request";
        ProcurementRequestLine: Record "Procurement Request Lines";
        LineNo: Integer;
        NoSeriesMgt: Codeunit "No. Series";
        PPSetup: Record "Purchases & Payables Setup";
        PurchLines: Record "Purchase Line";
    begin
        //WITH PurchLines DO BEGIN
          PurchHeader.RESET;
          //PurchLines.SETRANGE(PurchLines.Select2,TRUE);
          //PurchLines.SETRANGE(PurchLines."Request Generated",FALSE);
          PurchHeader.SETRANGE("No.",PurchHeader."No.");
          IF PurchHeader.FIND('-') THEN
          BEGIN

          RequisitionHeader.RESET;
          RequisitionHeader.SETRANGE("No.",PurchHeader."No.");
          IF RequisitionHeader.FINDSET THEN
          BEGIN
            //PurchLines.CALCFIELDS(PurchLines."Process Type");
          ProcurementRequest.INIT;

          ProcurementRequest."Process Type":=ProcurementRequest."Process Type"::Direct;
          IF NOT PPSetup.GET THEN
           ERROR(Text000);


                PPSetup.TESTFIELD("Direct Prcmnt Nos");
                ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Direct Prcmnt Nos", TODAY);
             //END;
           END;
          ProcurementRequest.Title:=PurchHeader.Description;

          ProcurementRequest."Requisition No":=PurchHeader."No.";
          ProcurementRequest."Issued Date":=TODAY;
          ProcurementRequest."Creation Date":=TODAY;
          ProcurementRequest."Procurement Plan No":=PurchHeader."Procurement Plan";
          ProcurementRequest."Procurement Plan Item":=PurchHeader."Procurement Plan Item";
          ProcurementRequest."User ID":=USERID;
          ProcurementRequest.INSERT(TRUE);
          //END;
           PurchLines.RESET;
          PurchLines.SETRANGE("Document No.",PurchHeader."No.");
          IF PurchLines.FIND('-') THEN BEGIN

          REPEAT
          LineNo:=LineNo+10000;
          ProcurementRequestLine.INIT;
         // ProcurementRequestLine.TRANSFERFIELDS(PurchLines);
          ProcurementRequestLine."Requisition No":=ProcurementRequest.No;
          ProcurementRequestLine."Line No":=LineNo;
          ProcurementRequestLine.Type:=PurchLines.Type;
          ProcurementRequestLine.No:=PurchLines."No.";
          ProcurementRequestLine.Description:=PurchLines.Description;
          ProcurementRequestLine.Specifications:=PurchLines.Specifications;
          ProcurementRequestLine.Quantity:=PurchLines.Quantity;
          ProcurementRequestLine."Unit of Measure":=PurchLines."Unit of Measure";
          ProcurementRequestLine."Unit Price":=PurchLines."Unit Price (LCY)";
          ProcurementRequestLine.Amount:=PurchLines."Line Amount";
          ProcurementRequestLine."Procurement Plan":=PurchLines."Procurement Plan";
          ProcurementRequestLine."Procurement Plan Item":=PurchLines."Procurement Plan Item";
          ProcurementRequestLine."Budget Line":=PurchLines."Procurement Plan";
          ProcurementRequestLine."Global Dimension 1 Code":=PurchLines."Shortcut Dimension 1 Code";
          ProcurementRequestLine."Amount LCY":=PurchLines.Amount;
          ProcurementRequestLine.Select:=PurchLines.Select2;
          ProcurementRequestLine."Request Generated":=PurchLines."Request Generated";
          //ProcurementRequestLine."Supplier Category":=PurchLines.Subtyp
          //ProcurementRequestLine."Vendor No":=PurchLines.ve
          ProcurementRequestLine.Ordered:=PurchLines.Ordered;
          ProcurementRequestLine."Order Date":=PurchLines."Order Creation date";
          ProcurementRequestLine."Current Budget":=PurchLines."Procurement Plan";
          ProcurementRequestLine."Job No.":=PurchLines."Job No."; //*****Hunaina 28.11.2019 Job No. from PRN to RFQ
          ProcurementRequestLine."Job Task No.":=PurchLines."Job Task No."; //*****Hunaina 28.11.2019 Job Task No. from PRN to RFQ
          //ProcurementRequestLine.Specifications:=PurchLines.Specifications;
          //ProcurementRequestLine.TRANSFERFIELDS(PurchLines);
          IF NOT ProcurementRequestLine.GET(ProcurementRequest.No,LineNo) THEN
          ProcurementRequestLine.INSERT;
          PurchLines."Request Generated":=TRUE;
          PurchLines.MODIFY;
          UNTIL PurchLines.NEXT=0;
          END;
          END;
         MESSAGE('Direct Procurement Document %1 Created successfully, Kindly Proceed to Document no List',ProcurementRequest.No);
         PAGE.RUN(70038,ProcurementRequest);
         // END;
    end;

    procedure StaffUnCommittment(var ImprestHeader: Record Payments)
    var
        ImprestLines: Record "Imprest Lines";
        Committments: Record "Commitment Entries1";
        EntryNo: Integer;
        BudgetAmount: Decimal;
        Expenses: Decimal;
        BudgetAvailable: Decimal;
        CommittedAmount: Decimal;
        CommitmentEntries: Record "Commitment Entries1";
        GenLedSetup: Record "General Ledger Setup";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        CashMngt: Record "Cash Management  Setup";
        UncommittmentDate: Date;
    begin

        ImprestLines.RESET;
          IF ImprestLines.FINDFIRST THEN BEGIN
            IF Committments.FINDLAST THEN
              EntryNo:=Committments."Entry No";

               Committments.RESET;
               Committments.SETRANGE(Committments."Commitment No",ImprestHeader."No.");
               Committments.SETRANGE(Committments.Type,Committments.Type::Committed);
               IF Committments.FIND('-') THEN
                 Committments.Type:=Committments.Type::Reversal;
                 Committments."Uncommittment Date":=TODAY;
                 Committments.MODIFY;

           END;
    end;

    procedure ImprestmemoCommittment(var ImprestHeader: Record "Imprest Memo")
    var
        ImprestLines: Record "Imprest Lines";
        Committments: Record "Commitment Entries1";
        EntryNo: Integer;
        BudgetAmount: Decimal;
        Expenses: Decimal;
        BudgetAvailable: Decimal;
        CommittedAmount: Decimal;
        CommitmentEntries: Record "Commitment Entries1";
        GenLedSetup: Record "General Ledger Setup";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        BudgetBal: Decimal;
        CommittedAmntSoFar: Decimal;
        WorkCode: Code[30];
        comm: Record "Commitment Entries1";
        EntryN: Integer;
    begin
         comm.RESET;
        IF  comm.FINDLAST THEN BEGIN
         IF comm."Entry No"=0 THEN
           EntryNo:=1
         ELSE
           EntryNo:=comm."Entry No"+1;
         END ELSE
         EntryNo:=1;
         ImprestHeader.CALCFIELDS(ImprestHeader."Total Subsistence Allowance");
         //ImprestHeader.CALCFIELDS  (ImprestHeader.("Total Subsistence Allowance")+("Total Casuals Cost"+"Total Fuel Costs")+("Total Maintenance Costs")+("Total Other Costs")+("Total Transport Costs"));
         BudgetAmount:=ImprestHeader."Total Subsistence Allowance";
         Committments.INIT;
         Committments."Commitment No":=ImprestHeader."No.";
         Committments.Type:=Committments.Type::Committed;
         Committments."Commitment Type":=Committments."Commitment Type"::IMPREST;
         Committments."Commitment Date":=ImprestHeader.Date;
         Committments."Global Dimension 1 Code":=ImprestHeader."Shortcut Dimension 1 Code";
         Committments."Global Dimension 2 Code":=ImprestHeader."Shortcut Dimension 2 Code";
         Committments."User ID":=USERID;
         Committments."Document No.":=ImprestHeader."No.";
         Committments."Account Type":=Committments."Account Type"::"G/L Account";
         Committments.Job:=ImprestHeader.Job;
         //ImprestHeader.CALCFIELDS(ImprestHeader."Imprest Amount");
         Committments.Amount:=BudgetAmount;
         Committments."Job Task No":=ImprestHeader."Job  Task";
         Committments."Account No.":=ImprestHeader.Requestor;
         Committments."Account Name":=ImprestHeader."Requestor Name";
         Committments.Description:=ImprestHeader.Subject;
        //Check whether line is committed.
        //IF NOT LineCommitted(PurchHeader."No.",PurchaseLines."No.",PurchaseLines."Line No.")THEN BEGIN
         Committments."Entry No":=EntryNo;
         Committments.INSERT;
    end;

    procedure ImprestMemoUnCommittment(var ImprestHeader: Record "Imprest Memo")
    var
        ImprestLines: Record "Imprest Lines";
        Committments: Record "Commitment Entries1";
        EntryNo: Integer;
        BudgetAmount: Decimal;
        Expenses: Decimal;
        BudgetAvailable: Decimal;
        CommittedAmount: Decimal;
        CommitmentEntries: Record "Commitment Entries1";
        GenLedSetup: Record "General Ledger Setup";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        CashMngt: Record "Cash Management  Setup";
        UncommittmentDate: Date;
    begin

        /*ImprestHeader.RESET;
          IF ImprestHeader.FINDFIRST THEN BEGIN
            IF Committments.FINDLAST THEN
              EntryNo:=Committments."Entry No";*/

               Committments.RESET;
               Committments.SETRANGE(Committments."Document No.",ImprestHeader."No.");
               Committments.SETRANGE(Committments.Type,Committments.Type::Committed);
               IF Committments.FIND('-') THEN BEGIN
                 REPEAT
                 //MESSAGE('hie');
                 Committments.Type:=Committments.Type::Reversal;
                 Committments."Uncommittment Date":=TODAY;
                 Committments.MODIFY;
                 UNTIL Committments.NEXT=0;
                 END;

           //END;
    end;

    procedure GenerateOpenTenderDOC(PurchHeader: Record "Purchase Header")
    var
        RequestRec: Record "Procurement Request";
        RequestLine: Record "Procurement Request Lines";
        RequestLines: Record "Purchase Line";
        RequisitionHeader: Record "Purchase Header";
        ProcurementRequest: Record "Procurement Request";
        ProcurementRequestLine: Record "Procurement Request Lines";
        LineNo: Integer;
        NoSeriesMgt: Codeunit "No. Series";
        PPSetup: Record "Purchases & Payables Setup";
        PurchLines: Record "Purchase Line";
    begin
        //WITH PurchLines DO BEGIN
          PurchHeader.RESET;
          //PurchLines.SETRANGE(PurchLines.Select2,TRUE);
          //PurchLines.SETRANGE(PurchLines."Request Generated",FALSE);
          PurchHeader.SETRANGE("No.",PurchHeader."No.");
          IF PurchHeader.FIND('-') THEN
          BEGIN

          RequisitionHeader.RESET;
          RequisitionHeader.SETRANGE("No.",PurchHeader."No.");
          IF RequisitionHeader.FINDSET THEN
          BEGIN
            //PurchLines.CALCFIELDS(PurchLines."Process Type");
          ProcurementRequest.INIT;

          ProcurementRequest."Process Type":=ProcurementRequest."Process Type"::Tender;
          IF NOT PPSetup.GET THEN
           ERROR(Text000);


                PPSetup.TESTFIELD("Tenders Nos");
                ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Tenders Nos", TODAY);
             //END;
           END;
          ProcurementRequest.Title:=PurchHeader.Description;

          ProcurementRequest."Requisition No":=PurchHeader."No.";
          ProcurementRequest."Issued Date":=TODAY;
          ProcurementRequest."Creation Date":=TODAY;
          ProcurementRequest."Procurement Plan No":=PurchHeader."Procurement Plan";
          ProcurementRequest."Procurement Plan Item":=PurchHeader."Procurement Plan Item";
          ProcurementRequest."User ID":=USERID;
          ProcurementRequest.INSERT(TRUE);
          //END;
           PurchLines.RESET;
          PurchLines.SETRANGE("Document No.",PurchHeader."No.");
          IF PurchLines.FIND('-') THEN BEGIN

          REPEAT
          LineNo:=LineNo+10000;
          ProcurementRequestLine.INIT;
         // ProcurementRequestLine.TRANSFERFIELDS(PurchLines);
          ProcurementRequestLine."Requisition No":=ProcurementRequest.No;
          ProcurementRequestLine."Line No":=LineNo;
          ProcurementRequestLine.Type:=PurchLines.Type;
          ProcurementRequestLine.No:=PurchLines."No.";
          ProcurementRequestLine.Description:=PurchLines.Description;
          ProcurementRequestLine.Specifications:=PurchLines.Specifications;
          ProcurementRequestLine.Quantity:=PurchLines.Quantity;
          ProcurementRequestLine."Unit of Measure":=PurchLines."Unit of Measure";
          ProcurementRequestLine."Unit Price":=PurchLines."Unit Price (LCY)";
          ProcurementRequestLine.Amount:=PurchLines."Line Amount";
          ProcurementRequestLine."Procurement Plan":=PurchLines."Procurement Plan";
          ProcurementRequestLine."Procurement Plan Item":=PurchLines."Procurement Plan Item";
          ProcurementRequestLine."Budget Line":=PurchLines."Procurement Plan";
          ProcurementRequestLine."Global Dimension 1 Code":=PurchLines."Shortcut Dimension 1 Code";
          ProcurementRequestLine."Amount LCY":=PurchLines.Amount;
          ProcurementRequestLine.Select:=PurchLines.Select2;
          ProcurementRequestLine."Request Generated":=PurchLines."Request Generated";
          //ProcurementRequestLine."Supplier Category":=PurchLines.Subtyp
          //ProcurementRequestLine."Vendor No":=PurchLines.ve
          ProcurementRequestLine.Ordered:=PurchLines.Ordered;
          ProcurementRequestLine."Order Date":=PurchLines."Order Creation date";
          ProcurementRequestLine."Current Budget":=PurchLines."Procurement Plan";
          ProcurementRequestLine."Job No.":=PurchLines."Job No."; //*****Hunaina 28.11.2019 Job No. from PRN to RFQ
          ProcurementRequestLine."Job Task No.":=PurchLines."Job Task No."; //*****Hunaina 28.11.2019 Job Task No. from PRN to RFQ
          //ProcurementRequestLine.Specifications:=PurchLines.Specifications;
          //ProcurementRequestLine.TRANSFERFIELDS(PurchLines);
          IF NOT ProcurementRequestLine.GET(ProcurementRequest.No,LineNo) THEN
          ProcurementRequestLine.INSERT;
          PurchLines."Request Generated":=TRUE;
          PurchLines.MODIFY;
          UNTIL PurchLines.NEXT=0;
          END;
          END;
         MESSAGE('Open Tender Document %1 Created successfully, Kindly Proceed to Document no List',ProcurementRequest.No);
         PAGE.RUN(70036,ProcurementRequest);
         // END;
    end;

    procedure FnSendEmaiNotificationOnSupplierRegRequest(SupplierRequest: Record Contact)
    var
        SupplierReq: Record Contact;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Procurement Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
        CompanyDetails: Text[250];
        SupplierDetails: Text[700];
        SenderMessage: Text[700];
    begin
        ///Notifying Procurement Team on supplier Request


           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;



        RequesterEmail:=SupplierRequest."E-Mail";
        RequesterName:=SupplierRequest.Name;

        Window.OPEN('Notifying the Procurement Department...');

        WindowisOpen := TRUE;


        Counter:=Counter+1;

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Default Proc Email Contact" = '' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
          CustEmail:=PPayableSetup."Default Proc Email Contact";

        CompanyDetails:='Procurement Officer'+'<BR></BR>'+CompInfo.Name+'<BR></BR>'+CompInfo.Address+'<BR></BR>'+CompInfo."Address 2"+'<BR></BR>'+CompInfo.City;
        SenderMessage:='<BR>This is to notify that there has been a request for Registration via e-procurement for your action:</BR>'+'<BR></BR>';
        SupplierDetails:='<B>Registration Reference No:</B>'+ ' '+SupplierRequest."No."+'<BR></BR>'+'<B>Company Name:</B>'+' '+SupplierRequest.Name+'<BR></BR>'+
        '<B>Tax Registration (PIN) No:</B>'+' '+SupplierRequest."VAT Registration No."+'<BR></BR>'+'<B>Primary Email:</B>'+' '+SupplierRequest."E-Mail"+'<BR></BR>'+
        '<B>Mobile Phone No:</B>'+ ' '+SupplierRequest."Phone No."+'<BR></BR>';
        IF CustEmail='' THEN
         EXIT;

        //MESSAGE:='This is to notify you that there has been a request for Registration ' +  SupplierRequest."No." + ' From Supplier'+ SupplierRequest.Name;
        emailhdr:='Vendor e-Registration Request Reference No:'+SupplierRequest."No.";

        cu400.Create(CustEmail, emailhdr, 'Procurement Officer,'+'<BR></BR>'+' '+SenderMessage+SupplierDetails, TRUE);

        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, RequesterEmail);

        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;

         SLEEP(1000);
         Window.CLOSE;
    end;

    procedure FnSendEmaiNotificationOnSupplierRegRequestAcknowledge(SupplierRequest: Record Contact)
    var
        SupplierReq: Record Contact;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Procurement Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
        CompanyDetails: Text[250];
        SupplierDetails: Text[250];
        SenderMessage: Text[1000];
        ProcNote: Text[1000];
        LoginDetails: Text[250];
        PortalUser: Record "Dynasoft Portal User";
        Password: Text[50];
        ActivationDetails: Text[1000];
    begin
        ///Notifying Procurement Team on supplier Request


           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;



        RequesterEmail:=SupplierRequest."E-Mail";
        RequesterName:=SupplierRequest.Name;

        Window.OPEN('Notifying the Sender...');

        WindowisOpen := TRUE;


        Counter:=Counter+1;


        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Default Proc Email Contact" = '' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
          CustEmail:=PPayableSetup."Default Proc Email Contact";

        CompanyDetails:='Procurement Officer,'+'<BR></BR>'+CompInfo.Name+'<BR></BR>'+CompInfo.Address+'<BR></BR>'+CompInfo."Address 2"+'<BR></BR>'+CompInfo.City;
        SenderMessage:='<BR>Thank you for using our e-Procurement Portal which has been established to provide you with easy access to our online business services such as supplier registration, vendor self-service and e-bidding.'+
        'This email is to acknowledge that your Request for registration as a supplier, done on:'+FORMAT(SupplierRequest."Last Date Modified")+
        'has been received, summarized as follows:'+'<BR></BR>';

        SupplierDetails:='Registration Request Reference No:'+SupplierRequest."No."+'<BR></BR>'+'Company Name:'+SupplierRequest.Name+'<BR></BR>'+
        'Tax Registration (PIN) No:'+SupplierRequest."VAT Registration No."+'<BR></BR>'+'Primary Email:'+SupplierRequest."E-Mail"+'<BR></BR>'+
        'Mobile Phone No:'+SupplierRequest."Phone No."+'<BR></BR>';


        ProcNote:='Please note that the Procurement Office shall review your request and once approved, you shall receive an account activation email and a link to the Confidential Business Questionnaire for you to complete your registration.'+
        '<BR></BR>'+'If you require any assistance, please contact our Procurement team by Phone'+ HRSetup."Phone No."+'or vendor support team via Email:'+PPayableSetup."Default Proc Email Contact";

        IF CustEmail='' THEN
         EXIT;

        //MESSAGE:='This is to notify you that there has been a request for Registration ' +  SupplierRequest."No." + ' From Supplier'+ SupplierRequest.Name;
        emailhdr:='Vendor e-Registration acknowledgment (Reference No:'+SupplierRequest."No."+')';

        cu400.Create(CustEmail, emailhdr, CompanyDetails+'<BR></BR>'+SenderMessage+SupplierDetails+LoginDetails+ActivationDetails, TRUE);

        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, RequesterEmail);

        cu400.AppendToBody(ProcNote);


        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;

         SLEEP(1000);
         Window.CLOSE;
    end;

    procedure FnSendEmaiNotificationOnSupplierAccountActivation(Vendor: Record Contact)
    var
        SupplierReq: Record Contact;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Procurement Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
        CompanyDetails: Text[250];
        SupplierDetails: Text[1000];
        SenderMessage: Text[1000];
        ProcNote: Text[1000];
        LoginDetails: Text[1000];
        PortalUser: Record "Dynasoft Portal User";
        Password: Text[50];
        ActivationDetails: Text[1000];
    begin
        ///Notifying Procurement Team on supplier Request


           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;



        RequesterEmail:=Vendor."E-Mail";
        RequesterName:=Vendor.Name;

        Window.OPEN('Notifying the Sender...');

        WindowisOpen := TRUE;


        Counter:=Counter+1;
        PortalUser.RESET;
        PortalUser.SETRANGE("User Name",Vendor."E-Mail");
        IF PortalUser.FINDSET THEN
          Password:=PortalUser."Password Value";

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Default Proc Email Contact" = '' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
          CustEmail:=PPayableSetup."Default Proc Email Contact";
        SenderMessage:='<BR>Please note that your Vendor account has been created on our System, with the following key registration details:</BR>';
        SupplierDetails:='<B>Reg. Request Reference No:</B>'+' '+Vendor."No."+'<BR><B> Name:</B>'+' '+Vendor.Name+'</BR>'+
        '<B>Tax Registration (PIN) No:</B>'+' '+Vendor."VAT Registration No."+
        '<BR><B>Mobile Phone No:</B>'+' '+ Vendor."Phone No."+'</BR>';
        LoginDetails:='<BR>Also your portal access account has been created with the following login credentials:</BR>'+
        '<B>User Name:</B>'+' '+ Vendor."E-Mail"+'<B>Password:</B>'+Password+'<BR></BR>' +'To access our portal and complete your registration click on the link below, using your email address:'+'<B>'+Vendor."E-Mail"+'</B>'+'<BR></BR>';
        ActivationDetails:='Once you access our portal, you shall be able to complete the Confidential Business Questionnaire section of the registration that shall require you to provide the following information:'+ '<BR></BR>'+
        '<BR> ┼Business profile summary</BR>'+
        '<BR> ┼Communication/Contact details</BR>'+
        '<BR> ┼Bank account details</BR>'+
        '<BR> ┼Business ownership details-Business type and directors/shareholders</BR>'+
        '<BR> ┼Products and services offered by your organization</BR>'+
        '<BR> ┼Litigation history</BR>'+
        '<BR> ┼Any client references</BR>'+
        '<BR> ┼Summary of your key staff</BR>';

        ProcNote:='Please note that the Procurement Office shall review your request and once approved, you shall receive an account activation email and a link to the Confidential Business Questionnaire for you to complete your registration.'+
        '<BR></BR>'+'If you require any assistance, please contact our Procurement team by Phone'+ HRSetup."Phone No."+'or vendor support team via Email:'+PPayableSetup."Default Proc Email Contact";

        IF CustEmail='' THEN
         EXIT;

        //MESSAGE:='This is to notify you that there has been a request for Registration ' +  SupplierRequest."No." + ' From Supplier'+ SupplierRequest.Name;
        emailhdr:='e-Procurement Account Activation (Vendor Account No:'+vend."No."+')';

        cu400.Create(CustEmail, emailhdr, CompanyDetails+'<BR></BR>'+SenderMessage+SupplierDetails+LoginDetails+ActivationDetails, TRUE);

        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, RequesterEmail);

        cu400.AppendToBody(ProcNote);


        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;

         SLEEP(1000);
         Window.CLOSE;
    end;

    procedure "...................Invitation For Prequalification......................."()
    begin
    end;

    procedure SuggestProcurementCategories(IFP: Record "Request For Information")
    var
        ProcCategories: Record "Procurement Category";
        IFPProcCategory: Record "RFI Prequalification Category";
    begin
        IFPProcCategory.RESET;
        IFPProcCategory.SETRANGE("Document No",IFP.Code);
        IF NOT IFPProcCategory.FINDSET THEN BEGIN
          ProcCategories.RESET;
          IF IFP."Procurement Type"<>'' THEN
          ProcCategories.SETRANGE("Procurement Type",IFP."Procurement Type");
          ProcCategories.SETRANGE(Blocked,FALSE);
          IF ProcCategories.FINDSET THEN BEGIN
            REPEAT
              IFPProcCategory."Document Type":=IFP."Document Type";
              IFPProcCategory."Document No":=IFP.Code;
              IFPProcCategory."Prequalification Category ID":=ProcCategories.Code;
              IFPProcCategory.VALIDATE("Prequalification Category ID");
              IF ProcCategories."Preferred Vendor Cluster"=ProcCategories."Preferred Vendor Cluster"::Special THEN
              IFPProcCategory."Special Group Reservation":=TRUE;
              IFPProcCategory."Restricted RC Code":=ProcCategories."Responsibility Center Code";
              IFPProcCategory."Applicable Location":=ProcCategories."Applicable Location";
              IFPProcCategory.INSERT(TRUE);
              UNTIL ProcCategories.NEXT=0;
            END;
          END;
    end;

    procedure SuggestRequiredDoc(IFP: Record "Request For Information")
    var
        ProcSetup: Record "Procurement Setup";
        ProccDocumentTempLine: Record "Procurement Doc Template Line";
        RFIRequiredDoc: Record "RFI Required Document";
    begin
        ProcSetup.GET;
        ProcSetup.TESTFIELD("Default Procurement Template");
        RFIRequiredDoc.RESET;
        RFIRequiredDoc.SETRANGE("Document No",IFP.Code);
        IF NOT RFIRequiredDoc.FINDSET THEN BEGIN
          ProccDocumentTempLine.RESET;
          ProccDocumentTempLine.SETRANGE("Template ID",ProcSetup."Default Procurement Template");
          ProccDocumentTempLine.SETRANGE("Procurement Process",ProccDocumentTempLine."Procurement Process"::Prequalification);
          IF ProccDocumentTempLine.FINDSET THEN BEGIN
            REPEAT
            RFIRequiredDoc.INIT;
            RFIRequiredDoc."Document No":=IFP.Code;
            RFIRequiredDoc."Document Type":=IFP."Document Type";
            RFIRequiredDoc."Procurement Document Type ID":=ProccDocumentTempLine."Procurement Document Type";
            RFIRequiredDoc.Description:=ProccDocumentTempLine.Description;
            RFIRequiredDoc.INSERT(TRUE);
            UNTIL ProccDocumentTempLine.NEXT=0;
            END;

          END;
    end;

    procedure PublishIFP(IFP: Record "Request For Information")
    var
        Text0001: Label 'The Invitation for Prequalification Voucher %1 should be fully approved';
    begin
        //IF IFP.Status<>IFP.Status::Released THEN
         // ERROR(Text0001,IFP.Code);

        //Publish
        IFP.Published:=TRUE;
        IFP."Date/Time Published":=CURRENTDATETIME;
        IFP."RFI Document Status":=IFP."RFI Document Status"::Published;
        IFP.MODIFY;
    end;

    procedure CloseIFP(IFP: Record "Request For Information")
    var
        Text0001: Label 'The IFP voucher is still Active for submission';
        IFPResponse: Record "RFI Response";
        IFPResponseLine: Record "IFP Response Line";
        VendPrequalificationEntry: Record "Vendor Prequalification Entry";
    begin
        IF IFP."Submission End Date"> TODAY THEN
          ERROR(Text0001);

        IFPResponse.RESET;
        IFPResponse.SETRANGE("RFI Document No.",IFP.Code);
        IF IFPResponse.FINDSET THEN BEGIN
          REPEAT
            IFPResponseLine.RESET;
            IFPResponseLine.SETRANGE("Document No.",IFPResponse."Document No.");
            IF IFPResponseLine.FINDSET THEN BEGIN
              REPEAT
                //all lines should be assigned final score
                IFPResponseLine.TESTFIELD("Evaluation Score %");
                IF IFPResponseLine."Evaluation Decision"=IFPResponseLine."Evaluation Decision"::Pass THEN BEGIN
                  VendPrequalificationEntry.RESET;
                  VendPrequalificationEntry.SETRANGE("Vendor No.",IFPResponseLine."Vendor No.");
                  VendPrequalificationEntry.SETRANGE("Procurement Category Code",IFPResponseLine."Procurement Category");
                  IF NOT VendPrequalificationEntry.FINDSET THEN BEGIN
                    VendPrequalificationEntry.INIT;
                    VendPrequalificationEntry."IFP No.":=IFPResponseLine."RFI Document No.";
                    VendPrequalificationEntry."Vendor No.":=IFPResponseLine."Vendor No.";
                    //VendPrequalificationEntry."Procurement Type":=IFPResponseLine.p
                    VendPrequalificationEntry."Procurement Category Code":=IFPResponseLine."Procurement Category";
                    VendPrequalificationEntry.Description:=IFPResponseLine."Category Description";
                    VendPrequalificationEntry."Start Date":=IFPResponseLine."Prequalification Start Date";
                    VendPrequalificationEntry."End Date":=IFPResponseLine."Prequalification End Date";
                    VendPrequalificationEntry.INSERT(TRUE)
                    END;
                  END;

                UNTIL IFPResponseLine.NEXT=0;
              END;
            IFPResponse."Document Status":=IFPResponse."Document Status"::Closed;
            IFPResponse.MODIFY(TRUE);
          UNTIL IFPResponse.NEXT=0;
          END;

        //IFP."RFI Document Status":=IFP."RFI Document Status"::"Submissions Closed";
        IFP."RFI Document Status":=IFP."RFI Document Status"::Closed;
        IFP.MODIFY(TRUE);
        MESSAGE('Invitation for Prequalification %1 has been closed successfuly',IFP.Code);
    end;

    procedure ActivateEvaluationsIFP(IFP: Record "Request For Information")
    var
        Text0001: Label 'The IFP voucher is still Active for submission';
        IFPResponse: Record "RFI Response";
    begin
        IF IFP."Submission End Date"> TODAY THEN
          ERROR(Text0001);

        //IFP."RFI Document Status":=IFP."RFI Document Status"::"Submissions Closed";


        //Activate Evaluations
        IFPResponse.RESET;
        IFPResponse.SETRANGE("RFI Document No.",IFP.Code);
        IF IFPResponse.FINDSET THEN BEGIN
          REPEAT
            IFPResponse."Document Status":=IFPResponse."Document Status"::Evaluation;
            IFPResponse.MODIFY(TRUE);
          UNTIL IFPResponse.NEXT=0;
          END;
        IFP."RFI Document Status":=IFP."RFI Document Status"::"Evaluation Stage";
        IFP.MODIFY;
        MESSAGE('Evaluations for Prequalification %1 has been actviated Successfully Proceed to List of IFP Response evaluation',IFP.Code);
    end;

    procedure CancelIFP(IFP: Record "Request For Information")
    var
        Text0001: Label 'The IFP voucher is still Active for submission';
        IFPResponse: Record "RFI Response";
        IFPResponseLine: Record "IFP Response Line";
        VendPrequalificationEntry: Record "Vendor Prequalification Entry";
    begin
        IF IFP."Submission End Date"> TODAY THEN
          ERROR(Text0001);
        IFPResponse.RESET;
        IFPResponse.SETRANGE("RFI Document No.",IFP.Code);
        IF IFPResponse.FINDSET THEN BEGIN
          REPEAT
            IFPResponseLine.RESET;
            IFPResponseLine.SETRANGE("Document No.",IFPResponse."Document No.");
            IF IFPResponseLine.FINDSET THEN BEGIN
              REPEAT
                //all lines should be assigned final score
                IFPResponseLine.TESTFIELD("Evaluation Score %");
                IF IFPResponseLine."Evaluation Decision"=IFPResponseLine."Evaluation Decision"::Pass THEN BEGIN
                  VendPrequalificationEntry.RESET;
                  VendPrequalificationEntry.SETRANGE("Vendor No.",IFPResponseLine."Vendor No.");
                  VendPrequalificationEntry.SETRANGE("Procurement Category Code",IFPResponseLine."Procurement Category");
                  IF VendPrequalificationEntry.FINDSET THEN BEGIN
                    VendPrequalificationEntry.Blocked:=TRUE;
                    VendPrequalificationEntry.MODIFY(TRUE)
                    END;
                  END;

                UNTIL IFPResponseLine.NEXT=0;
              END;
            IFPResponse."Document Status":=IFPResponse."Document Status"::Cancelled;
            IFPResponse.MODIFY(TRUE);
          UNTIL IFPResponse.NEXT=0;
          END;

        //IFP."RFI Document Status":=IFP."RFI Document Status"::"Submissions Closed";
        IFP."RFI Document Status":=IFP."RFI Document Status"::Canceled;
        IFP.MODIFY(TRUE);
        MESSAGE('Invitation for Prequalification %1 has been closed successfuly',IFP.Code);
    end;

    local procedure ".......Vendor Debarment....................."()
    begin
    end;

    procedure PostVendDebarment(VendDebarment: Record "Vendor Debarment Voucher")
    var
        VendDebarmentLines: Record "Vendor Debarment Voucher Line";
        Vendor: Record Vendor;
        VendDebarmentEntries: Record "Vendor Debarment Entry";
    begin
        VendDebarmentLines.RESET;
        VendDebarmentLines.SETRANGE("Document No",VendDebarment."Document No");
        IF VendDebarmentLines.FINDSET THEN BEGIN
          REPEAT
            //all lines must have debarment reason code
            VendDebarmentLines.TESTFIELD("Debarment Reason Code");
            //if source type is internal all lines should have vendor no.
            IF VendDebarment."Source Type"=VendDebarment."Source Type"::"Internal(Procuring Entity)" THEN
            VendDebarmentLines.TESTFIELD("Vendor No.");

            Vendor.RESET;
            Vendor.SETRANGE("No.",VendDebarmentLines."Vendor No.");
            IF Vendor.FINDSET THEN BEGIN
              Vendor.Debarred:=TRUE;
              Vendor."Debarment Voucher No":=VendDebarment."Document No";
              Vendor."Debarment Expiry Date":=VendDebarmentLines."Ineligibility End Date";
              Vendor.Blocked:=Vendor.Blocked::All;
              Vendor.MODIFY;
              END;

            VendDebarmentEntries.RESET;
            VendDebarmentEntries.SETRANGE("Source Voucher No.",VendDebarment."Document No");
            VendDebarmentEntries.SETRANGE("Vendor No.",VendDebarmentLines."Vendor No.");
            IF NOT VendDebarmentEntries.FINDSET THEN BEGIN
              VendDebarmentEntries.INIT;
              VendDebarmentEntries."Document Type":=VendDebarmentLines."Document Type";
              VendDebarmentEntries."Source Voucher No.":=VendDebarmentLines."Document No";
              VendDebarmentEntries."Entry no":=VendDebarmentLines."Line No.";
              VendDebarmentEntries."Firm Name":=VendDebarmentLines."Firm Name";
              VendDebarmentEntries."Reason Code":=VendDebarmentLines."Debarment Reason Code";
              VendDebarmentEntries."Ineligibility Start Date":=VendDebarmentLines."Ineligibility Start Date";
              VendDebarmentEntries."Ineligibility End Date":=VendDebarmentLines."Ineligibility End Date";
              VendDebarmentEntries."Reinstatement Date":=VendDebarmentLines."Reinstatement Date";
              VendDebarmentEntries."Vendor No.":=VendDebarmentLines."Vendor No.";
              VendDebarmentEntries."Tax Registration (PIN) No.":=VendDebarmentLines."Tax Registration (PIN) No.";
              VendDebarmentEntries.Blocked:=FALSE;
              VendDebarmentEntries.INSERT(TRUE);

              END;


          UNTIL VendDebarmentLines.NEXT=0;

        END;
        VendDebarment.Posted:=TRUE;
        VendDebarment.MODIFY;
        MESSAGE('Vendor Debarment Voucher %1 has been posted succesfuly',VendDebarment."Document No");
    end;

    procedure PostVendReinstatement(VendDebarment: Record "Vendor Debarment Voucher")
    var
        VendDebarmentLines: Record "Vendor Debarment Voucher Line";
        Vendor: Record Vendor;
        VendDebarmentEntries: Record "Vendor Debarment Entry";
    begin
        VendDebarmentLines.RESET;
        VendDebarmentLines.SETRANGE("Document No",VendDebarment."Document No");
        IF VendDebarmentLines.FINDSET THEN BEGIN
          REPEAT
            //all lines must have Reinstatement reason code
            VendDebarmentLines.TESTFIELD("Debarment Reason Code");
            //if source type is internal all lines should have vendor no.
            IF VendDebarment."Source Type"=VendDebarment."Source Type"::"Internal(Procuring Entity)" THEN
            VendDebarmentLines.TESTFIELD("Vendor No.");

            Vendor.RESET;
            Vendor.SETRANGE("No.",VendDebarmentLines."Vendor No.");
            IF Vendor.FINDSET THEN BEGIN
              Vendor.Debarred:=FALSE;
              Vendor."Debarment Voucher No":=VendDebarment."Document No";
              Vendor."Debarment Expiry Date":=VendDebarmentLines."Ineligibility End Date";
              Vendor.Blocked:=Vendor.Blocked::" ";
              Vendor.MODIFY;
              END;

            VendDebarmentEntries.RESET;
            VendDebarmentEntries.SETRANGE("Source Voucher No.",VendDebarment."Document No");
            VendDebarmentEntries.SETRANGE("Vendor No.",VendDebarmentLines."Vendor No.");
            IF NOT VendDebarmentEntries.FINDSET THEN BEGIN
              VendDebarmentEntries.INIT;
              VendDebarmentEntries."Document Type":=VendDebarmentLines."Document Type";
              VendDebarmentEntries."Source Voucher No.":=VendDebarmentLines."Document No";
              VendDebarmentEntries."Entry no":=VendDebarmentLines."Line No.";
              VendDebarmentEntries."Firm Name":=VendDebarmentLines."Firm Name";
              VendDebarmentEntries."Reason Code":=VendDebarmentLines."Debarment Reason Code";
              VendDebarmentEntries."Ineligibility Start Date":=VendDebarmentLines."Ineligibility Start Date";
              VendDebarmentEntries."Ineligibility End Date":=VendDebarmentLines."Ineligibility End Date";
              VendDebarmentEntries."Reinstatement Date":=VendDebarmentLines."Reinstatement Date";
              VendDebarmentEntries."Vendor No.":=VendDebarmentLines."Vendor No.";
              VendDebarmentEntries."Tax Registration (PIN) No.":=VendDebarmentLines."Tax Registration (PIN) No.";
              VendDebarmentEntries.Blocked:=FALSE;
              VendDebarmentEntries.INSERT(TRUE);

              END;


          UNTIL VendDebarmentLines.NEXT=0;

        END;
        VendDebarment.Posted:=TRUE;
        VendDebarment.MODIFY;
        MESSAGE('Vendor Reinstatement Voucher %1 has been posted succesfuly',VendDebarment."Document No");
    end;

    local procedure "................."()
    begin
    end;

    procedure ReleaseSupplierRatingTemplate(SupplierRatingTemp: Record "Supplier Rating Template")
    var
        EvaluationCriteria: Record "Supplier Rating Requirement";
        ScoreGuide: Record "Supplier Rating Score Guide";
    begin
        IF SupplierRatingTemp.Released=TRUE THEN
          ERROR('Document has already been Released');


        //check to ensure every evaluation critera has associated score guide entries

        EvaluationCriteria.RESET;
        EvaluationCriteria.SETRANGE("Appraisal Template ID",SupplierRatingTemp.Code);
        IF EvaluationCriteria.FINDSET THEN BEGIN
          REPEAT
          ScoreGuide.RESET;
          ScoreGuide.SETRANGE("Appraisal Template ID",EvaluationCriteria."Appraisal Template ID");
          ScoreGuide.SETRANGE("Criteria Group",EvaluationCriteria."Criteria Group");
          ScoreGuide.SETRANGE("Checklist ID",EvaluationCriteria."Checklist ID");
          IF NOT ScoreGuide.FINDSET THEN
            ERROR('Evaluation Criteria %1 should have a score Guide ',EvaluationCriteria."Evaluation Requirement");
          UNTIL EvaluationCriteria.NEXT=0;
        END;

        SupplierRatingTemp.Released:=TRUE;
        SupplierRatingTemp.MODIFY(TRUE);

        MESSAGE('Supplier Rating Template %1 has been released successfuly',SupplierRatingTemp.Code);
    end;

    procedure SuggestScoreGuide(SupplierRatingTemp: Record "Supplier Rating Template")
    var
        EvaluationCriteria: Record "Supplier Rating Requirement";
        ScoreGuide: Record "Supplier Rating Score Guide";
        i: Integer;
    begin
        IF SupplierRatingTemp.Released=TRUE THEN
          ERROR('The Supplier Rating Template is already Released, it cannot be modified unless Reopened');

        //Suggest every evaluation critera with associated score guide entries

        EvaluationCriteria.RESET;
        EvaluationCriteria.SETRANGE("Appraisal Template ID",SupplierRatingTemp.Code);
        IF EvaluationCriteria.FINDSET THEN BEGIN
          REPEAT
          ScoreGuide.RESET;
          ScoreGuide.SETRANGE("Appraisal Template ID",EvaluationCriteria."Appraisal Template ID");
          ScoreGuide.SETRANGE("Criteria Group",EvaluationCriteria."Criteria Group");
          ScoreGuide.SETRANGE("Checklist ID",EvaluationCriteria."Checklist ID");
          IF NOT ScoreGuide.FINDSET THEN BEGIN

            IF EvaluationCriteria."Rating Type"=EvaluationCriteria."Rating Type"::"Yes/No" THEN BEGIN
              i:=1;
              REPEAT
              ScoreGuide.INIT;
              ScoreGuide."Appraisal Template ID":=SupplierRatingTemp.Code;
              ScoreGuide."Template Type":=SupplierRatingTemp."Template Type";
              ScoreGuide."Criteria Group":=EvaluationCriteria."Criteria Group";
              ScoreGuide."Checklist ID":=EvaluationCriteria."Checklist ID";
              ScoreGuide."Min Bid Value":=0;
              ScoreGuide."Min Date Value":=0D;
              ScoreGuide."Max Bid Value":=0;
              ScoreGuide."Max Date Value":=0D;
              IF i=1 THEN BEGIN
              ScoreGuide."Response Value":=SupplierRatingTemp."YES Bid Rating Response Value";
              ScoreGuide."Score %":=SupplierRatingTemp."Default YES Bid Rating Score %";
              END ELSE BEGIN
              ScoreGuide."Response Value":=SupplierRatingTemp."NO Bid Rating Response Value";
              ScoreGuide."Score %":=SupplierRatingTemp."Default NO Bid Rating Score %";
                END;
              i+=1;
              ScoreGuide.INIT;
              UNTIL i=2;
              END;
              IF EvaluationCriteria."Rating Type"=EvaluationCriteria."Rating Type"::Number THEN BEGIN
                IF EvaluationCriteria."Desired Perfomance Direction"=EvaluationCriteria."Desired Perfomance Direction"::"Increasing KPI" THEN BEGIN
                  i:=1;
              REPEAT
              ScoreGuide.INIT;
              ScoreGuide."Appraisal Template ID":=SupplierRatingTemp.Code;
              ScoreGuide."Template Type":=SupplierRatingTemp."Template Type";
              ScoreGuide."Criteria Group":=EvaluationCriteria."Criteria Group";
              ScoreGuide."Checklist ID":=EvaluationCriteria."Checklist ID";
              IF i=1 THEN BEGIN
              ScoreGuide."Min Bid Value":=0;
              ScoreGuide."Min Date Value":=0D;
              ScoreGuide."Max Bid Value":=EvaluationCriteria."Target Qty"-1;
              ScoreGuide."Max Date Value":=0D;
              //ScoreGuide."Response Value":=SupplierRatingTemp."YES Bid Rating Response Value";
              ScoreGuide."Score %":=0;
              END ELSE BEGIN
              ScoreGuide."Min Bid Value":=EvaluationCriteria."Target Qty";
              ScoreGuide."Min Date Value":=0D;
              ScoreGuide."Max Bid Value":=SupplierRatingTemp."Max Bid Value Limit";
              ScoreGuide."Max Date Value":=0D;
             // ScoreGuide."Response Value":=SupplierRatingTemp."NO Bid Rating Response Value";
              ScoreGuide."Score %":=100;
                END;
              i+=1;
              ScoreGuide.INIT;
              UNTIL i=2;
                  END;
            IF EvaluationCriteria."Target Qty"<>0 THEN BEGIN
            IF EvaluationCriteria."Desired Perfomance Direction"=EvaluationCriteria."Desired Perfomance Direction"::"Decreasing KPI" THEN BEGIN
                  i:=1;
              REPEAT
              ScoreGuide.INIT;
              ScoreGuide."Appraisal Template ID":=SupplierRatingTemp.Code;
              ScoreGuide."Template Type":=SupplierRatingTemp."Template Type";
              ScoreGuide."Criteria Group":=EvaluationCriteria."Criteria Group";
              ScoreGuide."Checklist ID":=EvaluationCriteria."Checklist ID";
              IF i=1 THEN BEGIN
              ScoreGuide."Min Bid Value":=0;
              ScoreGuide."Min Date Value":=0D;
              ScoreGuide."Max Bid Value":=EvaluationCriteria."Target Qty"-1;
              ScoreGuide."Max Date Value":=0D;
              //ScoreGuide."Response Value":=SupplierRatingTemp."YES Bid Rating Response Value";
              ScoreGuide."Score %":=100;
              END ELSE BEGIN
              ScoreGuide."Min Bid Value":=EvaluationCriteria."Target Qty";
              ScoreGuide."Min Date Value":=0D;
              ScoreGuide."Max Bid Value":=SupplierRatingTemp."Max Bid Value Limit";
              ScoreGuide."Max Date Value":=0D;
              //ScoreGuide."Response Value":=SupplierRatingTemp."NO Bid Rating Response Value";
              ScoreGuide."Score %":=0;
                END;
              i+=1;
              ScoreGuide.INIT;
              UNTIL i=2;
                  END;
                  END ELSE BEGIN
              IF EvaluationCriteria."Desired Perfomance Direction"=EvaluationCriteria."Desired Perfomance Direction"::"Decreasing KPI" THEN BEGIN
                  i:=1;
              REPEAT
              ScoreGuide.INIT;
              ScoreGuide."Appraisal Template ID":=SupplierRatingTemp.Code;
              ScoreGuide."Template Type":=SupplierRatingTemp."Template Type";
              ScoreGuide."Criteria Group":=EvaluationCriteria."Criteria Group";
              ScoreGuide."Checklist ID":=EvaluationCriteria."Checklist ID";
              IF i=1 THEN BEGIN
              ScoreGuide."Min Bid Value":=0;
              ScoreGuide."Min Date Value":=0D;
              ScoreGuide."Max Bid Value":=EvaluationCriteria."Target Qty"-1;
              ScoreGuide."Max Date Value":=0D;
              //ScoreGuide."Response Value":=SupplierRatingTemp."YES Bid Rating Response Value";
              ScoreGuide."Score %":=100;
              END ELSE BEGIN
              ScoreGuide."Min Bid Value":=EvaluationCriteria."Target Qty"+1;
              ScoreGuide."Min Date Value":=0D;
              ScoreGuide."Max Bid Value":=SupplierRatingTemp."Max Bid Value Limit";
              ScoreGuide."Max Date Value":=0D;
              //ScoreGuide."Response Value":=SupplierRatingTemp."NO Bid Rating Response Value";
              ScoreGuide."Score %":=0;
                END;
              i+=1;
              ScoreGuide.INIT;
              UNTIL i=2;
                    END;
                    END;
              END;
              IF EvaluationCriteria."Rating Type"=EvaluationCriteria."Rating Type"::"Options Text" THEN BEGIN
                  i:=5;
              REPEAT
              ScoreGuide.INIT;
              ScoreGuide."Appraisal Template ID":=SupplierRatingTemp.Code;
              ScoreGuide."Template Type":=SupplierRatingTemp."Template Type";
              ScoreGuide."Criteria Group":=EvaluationCriteria."Criteria Group";
              ScoreGuide."Checklist ID":=EvaluationCriteria."Checklist ID";
              ScoreGuide."Min Bid Value":=0;
              ScoreGuide."Min Date Value":=0D;
              ScoreGuide."Max Bid Value":=0;
              ScoreGuide."Max Date Value":=0D;
              IF i=1 THEN BEGIN
              ScoreGuide."Response Value":='1-POOR';
              ScoreGuide."Score %":=SupplierRatingTemp."1-POOR Option Text Bid Score %";
              END ELSE IF i=2 THEN BEGIN
              ScoreGuide."Response Value":='2-FAIR';
              ScoreGuide."Score %":=SupplierRatingTemp."2-FAIR Option Text Bid Score %";
                END ELSE IF i=3 THEN BEGIN
              ScoreGuide."Response Value":='3-GOOD';
              ScoreGuide."Score %":=SupplierRatingTemp."3-GOOD Option Text Bid Score %";
                END ELSE IF i=4 THEN BEGIN
              ScoreGuide."Response Value":='4-VERY GOOD';
              ScoreGuide."Score %":=SupplierRatingTemp."4-VERY GOOD  Text Bid Score %";
                END ELSE IF i=5 THEN BEGIN
              ScoreGuide."Response Value":='5-EXCELLENT';
              ScoreGuide."Score %":=SupplierRatingTemp."5-EXCELLENT Text Bid Score %";
                END;
              i+=1;
              ScoreGuide.INIT;
              UNTIL i=5;
              END;
          END;
          UNTIL EvaluationCriteria.NEXT=0;
        END;



        MESSAGE('Supplier Score Guide has been Suggested successfuly');
    end;

    procedure SuggestEvaluationCriteria(EvaluationHeader: Record "Prequalification Score Header")
    var
        Scoresheet: Record "Prequalification Score Line";
        SupplierRatingReq: Record "Supplier Rating Requirement";
        LineNo: Integer;
    begin

        EvaluationHeader.TESTFIELD("Prequalification Evaluation Te");

        Scoresheet.RESET;
        IF Scoresheet.FINDLAST THEN
          LineNo:=Scoresheet."Line No"+1;

        Scoresheet.RESET;
        Scoresheet.SETRANGE("Rating Template ID",EvaluationHeader."Prequalification Evaluation Te");
        Scoresheet.SETRANGE("Evaluation Voucher ID",EvaluationHeader.Code);
        IF Scoresheet.FINDSET THEN BEGIN
          Scoresheet.DELETEALL;

          END;

        SupplierRatingReq.RESET;
        SupplierRatingReq.SETRANGE("Appraisal Template ID",EvaluationHeader."Prequalification Evaluation Te");
        IF SupplierRatingReq.FINDSET THEN BEGIN
          REPEAT
          Scoresheet.INIT;
          Scoresheet."Evaluation Voucher ID":=EvaluationHeader.Code;
          Scoresheet."Line No":=LineNo;
          Scoresheet."Rating Template ID":=SupplierRatingReq."Appraisal Template ID";
          Scoresheet."Template Type":=SupplierRatingReq."Template Type";
          Scoresheet."Criteria Group":=SupplierRatingReq."Criteria Group";
          Scoresheet."Checklist ID":=SupplierRatingReq."Checklist ID";
          Scoresheet."Evaluation Requirement":=SupplierRatingReq."Evaluation Requirement";
          Scoresheet."Rating Type":=SupplierRatingReq."Rating Type";
          Scoresheet."Assigned Weight %":=SupplierRatingReq."Assigned Weight %";
          Scoresheet."Weighted Line Score":=Scoresheet."Score %"*Scoresheet."Assigned Weight %"/100;
          Scoresheet."Target Qty":=SupplierRatingReq."Target Qty";
          Scoresheet."Desired Perfomance Direction":=SupplierRatingReq."Desired Perfomance Direction";
          Scoresheet."Target Value":=SupplierRatingReq."Target Value";
          Scoresheet.INSERT(TRUE);
          LineNo+=1;
          UNTIL SupplierRatingReq.NEXT=0;
          END;
    end;

    procedure PostEvaluation(EvaluationHeader: Record "Prequalification Score Header")
    var
        Scoresheet: Record "Prequalification Score Line";
        SupplierRatingReq: Record "Supplier Rating Requirement";
        IFPResponseLine: Record "IFP Response Line";
    begin

        EvaluationHeader.TESTFIELD("Prequalification Evaluation Te");

        Scoresheet.RESET;
        Scoresheet.SETRANGE("Rating Template ID",EvaluationHeader."Prequalification Evaluation Te");
        Scoresheet.SETRANGE("Evaluation Voucher ID",EvaluationHeader.Code);
        IF Scoresheet.FINDSET THEN BEGIN
          Scoresheet.DELETEALL;
          END;

        SupplierRatingReq.RESET;
        SupplierRatingReq.SETRANGE("Appraisal Template ID",EvaluationHeader."Prequalification Evaluation Te");
        IF SupplierRatingReq.FINDSET THEN BEGIN
          REPEAT
          Scoresheet.INIT;
          Scoresheet."Evaluation Voucher ID":=EvaluationHeader.Code;
          Scoresheet."Rating Template ID":=SupplierRatingReq."Appraisal Template ID";
          Scoresheet."Template Type":=SupplierRatingReq."Template Type";
          Scoresheet."Criteria Group":=SupplierRatingReq."Criteria Group";
          Scoresheet."Checklist ID":=SupplierRatingReq."Checklist ID";
          Scoresheet."Evaluation Requirement":=SupplierRatingReq."Evaluation Requirement";
          Scoresheet."Rating Type":=SupplierRatingReq."Rating Type";
          Scoresheet."Assigned Weight %":=SupplierRatingReq."Assigned Weight %";
          Scoresheet."Weighted Line Score":=Scoresheet."Score %"*Scoresheet."Assigned Weight %"/100;
          Scoresheet."Target Qty":=SupplierRatingReq."Target Qty";
          Scoresheet."Desired Perfomance Direction":=SupplierRatingReq."Desired Perfomance Direction";
          Scoresheet."Target Value":=SupplierRatingReq."Target Value";
          Scoresheet.INSERT(TRUE);
          UNTIL SupplierRatingReq.NEXT=0;
          END;
    end;

    procedure SuggestLinesFromRequisitionTemplate(Purch: Record "Purchase Header")
    var
        PurchLines: Record "Purchase Line";
        RequisitionTempLine: Record "BoQ Template Line1";
        RequisitionTempheader: Record "Purchase Requisition Template";
        LineNo: Integer;
    begin
        //Purch.TESTFIELD("PRN Type");
        IF Purch."PRN Type"<>Purch."PRN Type"::Standard THEN
          ERROR('Purchase Requisition Must be Standard');

        PurchLines.RESET;
        IF PurchLines.FINDLAST THEN
          LineNo:=PurchLines."Line No.";

        //Transfer the Requisition Template Lines to PRN Lines
        RequisitionTempLine.RESET;
        RequisitionTempLine.SETRANGE("BoQ Template ID",Purch."Requisition Template ID");
        IF RequisitionTempLine.FINDSET THEN BEGIN
          REPEAT
            PurchLines.INIT;
            PurchLines."Document Type":=Purch."Document Type";
            PurchLines."Document No.":=Purch."No.";
            PurchLines."Line No.":=LineNo;
            PurchLines.Type:=RequisitionTempLine.Type;
            PurchLines."No.":=RequisitionTempLine."No.";
            PurchLines.Description:=RequisitionTempLine.Description;
            PurchLines.Quantity:=RequisitionTempLine.Quantity;
            PurchLines."Unit of Measure Code":=RequisitionTempLine."Unit of Measure Code";
            PurchLines.Amount:=RequisitionTempLine."Amount Excl. VAT";
            PurchLines."Shortcut Dimension 1 Code":=RequisitionTempLine."Shortcut Dimension 1 Code";
            PurchLines."Shortcut Dimension 2 Code":=RequisitionTempLine."Shortcut Dimension 2 Code";
            PurchLines."Variant Code":=RequisitionTempLine."Variant Code";
            PurchLines."Dimension Set ID":=RequisitionTempLine."Dimension Set ID";
            PurchLines."Item Category Code":=RequisitionTempLine."Item Category Code";
            PurchLines.INSERT(TRUE);
            LineNo:=LineNo+10000;
            UNTIL RequisitionTempLine.NEXT=0;

        END;
    end;

    procedure SuggestLinesFromRequisitionWorksTemplate(Purch: Record "Purchase Header")
    var
        PurchLines: Record "Purchase Line";
        RequisitionTempLine: Record "BoQ Template Line1";
        RequisitionTempheader: Record "Purchase Requisition Template";
        LineNo: Integer;
        NewDesc: Text;
    begin
        //Purch.TESTFIELD("PRN Type");
        IF Purch."PRN Type"<>Purch."PRN Type"::"Project Works" THEN
           ERROR('Purchase Requisition Must be Project Works');
        PurchLines.RESET;
        IF PurchLines.FINDLAST THEN
          LineNo:=PurchLines."Line No.";
        //Transfer the Requisition Template Lines to PRN Lines
        RequisitionTempLine.RESET;
        RequisitionTempLine.SETRANGE("BoQ Template ID",Purch."Requisition Template ID");
        IF RequisitionTempLine.FINDSET THEN BEGIN
          REPEAT
            PurchLines.INIT;
            PurchLines."Document Type":=Purch."Document Type";
            PurchLines."Document No.":=Purch."No.";
            PurchLines."Line No.":=LineNo;
            PurchLines.Type:=RequisitionTempLine.Type;
            PurchLines."No.":=RequisitionTempLine."No.";
            NewDesc:=COPYSTR(RequisitionTempLine.Description,1,50);
            PurchLines.Description:=NewDesc;
            PurchLines.Quantity:=RequisitionTempLine.Quantity;
            PurchLines."Unit of Measure Code":=RequisitionTempLine."Unit of Measure Code";
            PurchLines.Amount:=RequisitionTempLine."Amount Excl. VAT";
            PurchLines."Shortcut Dimension 1 Code":=RequisitionTempLine."Shortcut Dimension 1 Code";
            PurchLines."Shortcut Dimension 2 Code":=RequisitionTempLine."Shortcut Dimension 2 Code";
            PurchLines."Variant Code":=RequisitionTempLine."Variant Code";
            PurchLines."Dimension Set ID":=RequisitionTempLine."Dimension Set ID";
            PurchLines."Item Category Code":=RequisitionTempLine."Item Category Code";
            PurchLines.INSERT(TRUE);
            LineNo:=LineNo+10000;
            UNTIL RequisitionTempLine.NEXT=0;

        END;
    end;

    procedure SuggestPRNPersonnel_equipmentSpecification(Purch: Record "Purchase Header")
    var
        PurchLines: Record "Purchase Line";
        RequisitionTempLine: Record "BoQ Template Line1";
        RequisitionTempheader: Record "Purchase Requisition Template";
        PRNPersonnelSpecification: Record "PRN Personnel Specification";
        PRNPersonnelqualification: Record "PRN Personnel Qualification";
        PRNPersonnelExperience: Record "PRN Personnel Experience";
        PRNEquipmentsSpecification: Record "PRN Equipment Specification";
        ProjStaffTemplate: Record "Project Staff Template Line";
        ProjStaffExperienceTemplate: Record "Project Staff Template Experie";
        ProjStaffQualificationTemplate: Record "Project Staff Template Qualifi";
        WorksEquipemntSpecification: Record "Works Equipment Template Line";
    begin
        Purch.TESTFIELD("PRN Type");
        IF Purch."PRN Type"<>Purch."PRN Type"::"Project Works" THEN
          ERROR('Purchase Requisition Must be Project Works');

        //Transfer the Requisition Template Lines to PRN Lines
        ProjStaffTemplate.RESET;
        ProjStaffTemplate.SETRANGE("Key Staff Template ID",Purch."Project Staffing Template ID");
        IF ProjStaffTemplate.FINDSET THEN BEGIN
          REPEAT
            //Creation of PRN Personnel Specification details
            PRNPersonnelSpecification.INIT;
            PRNPersonnelSpecification."Document Type":=Purch."Document Type";
            PRNPersonnelSpecification."Document No.":=Purch."No.";
            PRNPersonnelSpecification."Staff Role Code":=ProjStaffTemplate."Project Role Code";
            PRNPersonnelSpecification."Title/Designation Description":=ProjStaffTemplate.Description;
            PRNPersonnelSpecification."Staff Category":=ProjStaffTemplate."Staff Category";
            PRNPersonnelSpecification."Min No. of Recomm Staff":=ProjStaffTemplate."Min No. of Recomm Staff";
            PRNPersonnelSpecification.INSERT(TRUE);

           UNTIL ProjStaffTemplate.NEXT=0;

        END;

        //Creation of PRN Personnel Experience details
        ProjStaffExperienceTemplate.RESET;
        ProjStaffExperienceTemplate.SETRANGE("Key Staff Template ID",Purch."Project Staffing Template ID");
        IF ProjStaffExperienceTemplate.FINDSET THEN BEGIN
          REPEAT
            PRNPersonnelExperience.INIT;
            PRNPersonnelExperience."Document Type":=Purch."Document Type";
            PRNPersonnelExperience."Document No.":=Purch."No.";
            PRNPersonnelExperience."Staff Role Code":=ProjStaffExperienceTemplate."Project Role Code";
            PRNPersonnelExperience."Experience Category":=ProjStaffExperienceTemplate."Experience Category";
            PRNPersonnelExperience."Entry No":=ProjStaffExperienceTemplate."Entry No";
            PRNPersonnelExperience."Minimum Years of Experience":=ProjStaffExperienceTemplate."Minimum Years of Experience";
            PRNPersonnelExperience."Minimum Experience Req":=ProjStaffExperienceTemplate."Minimum Experience Req";
            PRNPersonnelExperience.INSERT(TRUE);

            UNTIL ProjStaffExperienceTemplate.NEXT=0;
          END;

        //Creation of PRN Personnel Qualification details

        ProjStaffQualificationTemplate.RESET;
        ProjStaffQualificationTemplate.SETRANGE("Key Staff Template ID",Purch."Project Staffing Template ID");
        IF ProjStaffQualificationTemplate.FINDSET THEN BEGIN
          REPEAT
            PRNPersonnelqualification.INIT;
            PRNPersonnelqualification."Document Type":=Purch."Document Type";
            PRNPersonnelqualification."Document No.":=Purch."No.";
            PRNPersonnelqualification."Staff Role Code":=ProjStaffQualificationTemplate."Project Role Code";
            PRNPersonnelqualification."Entry No":=ProjStaffQualificationTemplate."Entry No";
            PRNPersonnelqualification."Qualification Category":=ProjStaffQualificationTemplate."Qualification Category";
            PRNPersonnelqualification."Minimum Qualification Req":=ProjStaffQualificationTemplate."Minimum Qualification Req";
            PRNPersonnelqualification.INSERT(TRUE);

            UNTIL ProjStaffQualificationTemplate.NEXT=0;
          END;

        //Creation of PRN Equipment Specifications
        WorksEquipemntSpecification.RESET;
        WorksEquipemntSpecification.SETRANGE("Equipment Template ID",Purch."Works Equipment Template ID");
        IF WorksEquipemntSpecification.FINDSET THEN BEGIN
          REPEAT
            PRNEquipmentsSpecification.INIT;
            PRNEquipmentsSpecification."Document Type":=Purch."Document Type";
            PRNEquipmentsSpecification."Document No.":=Purch."No.";
            PRNEquipmentsSpecification."Equipment Type":=WorksEquipemntSpecification."Equipment Type";
            PRNEquipmentsSpecification.Category:=WorksEquipemntSpecification.Category;
            PRNEquipmentsSpecification.Description:=WorksEquipemntSpecification.Description;
            PRNEquipmentsSpecification."Minimum Required Qty":=WorksEquipemntSpecification."Minimum Required Qty";
            PRNEquipmentsSpecification.INSERT(TRUE);
            UNTIL WorksEquipemntSpecification.NEXT=0;

          END;
        MESSAGE('Personnel & Equipment Specification for PRN: %1 has been suggested succesfuly',Purch."No.");
    end;

    local procedure "......Invitation For Supply................"()
    begin
    end;

    procedure PublishITT(ITT: Record "Standard Purchase Code")
    var
        Text0001: Label 'The Invitation To Tender Voucher %1 should be fully approved';
    begin
        IF ITT.Status<>ITT.Status::Released THEN
          ERROR(Text0001,ITT.Code);

        //Publish
        ITT.Published:=TRUE;
        ITT."Date/Time Published":=CURRENTDATETIME;
        ITT."Document Status":=ITT."Document Status"::Published;
        ITT.MODIFY;
        MESSAGE('Tender Advert Published Successfully to the E-Procurement Portal');
    end;

    procedure SuggestRequiredDocITT(ITT: Record "Standard Purchase Code")
    var
        ProcSetup: Record "Procurement Setup";
        ProccDocumentTempLine: Record "Procurement Doc Template Line";
        IFSRequiredDoc: Record "IFS Required Document";
    begin
        ProcSetup.GET;
        ProcSetup.TESTFIELD("Default Procurement Template");
        IFSRequiredDoc.RESET;
        IFSRequiredDoc.SETRANGE("Document No",ITT.Code);
        IF NOT IFSRequiredDoc.FINDSET THEN BEGIN
          ProccDocumentTempLine.RESET;
          ProccDocumentTempLine.SETRANGE("Template ID",ProcSetup."Default Procurement Template");
          ProccDocumentTempLine.SETRANGE("Procurement Process",ProccDocumentTempLine."Procurement Process"::"ITT Response");
          IF ProccDocumentTempLine.FINDSET THEN BEGIN
            REPEAT
            IFSRequiredDoc.INIT;
            IFSRequiredDoc."Document No":=ITT.Code;
            IFSRequiredDoc."Procurement Document Type ID":=ProccDocumentTempLine."Procurement Document Type";
            IFSRequiredDoc.Description:=ProccDocumentTempLine.Description;
            IFSRequiredDoc."Requirement Type":=ProccDocumentTempLine."Requirement Type";
            IFSRequiredDoc.INSERT(TRUE);
            UNTIL ProccDocumentTempLine.NEXT=0;
            END;

          END;
    end;

    procedure CreateAddendumNoticeITT(ITT: Record "Standard Purchase Code")
    var
        ReleasePurchDoc: Codeunit "Release Approval Document";
        TenderAddendum: Record "Tender Addendum Notice";
        ProcSetup: Record "Procurement Setup";
        TenderAddendumTypes: Record "Tender Addendum Type";
    begin
        ProcSetup.GET;
        ProcSetup.TESTFIELD("Tender Addendum Notice");
        ITT."Document Status":=ITT."Document Status"::Draft;
        ReleasePurchDoc.ReopenITT(ITT);
        ITT.MODIFY(TRUE);

        //create addendum notice
        TenderAddendum.RESET;
        TenderAddendum.SETRANGE("Invitation Notice No.",ITT.Code);
        IF NOT TenderAddendum.FINDSET THEN BEGIN
          TenderAddendum.INIT;
          TenderAddendum."Addendum Notice No.":='';
          TenderAddendum."Document Date":=TODAY;
          TenderAddendum."Invitation Notice No.":=ITT.Code;
          TenderAddendum.Description:='Addendum Notice for Tender Notice No: '+ITT.Code;
          TenderAddendum."Primary Addendum Type ID":=ProcSetup."Default Tender Addendum Type";
          IF TenderAddendumTypes.GET(TenderAddendum."Primary Addendum Type ID") THEN
          TenderAddendum."Addendum Type Description":=TenderAddendumTypes.Description;
          TenderAddendum."Tender No":=ITT."External Document No";
          TenderAddendum."Tender Description":=ITT.Description;
          TenderAddendum."Responsibility Center":=ITT."Responsibility Center";
          TenderAddendum."Original Submission Start Date":=ITT."Submission Start Date";
          TenderAddendum."Original Submission End Date":=ITT."Submission End Date";
          TenderAddendum."Original Submission Start Time":=ITT."Submission Start Time";
          TenderAddendum."Original Submission End Time":=ITT."Submission End Time";
          TenderAddendum."New Submission Start Date":=ITT."Submission Start Date";
          TenderAddendum."New Submission End Date":=ITT."Submission End Date";
          TenderAddendum."New Submission Start Time":=ITT."Submission Start Time";
          TenderAddendum."New Submission End Time":=ITT."Submission End Time";
          TenderAddendum."New Bid Opening Date":=ITT."Bid Opening Date";
          TenderAddendum."New Bid Opening Time":=ITT."Bid Opening Time";
          TenderAddendum."Original Bid Opening Date":=ITT."Bid Opening Date";
          TenderAddendum."Original Bid Opening Time":=ITT."Bid Opening Time";
          TenderAddendum."Original Prebid Meeting Date":=ITT."Mandatory Pre-bid Visit Date";
          TenderAddendum."New Prebid Meeting Date":=ITT."Mandatory Pre-bid Visit Date";
          TenderAddendum."Document Status":=TenderAddendum."Document Status"::Draft;

          TenderAddendum.INSERT(TRUE);
          END;
    end;

    procedure CancelITT(ITT: Record "Standard Purchase Code")
    var
        Text0001: Label 'The IFP voucher is still Active for submission';
        IFPResponse: Record "RFI Response";
        IFPResponseLine: Record "IFP Response Line";
        VendPrequalificationEntry: Record "Vendor Prequalification Entry";
        RandomDigit: Text[50];
        entryno: Integer;
        UserSetup: Record "User Setup";
    begin
        IF ITT."Submission End Date"> TODAY THEN
          ERROR(Text0001);
        ITT.TESTFIELD("Cancel Reason Code");
        ITT.TESTFIELD("Cancelled By");
        //Send Random pass-key
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID",USERID);
        UserSetup.SETRANGE(UserSetup."Cancel Invitation For Supply",TRUE);
        IF UserSetup.FINDSET THEN BEGIN
        FnSendEmaiNotificationOncancelITT(UserSetup);
          END;



        ITT."Document Status":=ITT."Document Status"::Cancelled;
        ITT.MODIFY(TRUE);
        MESSAGE('Invitation for Prequalification %1 has been closed successfuly',ITT.Code);
    end;

    procedure FnSendEmaiNotificationOncancelITT(UserSetup: Record "User Setup")
    var
        SupplierReq: Record Contact;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Procurement Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
        CompanyDetails: Text[250];
        SupplierDetails: Text[1000];
        SenderMessage: Text[1000];
        ProcNote: Text[1000];
        LoginDetails: Text[1000];
        PortalUser: Record "Dynasoft Portal User";
        Password: Text[50];
        ActivationDetails: Text[1000];
        RandomDigit: Text[50];
    begin
        ///Notifying Procurement Team on supplier Request
        RandomDigit := CREATEGUID;
        RandomDigit := DELCHR(RandomDigit,'=','{}-01');
        RandomDigit := COPYSTR(RandomDigit,1,8);

           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;


        /*
        RequesterEmail:=Vendor."E-Mail";
        RequesterName:=Vendor.Name;
        */
        Window.OPEN('Notifying the Sender...');

        WindowisOpen := TRUE;


        Counter:=Counter+1;
          Password:=RandomDigit;

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";
        CustEmail:=UserSetup."E-Mail";


        CompanyDetails:='Procurement Officer,'+'<BR></BR>'+UserSetup."Employee Name"+'<BR></BR>'+CompInfo.Name+'<BR>'+CompInfo.Address+'<BR></BR>'+CompInfo."Address 2"+'<BR></BR>'+CompInfo.City;
        SenderMessage:='Kindly Find below you random pass key<BR>'+Password;
        IF CustEmail='' THEN
         EXIT;


        //MESSAGE:='This is to notify you that there has been a request for Registration ' +  SupplierRequest."No." + ' From Supplier'+ SupplierRequest.Name;
        emailhdr:='e-Procurement Invitation For Supply Cancelation (ITT No:'+vend."No."+')';

        cu400.Create(CustEmail, emailhdr, CompanyDetails+'<BR></BR>'+SenderMessage, TRUE);

        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, RequesterEmail);

        cu400.AppendToBody(ProcNote);


        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;

         SLEEP(1000);
         Window.CLOSE;
    end;

    procedure CreateInvitationNotice(Purch: Record "Purchase Header")
    var
        UserSetup: Record "User Setup";
        IFS: Record "Standard Purchase Code";
        ProcSetup: Record "Procurement Setup";
        PurchLines: Record "Purchase Line";
        IFSPurchLines: Record "Standard Purchase Line";
        IFSMajorWorkDeliverable: Record "IFS Major Work_Deliverable";
        PRNMajorWorkDeliverable: Record "PRN Major Work Deliverable";
        IFSKeyStaff: Record "IFS Key Staff";
        PRNPersonnelSpecification: Record "PRN Personnel Specification";
        IFSStaffQualification: Record "IFS Staff Min Qualification";
        PRNStaffQualification: Record "PRN Personnel Qualification";
        PRNPersonnelExperience: Record "PRN Personnel Experience";
        IFSPersonnelExperience: Record "IFS Staff Min Experience";
        PRNEquipmentsSpecification: Record "PRN Equipment Specification";
        IFSEquipmentsSpecification: Record "IFS Required Equipment";
        EmailNotification: Codeunit "Email Notifications";
        CompInfo: Record "Company Information";
    begin
        IF Purch."PRN Conversion Procedure"<>Purch."PRN Conversion Procedure"::"Invitation For Supply" THEN
          ERROR('The PRN %1  must be one that supports direct creation of Invitation Notices',Purch."No.");
        ProcSetup.GET;
          //Check Procurement User
          UserSetup.RESET;
          UserSetup.SETRANGE("User ID",USERID);
          IF UserSetup.FINDSET THEN BEGIN
            UserSetup.TESTFIELD("Purchase Resp. Ctr. Filter");
            IF UserSetup."Authorize IFS Creator"=FALSE THEN
              ERROR('You Must be Authorized IFS Creator, Kindly contact system administrator');
            IF UserSetup."Purchase Resp. Ctr. Filter"<>Purch."Responsibility Center" THEN
              ERROR('You are not authorized to create IFS for this resonsibility center %1',Purch."Responsibility Center");
            END;

        //check if the PRN has associated IFS Notice
          IF (Purch."Ordered PRN"=TRUE) OR (Purch."Linked IFS No."<>'') THEN
            ERROR('The PRN %1 has been already ordered',Purch."No.");

          //The total value of the PRN request must be within the available procurement budget
          IF Purch."Total PRN Amount (LCY)">Purch."PP Total Available Budget" THEN
            ERROR('The total value of the PRN request must be within the available procurement budget');

           //Testfields no blanks allowed
           Purch.TESTFIELD("PP  Invitation Notice Type");
           Purch.TESTFIELD("PP Solicitation Type");
           Purch.TESTFIELD("PP Procurement Method");

          //Action should automatically create an Invitation For Supply (IFS)
          IFS.RESET;
          IFS.SETRANGE("PRN No.",Purch."No.");
          IF NOT IFS.FINDSET THEN BEGIN
            IFS.INIT;
            IFS.Code:='';
            IFS.VALIDATE("Invitation Notice Type",Purch."PP  Invitation Notice Type");
            IFS.VALIDATE(Description,Purch.Description);
            IFS.VALIDATE("Tender Name",Purch.Description);
            IFS.VALIDATE(Name,Purch.Description);
            IFS.VALIDATE("Tender Summary",Purch.Description);

            //IFS."Location Code":=Purch."Location Code";
            IFS.VALIDATE("Location Code",Purch."Location Code");
            IFS.VALIDATE("Requisition Product Group",Purch."Requisition Product Group");
            IFS.VALIDATE("Document Date",TODAY);
            IFS.VALIDATE("PRN No.",Purch."No.");
            IFS.VALIDATE("Responsibility Center",Purch."Responsibility Center");
            IFS.VALIDATE("Requisition Product Group",Purch."Requisition Product Group");
            IFS.VALIDATE("Requisition Template ID",Purch."Requisition Template ID");
            IFS.VALIDATE("Solicitation Type",Purch."PP Solicitation Type");
            IFS.VALIDATE("Bid Selection Method",Purch."PP Bid Selection Method");
            IFS.VALIDATE("Procurement Method",Purch."PP Procurement Method");
            IF IFS."Invitation Notice Type"=IFS."Invitation Notice Type"::"Single  Stage Tender" THEN
            IFS.VALIDATE("Tender Validity Duration",ProcSetup."Default Single Stage Tender");
            IF IFS."Invitation Notice Type"=IFS."Invitation Notice Type"::"Two Stage Tender" THEN
            IFS.VALIDATE("Tender Validity Duration",ProcSetup."Default Two Stage Tender valid");
            IF IFS."Invitation Notice Type"=IFS."Invitation Notice Type"::RFQ THEN
            IFS.VALIDATE("Tender Validity Duration",ProcSetup."Default RFQ Validity Duration");
            IF IFS."Invitation Notice Type"=IFS."Invitation Notice Type"::"Low Value Procurement" THEN
            IFS.VALIDATE("Tender Validity Duration",ProcSetup."Default LVP Validity Duration");
            IFS.VALIDATE("Purchaser Code",Purch."Purchaser Code");
            IFS.VALIDATE("Language Code",ProcSetup."Default Language Code");
            IFS.VALIDATE("Appointer of Bid Arbitrator",ProcSetup."Default Arbitrator Appointer");
            IFS.VALIDATE("Requesting Region",Purch.Region);
            IFS.VALIDATE("Directorate Code",Purch."Directorate Code");
             //MESSAGE('"Directorate Code" %1',Purch."Directorate Code");
            IFS.VALIDATE("Department Code",Purch."Department Code");
            IFS.VALIDATE("Procurement Plan ID",Purch."Procurement Plan ID");
            IFS.VALIDATE("Procurement Plan Entry No",Purch."Procurement Plan Entry No");
            IFS.VALIDATE(Job,Purch.Job);
            IFS.VALIDATE("Job Task No.",Purch."Job Task No.");
            IFS.VALIDATE("PP Planning Category",Purch."PP Planning Category");
            IFS.VALIDATE("PP Funding Source ID",Purch."PP Funding Source ID");
            IFS.VALIDATE("PP Total Budget",Purch."PP Total Budget");
            IFS.VALIDATE("PP Total Actual Costs",Purch."PP Total Actual Costs");
            IFS.VALIDATE("PP Total Commitments",Purch."PP Total Commitments");
            IFS.VALIDATE("PP Total Available Budget",Purch."PP Total Available Budget");
            IFS.VALIDATE("PP Preference/Reservation Code",Purch."PP Preference/Reservation Code");
            //IFS.VALIDATE("Financial Year Code",ProcSetup.
            IFS.VALIDATE("Works Category",Purch."Works Category");
            IFS.VALIDATE("Procurement Type",Purch."Procurement Type");
            IFS.VALIDATE("Procurement Category ID",Purch."PP Planning Category");
            IFS.VALIDATE("Project ID",Purch.Job);
            IFS.VALIDATE("Requesting Directorate",Purch."Directorate Code");
            IFS.VALIDATE("Requesting Department",Purch."Department Code");

            CompInfo.GET;
            IFS.Address:=CompInfo.Address;
            IFS."Procuring Entity Name/Contact":=CompInfo.Name;
            IFS."Address 2":=CompInfo."Address 2";
            IFS."Post Code":=CompInfo."Post Code";
            IFS.City:=CompInfo.City;
            IFS."Country/Region Code":=CompInfo."Country/Region Code";
            IFS."Phone No.":=CompInfo."Phone No.";
            IFS."E-Mail":=CompInfo."E-Mail";
            IFS."Primary Tender Submission":=CompInfo.Address;
            IFS."Primary Engineer Contact":=CompInfo.Address;
            ProcSetup.GET;
            IFS."Bid Security %":=ProcSetup."Default Bid Security %";
            IFS."Advance Payment Security %":=ProcSetup."Default Advance Pay Security %";
            IFS."Performance Security %":=ProcSetup."Default Performance Security %";
            IFS."Bid Security Validity Duration":=ProcSetup."Bid Security Validity(After)";

            IF IFS.INSERT(TRUE) THEN BEGIN
              PurchLines.RESET;
              PurchLines.SETRANGE("Document No.",Purch."No.");
              PurchLines.SETRANGE("Document Type",Purch."Document Type");
              IF PurchLines.FINDSET THEN BEGIN
                REPEAT
                  //2.IFS Purchase Lines (T174)-Default values shall be inherited from PRN Lines (T39)
                  IFSPurchLines.INIT;
                  IFSPurchLines.VALIDATE("Standard Purchase Code",IFS.Code);
                  IFSPurchLines.VALIDATE("Line No.",PurchLines."Line No.");
                  IFSPurchLines.VALIDATE(Type,PurchLines.Type);
                  IFSPurchLines.VALIDATE("No.",PurchLines."No.");
                  IFSPurchLines.VALIDATE(Description,PurchLines.Description);
                  IFSPurchLines.VALIDATE(Quantity,PurchLines.Quantity);
                  IFSPurchLines.VALIDATE("Unit of Measure Code",PurchLines."Unit of Measure Code");
                  IFSPurchLines.VALIDATE("Shortcut Dimension 1 Code",PurchLines."Shortcut Dimension 1 Code");
                  IFSPurchLines.VALIDATE("Shortcut Dimension 2 Code",PurchLines."Shortcut Dimension 2 Code");
                  IFSPurchLines.VALIDATE("Variant Code",PurchLines."Variant Code");
                  IFSPurchLines.VALIDATE("Dimension Set ID",PurchLines."Dimension Set ID");
                  IFSPurchLines.VALIDATE("Item Category",PurchLines."Item Category Code");
                  IFSPurchLines.INSERT(TRUE);
                  UNTIL PurchLines.NEXT=0;
                END;

              //3.IFS Major Work Deliverables table-Default values shall be inherited from the PRN Major Work Deliverable table
              PRNMajorWorkDeliverable.RESET;
              PRNMajorWorkDeliverable.SETRANGE("Document No.",Purch."No.");
              IF PRNMajorWorkDeliverable.FINDSET THEN BEGIN
                REPEAT
                  IFSMajorWorkDeliverable.INIT;
                  IFSMajorWorkDeliverable.VALIDATE("Document No",IFS.Code);
                  IFSMajorWorkDeliverable.VALIDATE("Entry No",PRNMajorWorkDeliverable."Entry No");
                  IFSMajorWorkDeliverable.VALIDATE("Major Activity Description",PRNMajorWorkDeliverable.Description);
                  IFSMajorWorkDeliverable.INSERT(TRUE);
                  UNTIL PRNMajorWorkDeliverable.NEXT=0;
                END;

                //4.IFS Key Staff table-Default values shall be inherited from the PRN Personnel Specification IFS Key Staff Table FieldsMapping Rules
                PRNPersonnelSpecification.RESET;
                PRNPersonnelSpecification.SETRANGE("Document No.",Purch."No.");
                IF PRNPersonnelSpecification.FINDSET THEN BEGIN
                  REPEAT
                    IFSKeyStaff.INIT;
                    IFSKeyStaff."IFS Code":=IFS.Code;
                    IFSKeyStaff."Staff Role Code":=PRNPersonnelSpecification."Staff Role Code";
                    IFSKeyStaff."Title/Designation Description":=PRNPersonnelSpecification."Title/Designation Description";
                    IFSKeyStaff."Staff Category":=PRNPersonnelSpecification."Staff Category";
                    IFSKeyStaff."Min No. of Recomm Staff":=PRNPersonnelSpecification."Min No. of Recomm Staff";
                    IFSKeyStaff.INSERT(TRUE);
                    UNTIL PRNPersonnelSpecification.NEXT=0;
                  END;

                  //5.IFS Staff Min Qualification-Default values shall be inherited from the PRN Personnel Qualification
                  PRNStaffQualification.RESET;
                  PRNStaffQualification.SETRANGE("Document No.",Purch."No.");
                  IF PRNStaffQualification.FINDSET THEN BEGIN
                    REPEAT
                      IFSStaffQualification.INIT;
                      IFSStaffQualification."IFS Code":=IFS.Code;
                      IFSStaffQualification."Project Role Code":=PRNStaffQualification."Staff Role Code";
                      IFSStaffQualification."Entry No":=PRNStaffQualification."Entry No";
                      IFSStaffQualification."Qualification Category":=PRNStaffQualification."Qualification Category";
                      IFSStaffQualification."Minimum Qualification Req":=PRNStaffQualification."Minimum Qualification Req";
                      IFSStaffQualification.INSERT(TRUE);
                      UNTIL PRNStaffQualification.NEXT=0;
                    END;

                  //6.IFS Staff Min Experience -Default values shall be inherited from the PRN Personnel Experience
                  PRNPersonnelExperience.RESET;
                  PRNPersonnelExperience.SETRANGE("Document No.",Purch."No.");
                  IF PRNPersonnelExperience.FINDSET THEN BEGIN
                    REPEAT
                      IFSPersonnelExperience.INIT;
                      IFSPersonnelExperience."IFS Code":=IFS.Code;
                      IFSPersonnelExperience."Project Role Code":=PRNPersonnelExperience."Staff Role Code";
                      IFSPersonnelExperience."Experience Category":=PRNPersonnelExperience."Experience Category";
                      IFSPersonnelExperience."Entry No":=PRNPersonnelExperience."Entry No";
                      IFSPersonnelExperience."Minimum Years of Experience":=PRNPersonnelExperience."Minimum Years of Experience";
                      IFSPersonnelExperience."Minimum Experience Req":=PRNPersonnelExperience."Minimum Experience Req";
                      IFSPersonnelExperience.INSERT(TRUE);

                      UNTIL PRNPersonnelExperience.NEXT=0;
                    END;

                    //7.IFS Required Equipment- Default values shall be inherited from the PRN Equipment Specification
                    PRNEquipmentsSpecification.RESET;
                    PRNEquipmentsSpecification.SETRANGE("Document No.",Purch."No.");
                    IF PRNEquipmentsSpecification.FINDSET THEN BEGIN
                      REPEAT

                        IFSEquipmentsSpecification.INIT;
                        IFSEquipmentsSpecification."Document No":=IFS.Code;
                        IFSEquipmentsSpecification."Equipment Type Code":=PRNEquipmentsSpecification."Equipment Type";
                        IFSEquipmentsSpecification.Category:=PRNEquipmentsSpecification.Category;
                        IFSEquipmentsSpecification.Description:=PRNEquipmentsSpecification.Description;
                        IFSEquipmentsSpecification."Minimum Required Qty":=PRNEquipmentsSpecification."Minimum Required Qty";
                        IFSEquipmentsSpecification.INSERT(TRUE);
                        UNTIL PRNEquipmentsSpecification.NEXT=0;
                      END;
              END;
            MESSAGE('Purchase Requisition No: %1 has successfully been converted to Invitation Notice No: %2. Please check',Purch."No.",IFS.Code);
            PAGE.RUN(75078,IFS);
            Purch."Ordered PRN":=TRUE;
            Purch."PRN Order Date/Time":=CURRENTDATETIME;
            Purch."Linked IFS No.":=IFS.Code;
            Purch.MODIFY(TRUE);
            //Back Email Notification to requestor.
           // EmailNotification.SendPRNApprovedMailAfterIFSCreation(Purch);

          END;
    end;

    procedure CopyPRNDetails(Purch: Record "Purchase Header"; IFSDetail: Record "Standard Purchase Code")
    var
        UserSetup: Record "User Setup";
        IFS: Record "Standard Purchase Code";
        ProcSetup: Record "Procurement Setup";
        PurchLines: Record "Purchase Line";
        IFSPurchLines: Record "Standard Purchase Line";
        IFSMajorWorkDeliverable: Record "IFS Major Work_Deliverable";
        PRNMajorWorkDeliverable: Record "PRN Major Work Deliverable";
        IFSKeyStaff: Record "IFS Key Staff";
        PRNPersonnelSpecification: Record "PRN Personnel Specification";
        IFSStaffQualification: Record "IFS Staff Min Qualification";
        PRNStaffQualification: Record "PRN Personnel Qualification";
        PRNPersonnelExperience: Record "PRN Personnel Experience";
        IFSPersonnelExperience: Record "IFS Staff Min Experience";
        PRNEquipmentsSpecification: Record "PRN Equipment Specification";
        IFSEquipmentsSpecification: Record "IFS Required Equipment";
        EmailNotification: Codeunit "Email Notifications";
    begin
        IF Purch."PRN Conversion Procedure"<>Purch."PRN Conversion Procedure"::"Invitation For Supply" THEN
          ERROR('The PRN %1  must be one that supports direct creation of Invitation Notices',Purch."No.");
        ProcSetup.GET;
          //Check Procurement User
          UserSetup.RESET;
          UserSetup.SETRANGE("User ID",USERID);
          IF UserSetup.FINDSET THEN BEGIN
            UserSetup.TESTFIELD("Purchase Resp. Ctr. Filter");
            IF UserSetup."Authorize IFS Creator"=FALSE THEN
              ERROR('You Must be Authorized IFS Creator, Kindly contact system administrator');
            IF UserSetup."Purchase Resp. Ctr. Filter"<>Purch."Responsibility Center" THEN
              ERROR('You are not authorized to create IFS for this resonsibility center %1',Purch."Responsibility Center");
            END;

        //check if the PRN has associated IFS Notice
         /* IF (Purch."Ordered PRN"=TRUE) OR (Purch."Linked IFS No."<>'') THEN
            ERROR('The PRN %1 has been already ordered',Purch."No.");*/

          //The total value of the PRN request must be within the available procurement budget
          /*IF Purch."Total PRN Amount (LCY)">Purch."PP Total Available Budget" THEN
            ERROR('The total value of the PRN request must be within the available procurement budget');*/

           //Testfields no blanks allowed
           Purch.TESTFIELD("PP  Invitation Notice Type");
           Purch.TESTFIELD("PP Solicitation Type");
           Purch.TESTFIELD("PP Procurement Method");

          //Action should automatically create an Invitation For Supply (IFS)
          IFS.RESET;
          IFS.SETRANGE(Code,IFSDetail.Code);
          IF IFS.FINDSET THEN BEGIN
            IFS.INIT;
            //IFS.Code:='';
            IFS.VALIDATE("Invitation Notice Type",Purch."PP  Invitation Notice Type");
            IFS.VALIDATE("Document Date",TODAY);
            IFS.VALIDATE("PRN No.",Purch."No.");
            IFS.VALIDATE("Responsibility Center",Purch."Responsibility Center");
            IFS.VALIDATE("Location Code",Purch."Location Code");
            IFS.VALIDATE("Procurement Type",Purch."Procurement Type");
            IFS.VALIDATE("Requisition Product Group",Purch."Requisition Product Group");
            IFS.VALIDATE("Requisition Template ID",Purch."Requisition Template ID");
            IFS.VALIDATE("Solicitation Type",Purch."PP Solicitation Type");
            IFS.VALIDATE("Bid Selection Method",Purch."PP Bid Selection Method");
            IFS.VALIDATE("Procurement Method",Purch."PP Procurement Method");
            IF IFS."Invitation Notice Type"=IFS."Invitation Notice Type"::"Single  Stage Tender" THEN
            IFS.VALIDATE("Tender Validity Duration",ProcSetup."Default Single Stage Tender");
            IF IFS."Invitation Notice Type"=IFS."Invitation Notice Type"::"Two Stage Tender" THEN
            IFS.VALIDATE("Tender Validity Duration",ProcSetup."Default Two Stage Tender valid");
            IF IFS."Invitation Notice Type"=IFS."Invitation Notice Type"::RFQ THEN
            IFS.VALIDATE("Tender Validity Duration",ProcSetup."Default RFQ Validity Duration");
            IF IFS."Invitation Notice Type"=IFS."Invitation Notice Type"::"Low Value Procurement" THEN
            IFS.VALIDATE("Tender Validity Duration",ProcSetup."Default LVP Validity Duration");
            IFS.VALIDATE("Purchaser Code",UserSetup."Salespers./Purch. Code");
            IFS.VALIDATE("Language Code",ProcSetup."Default Language Code");
            IFS.VALIDATE("Appointer of Bid Arbitrator",ProcSetup."Default Arbitrator Appointer");
            IFS.VALIDATE("Requesting Region",Purch.Region);
            IFS.VALIDATE("Directorate Code",Purch."Directorate Code");
            IFS.VALIDATE("Department Code",Purch."Department Code");
            IFS.VALIDATE("Procurement Plan ID",Purch."Procurement Plan ID");
            IFS.VALIDATE("Procurement Plan Entry No",Purch."Procurement Plan Entry No");
            IFS.VALIDATE(Job,Purch.Job);
            IFS.VALIDATE("Job Task No.",Purch."Job Task No.");
            IFS.VALIDATE("PP Planning Category",Purch."PP Planning Category");
            IFS.VALIDATE("PP Funding Source ID",Purch."Funding Source");
            IFS.VALIDATE("PP Total Budget",Purch."PP Total Budget");
            IFS.VALIDATE("PP Total Actual Costs",Purch."PP Total Actual Costs");
            IFS.VALIDATE("PP Total Commitments",Purch."PP Total Commitments");
            IFS.VALIDATE("PP Total Available Budget",Purch."PP Total Available Budget");
            IFS.VALIDATE("PP Preference/Reservation Code",Purch."PP Preference/Reservation Code");
            //IFS.VALIDATE("Financial Year Code",ProcSetup.
            IFS.VALIDATE("Works Category",Purch."Works Category");

            IF IFS.MODIFY(TRUE) THEN BEGIN
              PurchLines.RESET;
              PurchLines.SETRANGE("Document No.",Purch."No.");
              PurchLines.SETRANGE("Document Type",Purch."Document Type");
              IF PurchLines.FINDSET THEN BEGIN
                REPEAT
                  //2.IFS Purchase Lines (T174)-Default values shall be inherited from PRN Lines (T39)
                  IFSPurchLines.INIT;
                  IFSPurchLines.VALIDATE("Standard Purchase Code",IFS.Code);
                  IFSPurchLines.VALIDATE("Line No.",PurchLines."Line No.");
                  IFSPurchLines.VALIDATE(Type,PurchLines.Type);
                  IFSPurchLines.VALIDATE("No.",PurchLines."No.");
                  IFSPurchLines.VALIDATE(Description,PurchLines.Description);
                  IFSPurchLines.VALIDATE(Quantity,PurchLines.Quantity);
                  IFSPurchLines.VALIDATE("Unit of Measure Code",PurchLines."Unit of Measure Code");
                  IFSPurchLines.VALIDATE("Shortcut Dimension 1 Code",PurchLines."Shortcut Dimension 1 Code");
                  IFSPurchLines.VALIDATE("Shortcut Dimension 2 Code",PurchLines."Shortcut Dimension 2 Code");
                  IFSPurchLines.VALIDATE("Variant Code",PurchLines."Variant Code");
                  IFSPurchLines.VALIDATE("Dimension Set ID",PurchLines."Dimension Set ID");
                  IFSPurchLines.VALIDATE("Item Category",PurchLines."Item Category Code");
                  IFSPurchLines.INSERT(TRUE);
                  UNTIL PurchLines.NEXT=0;
                END;

              //3.IFS Major Work Deliverables table-Default values shall be inherited from the PRN Major Work Deliverable table
              PRNMajorWorkDeliverable.RESET;
              PRNMajorWorkDeliverable.SETRANGE("Document No.",Purch."No.");
              IF PRNMajorWorkDeliverable.FINDSET THEN BEGIN
                REPEAT
                  IFSMajorWorkDeliverable.INIT;
                  IFSMajorWorkDeliverable.VALIDATE("Document No",IFS.Code);
                  IFSMajorWorkDeliverable.VALIDATE("Entry No",PRNMajorWorkDeliverable."Entry No");
                  IFSMajorWorkDeliverable.VALIDATE("Major Activity Description",PRNMajorWorkDeliverable.Description);
                  IFSMajorWorkDeliverable.INSERT(TRUE);
                  UNTIL PRNMajorWorkDeliverable.NEXT=0;
                END;

                //4.IFS Key Staff table-Default values shall be inherited from the PRN Personnel Specification IFS Key Staff Table FieldsMapping Rules
                PRNPersonnelSpecification.RESET;
                PRNPersonnelSpecification.SETRANGE("Document No.",Purch."No.");
                IF PRNPersonnelSpecification.FINDSET THEN BEGIN
                  REPEAT
                    IFSKeyStaff.INIT;
                    IFSKeyStaff."IFS Code":=IFS.Code;
                    IFSKeyStaff."Staff Role Code":=PRNPersonnelSpecification."Staff Role Code";
                    IFSKeyStaff."Title/Designation Description":=PRNPersonnelSpecification."Title/Designation Description";
                    IFSKeyStaff."Staff Category":=PRNPersonnelSpecification."Staff Category";
                    IFSKeyStaff."Min No. of Recomm Staff":=PRNPersonnelSpecification."Min No. of Recomm Staff";
                    IFSKeyStaff.INSERT(TRUE);
                    UNTIL PRNPersonnelSpecification.NEXT=0;
                  END;

                  //5.IFS Staff Min Qualification-Default values shall be inherited from the PRN Personnel Qualification
                  PRNStaffQualification.RESET;
                  PRNStaffQualification.SETRANGE("Document No.",Purch."No.");
                  IF PRNStaffQualification.FINDSET THEN BEGIN
                    REPEAT
                      IFSStaffQualification.INIT;
                      IFSStaffQualification."IFS Code":=IFS.Code;
                      IFSStaffQualification."Project Role Code":=PRNStaffQualification."Staff Role Code";
                      IFSStaffQualification."Entry No":=PRNStaffQualification."Entry No";
                      IFSStaffQualification."Qualification Category":=PRNStaffQualification."Qualification Category";
                      IFSStaffQualification."Minimum Qualification Req":=PRNStaffQualification."Minimum Qualification Req";
                      IFSStaffQualification.INSERT(TRUE);
                      UNTIL PRNStaffQualification.NEXT=0;
                    END;

                  //6.IFS Staff Min Experience -Default values shall be inherited from the PRN Personnel Experience
                  PRNPersonnelExperience.RESET;
                  PRNPersonnelExperience.SETRANGE("Document No.",Purch."No.");
                  IF PRNPersonnelExperience.FINDSET THEN BEGIN
                    REPEAT
                      IFSPersonnelExperience.INIT;
                      IFSPersonnelExperience."IFS Code":=IFS.Code;
                      IFSPersonnelExperience."Project Role Code":=PRNPersonnelExperience."Staff Role Code";
                      IFSPersonnelExperience."Experience Category":=PRNPersonnelExperience."Experience Category";
                      IFSPersonnelExperience."Entry No":=PRNPersonnelExperience."Entry No";
                      IFSPersonnelExperience."Minimum Years of Experience":=PRNPersonnelExperience."Minimum Years of Experience";
                      IFSPersonnelExperience."Minimum Experience Req":=PRNPersonnelExperience."Minimum Experience Req";
                      IFSPersonnelExperience.INSERT(TRUE);

                      UNTIL PRNPersonnelExperience.NEXT=0;
                    END;

                    //7.IFS Required Equipment- Default values shall be inherited from the PRN Equipment Specification
                    PRNEquipmentsSpecification.RESET;
                    PRNEquipmentsSpecification.SETRANGE("Document No.",Purch."No.");
                    IF PRNEquipmentsSpecification.FINDSET THEN BEGIN
                      REPEAT

                        IFSEquipmentsSpecification.INIT;
                        IFSEquipmentsSpecification."Document No":=IFS.Code;
                        IFSEquipmentsSpecification."Equipment Type Code":=PRNEquipmentsSpecification."Equipment Type";
                        IFSEquipmentsSpecification.Category:=PRNEquipmentsSpecification.Category;
                        IFSEquipmentsSpecification.Description:=PRNEquipmentsSpecification.Description;
                        IFSEquipmentsSpecification."Minimum Required Qty":=PRNEquipmentsSpecification."Minimum Required Qty";
                        IFSEquipmentsSpecification.INSERT(TRUE);
                        UNTIL PRNEquipmentsSpecification.NEXT=0;
                      END;
              END;
            MESSAGE('Purchase Requisition No: %1 has successfully been converted to Invitation Notice No: %2. Please check',Purch."No.",IFS.Code);
            PAGE.RUN(75078,IFS);
            Purch."Ordered PRN":=TRUE;
            Purch."PRN Order Date/Time":=CURRENTDATETIME;
            Purch."Linked IFS No.":=IFS.Code;
            Purch.MODIFY(TRUE);
            //Back Email Notification to requestor.
            EmailNotification.SendPRNApprovedMailAfterIFSCreation(Purch);

          END;
    end;

    procedure CancelIFSInvitation(IFS: Record "Standard Purchase Code")
    var
        Text0001: Label 'The IFP voucher is still Active for submission';
        BIDResponse: Record "Purchase Header";
        IFPResponseLine: Record "IFP Response Line";
        VendPrequalificationEntry: Record "Vendor Prequalification Entry";
        UserSetup: Record "User Setup";
        TenderCommitteAppointment: Record "IFS Tender Committee";
        IFSPrebid: Record "IFS Prebid Register";
        TenderAddendum: Record "Tender Addendum Notice";
        BidOpeningRegister: Record "Bid Opening Register";
        BidEvaluation: Record "Bid Evaluation Register";
        BidTabulation: Record "Bid Tabulation Header";
    begin
         //Check Procurement User
          UserSetup.RESET;
          UserSetup.SETRANGE("User ID",USERID);
          IF UserSetup.FINDSET THEN BEGIN
            UserSetup.TESTFIELD("Purchase Resp. Ctr. Filter");
            IF UserSetup."Cancel Invitation For Supply"=FALSE THEN
              ERROR('The function can only be executed by authorized users , Kindly contact system administrator');
            IF UserSetup."Purchase Resp. Ctr. Filter"<>IFS."Responsibility Center" THEN
              ERROR('You are not authorized to create IFS for this resonsibility center %1',IFS."Responsibility Center");
            END;

        //check for IFS random key
        IF IFS."Sent Cancellation Secret Code"= '' THEN  BEGIN
          FnSendSecretCodeOnIFSCancellation(IFS,USERID);
          END ELSE BEGIN
            IF IFS."Cancellation Secret Code"<>IFS."Sent Cancellation Secret Code" THEN
              ERROR('Kindly input The correct Cancellation Secret Code sent to your EMail %1',UserSetup."E-Mail");
            END;
          IFS.TESTFIELD("Cancel Reason Code");
          IFS.TESTFIELD("Cancellation Date");

          //v.The Tender Committee Appointment Vouchers linked to the IFS shall be cancelled
        TenderCommitteAppointment.RESET;
        TenderCommitteAppointment.SETRANGE("IFS Code",IFS.Code);
        IF TenderCommitteAppointment.FINDSET THEN BEGIN
          TenderCommitteAppointment."Document Status":=TenderCommitteAppointment."Document Status"::Cancelled;
          TenderCommitteAppointment.MODIFY(TRUE);
          END;

        //vi.The prebid meeting register linked to the IFS shall be cancelled
        IFSPrebid.RESET;
        IFSPrebid.SETRANGE("IFS Code",IFS.Code);
        IF IFSPrebid.FINDSET THEN BEGIN
          IFSPrebid."Document Status":=IFS."Document Status"::Cancelled;
          IFSPrebid.MODIFY(TRUE);
          END;

        //vii.The Bid Response Vouchers (Mapped to Quotes on T38) linked to this IFS shall be marked as Cancelled
        BIDResponse.RESET;
        BIDResponse.SETRANGE("Linked IFS No.",IFS.Code);
        IF BIDResponse.FINDSET THEN BEGIN
          BIDResponse."Document Status":=BIDResponse."Document Status"::Cancelled;
          BIDResponse.MODIFY(TRUE);
          END;

        //viii.Any Tender Addendum Notices linked to a given IFS shall be set to cancelled
        TenderAddendum.RESET;
        TenderAddendum.SETRANGE("Invitation Notice No.",IFS.Code);
        IF TenderAddendum.FINDSET THEN BEGIN
          TenderAddendum."Document Status":=TenderAddendum."Document Status"::Cancelled;
          TenderAddendum.MODIFY(TRUE);
          END;

        //Any bid/tender opening register linked to the IFS shall be cancelled
        BidOpeningRegister.RESET;
        BidOpeningRegister.SETRANGE("IFS Code",IFS.Code);
        IF BidOpeningRegister.FINDSET THEN BEGIN
          BidOpeningRegister."Document Status":=BidOpeningRegister."Document Status"::Cancelled;
          BidOpeningRegister.MODIFY(TRUE);
          END;

        //x.Any bid evaluation register linked to the IFS shall be cancelled
        BidEvaluation.RESET;
        BidEvaluation.SETRANGE("IFS Code",IFS.Code);
        IF BidEvaluation.FINDSET THEN BEGIN
          BidEvaluation."Document Status":=BidEvaluation."Document Status"::Cancelled;
          BidEvaluation.MODIFY(TRUE);
          END;

        //xi.Any bid evaluation report, Procurement Professional Opinion or Notice of Award linked to the IFS shall be cancelled by
        BidTabulation.RESET;
        BidTabulation.SETRANGE("IFS Code",IFS.Code);
        IF BidTabulation.FINDSET THEN BEGIN
          BidTabulation."Document Status":=BidTabulation."Document Status"::Cancelled;
          BidTabulation.MODIFY(TRUE)
          END;



        IFS."Document Status":=IFS."Document Status"::Cancelled;
        IFS.MODIFY(TRUE);
        MESSAGE('Invitation for Prequalification %1 has been closed successfuly',IFS.Code);
    end;

    procedure FnSendSecretCodeOnIFSCancellation(IFS: Record "Standard Purchase Code"; User1: Code[50])
    var
        SupplierReq: Record Contact;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Procurement Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
        CompanyDetails: Text[250];
        SupplierDetails: Text[1000];
        SenderMessage: Text[1000];
        ProcNote: Text[1000];
        LoginDetails: Text[1000];
        PortalUser: Record "Dynasoft Portal User";
        Password: Text[50];
        ActivationDetails: Text[1000];
        RandomDigit: Text[50];
    begin
        ///Notifying Procurement Team on supplier Request


           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID",User1);
        IF UserSetup.FINDSET THEN
        RequesterEmail:=UserSetup."E-Mail";
        RequesterName:=UserSetup.UserName;

        Window.OPEN('Notifying the Sender...');

        WindowisOpen := TRUE;

        RandomDigit := CREATEGUID;
        RandomDigit := DELCHR(RandomDigit,'=','{}-01');
        RandomDigit := COPYSTR(RandomDigit,1,8);

        Counter:=Counter+1;

          Password:=RandomDigit;

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Default Proc Email Contact" = '' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
          CustEmail:=PPayableSetup."Default Proc Email Contact";

        CompanyDetails:='Procurement Officer,'+'<BR></BR>'+CompInfo.Name+'<BR></BR>'+CompInfo.Address+'<BR></BR>'+CompInfo."Address 2"+'<BR></BR>'+CompInfo.City;
        SenderMessage:='<BR>Please find below system Generated Cancellation Secret code to be used in cancellation Process:</BR>'+'<BR></BR>';
        LoginDetails:='Password:'+Password;
        ActivationDetails:='<BR>Please fill the Secret Code on the IFS to be able to proceed :</BR>';

        IF CustEmail='' THEN
         EXIT;

        //MESSAGE:='This is to notify you that there has been a request for Registration ' +  SupplierRequest."No." + ' From Supplier'+ SupplierRequest.Name;
        emailhdr:='IFS Cancellation Activation (IFS No:'+IFS.Code+')';

        cu400.Create(CustEmail, emailhdr, CompanyDetails+'<BR></BR>'+SenderMessage+SupplierDetails+LoginDetails+ActivationDetails, TRUE);

        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, RequesterEmail);

        cu400.AppendToBody(ProcNote);


        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;

         SLEEP(1000);
         Window.CLOSE;
         IFS."Sent Cancellation Secret Code":=Password;
         IFS.MODIFY(TRUE);
    end;

    procedure SuggestTenderSourceDoc(IFS: Record "Standard Purchase Code")
    var
        ProcSetup: Record "Procurement Setup";
        IFSTenderDOc: Record "IFS Tender Document Source";
        TenderDoc: Record "Tender Document Source";
    begin
        ProcSetup.GET;
              IFSTenderDOc.RESET;
              IFSTenderDOc.SETRANGE("Document No.",IFS.Code);
              IF IFSTenderDOc.FINDSET THEN BEGIN
                IFSTenderDOc.DELETEALL;
                END;
            TenderDoc.RESET;
            IF TenderDoc.FINDSET THEN BEGIN
              REPEAT
              IFSTenderDOc.INIT;
              IFSTenderDOc."Document No.":=IFS.Code;
              IFSTenderDOc."Tender Source ID":=TenderDoc.Code;
              IFSTenderDOc.Description:=TenderDoc.Description;
              IFSTenderDOc."Url Link":=TenderDoc."Url Link";
              IFSTenderDOc.VALIDATE("Bid Charge Code",TenderDoc."Default IFS Bid Charge Code");
              IFSTenderDOc.INSERT(TRUE);


                //MESSAGE('TENDER DOC %1',TenderDoc.Code);
                UNTIL TenderDoc.NEXT=0;
        END;
    end;

    procedure SuggestPrequalifiedSuppliers(IFS: Record "Standard Purchase Code")
    var
        ProcSetup: Record "Procurement Setup";
        IFSPurchaseline: Record "Standard Vendor Purchase Code";
        VendorPreqEntry: Record "Vendor Prequalification Entry";
    begin
        ProcSetup.GET;

            IFSPurchaseline.RESET;
            IFSPurchaseline.SETRANGE(Code,IFS.Code);
            IF NOT IFSPurchaseline.FINDSET THEN BEGIN
              VendorPreqEntry.RESET;
              VendorPreqEntry.SETRANGE("Procurement Category Code",IFS."Procurement Category ID");
              VendorPreqEntry.SETRANGE(Blocked,FALSE);
              IF VendorPreqEntry.FINDSET THEN BEGIN
                REPEAT
                  IFSPurchaseline.INIT;
                  IFSPurchaseline.VALIDATE("Vendor No.",VendorPreqEntry."Vendor No.");
                  IFSPurchaseline.VALIDATE(Code,IFS.Code);
                  IFSPurchaseline.VALIDATE(Description,VendorPreqEntry.Description);
                  IFSPurchaseline.VALIDATE("IFS Code",IFS.Code);
                  IFSPurchaseline.INSERT(TRUE);
                  UNTIL VendorPreqEntry.NEXT=0;
                END;
              END;
    end;

    procedure FnSendRFQInvitation(IFS: Record "Standard Purchase Code")
    var
        SupplierReq: Record Contact;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Procurement Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
        CompanyDetails: Text[250];
        SupplierDetails: Text[1000];
        SenderMessage: Text[1000];
        ProcNote: Text[1000];
        LoginDetails: Text[1000];
        PortalUser: Record "Dynasoft Portal User";
        Password: Text[50];
        ActivationDetails: Text[1000];
        RFQReqVendors: Record "Standard Vendor Purchase Code";
    begin
        ///Notifying Procurement Team on supplier Request


           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;

        RFQReqVendors.RESET;
        RFQReqVendors.SETRANGE(Code,IFS.Code);
        IF RFQReqVendors.FINDSET THEN BEGIN
          REPEAT
        RFQReqVendors.TESTFIELD("Primary Email");
        RequesterEmail:=RFQReqVendors."Primary Email";
        RequesterName:=RFQReqVendors."Vendor Name";

        Window.OPEN('Notifying the Sender...');

        WindowisOpen := TRUE;


        Counter:=Counter+1;

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Default Proc Email Contact" = '' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
          CustEmail:=PPayableSetup."Default Proc Email Contact";

        CompanyDetails:='To: '+ RequesterName;
        SenderMessage:='<BR>You are hereby invited to submit your Bid Response for the Request for Qoutation:'+IFS.Code+' That is summarized as followes:</BR>';
        SupplierDetails:='<BR>RFQ Invitation Notice NO:'+IFS.Code+'</BR>'+'<BR> Description:'+IFS.Description+'</BR>'+
        '<BR>Submission Due Date:'+FORMAT(IFS."Submission End Date")+'</BR>'+
        '<BR>Submission Due Time:'+FORMAT(IFS."Submission End Time")+'</BR>'+
        '<BR>Procuring Entity Name:'+IFS."Procuring Entity Name/Contact"+'</BR>';
        LoginDetails:='To respond to this invitation Notice, Kindly go to eprocurement Portal under Login and view Notice page. You shall be redirected to RFQ Response Section';


        ProcNote:='<BR> If you require any assistance, please contact our Procurement team by Phone '+ HRSetup."Phone No."+' or vendor support team via Email: '+PPayableSetup."Default Proc Email Contact";

        IF CustEmail='' THEN
         EXIT;

        //MESSAGE:='This is to notify you that there has been a request for Registration ' +  SupplierRequest."No." + ' From Supplier'+ SupplierRequest.Name;
        emailhdr:='Invitation Notice for Request for Quotation(RFQ) Reference No: ('+IFS.Code+')';

        cu400.Create(CustEmail, emailhdr, CompanyDetails+'<BR></BR>'+SenderMessage+SupplierDetails+LoginDetails+ActivationDetails, TRUE);

        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, RequesterEmail);

        cu400.AppendToBody(ProcNote);


        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;
        RFQReqVendors."Invitation Email Sent":=TRUE;
        RFQReqVendors."Date/Time Notified":=CURRENTDATETIME;
        RFQReqVendors.MODIFY(TRUE);


         SLEEP(1000);
         Window.CLOSE;

        UNTIL RFQReqVendors.NEXT=0;
        END;
    end;

    procedure FnSendTenderCommitteNotification(IFSTenderCommitte: Record "IFS Tender Committee")
    var
        SupplierReq: Record Contact;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Procurement Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
        CompanyDetails: Text[250];
        SupplierDetails: Text[1000];
        SenderMessage: Text[1000];
        ProcNote: Text[1000];
        LoginDetails: Text[1000];
        PortalUser: Record "Dynasoft Portal User";
        Password: Text[50];
        ActivationDetails: Text[1000];
        IFSCommitteMembers: Record "IFS Tender Committee Member";
        IFS: Record "Standard Purchase Code";
        CommitteType: Record "Procurement Committee Types";
    begin
        ///Notifying Procurement Team on supplier Request


           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;

        IFSCommitteMembers.RESET;
        IFSCommitteMembers.SETRANGE("Document No.",IFSTenderCommitte."Document No.");
        IF IFSCommitteMembers.FINDSET THEN BEGIN
          REPEAT
        IFSCommitteMembers.TESTFIELD("Member Email");
        RequesterEmail:=IFSCommitteMembers."Member Email";
        RequesterName:=IFSCommitteMembers."Member No.";

        Window.OPEN('Notifying the Sender...');

        WindowisOpen := TRUE;


        Counter:=Counter+1;

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Default Proc Email Contact" = '' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
          CustEmail:=PPayableSetup."Default Proc Email Contact";

        CompanyDetails:='Dear,  '+ RequesterName;
        SenderMessage:='<BR>You have been appointed to serve in the Tender/Procurement Committee No:'+IFSTenderCommitte."Document No."+'</BR>';
        SupplierDetails:='<BR>Appointment Reference No:'+IFSTenderCommitte."Document No."+'</BR>'+'<BR> Committee Type:'+IFSTenderCommitte."Committee Type"+'</BR>'+
        '<BR>Membership Role:'+FORMAT(IFSCommitteMembers.Role)+'</BR>'+
        '<BR>Appointment Effective Date:'+FORMAT(IFSTenderCommitte."Appointment Effective Date")+'</BR>'+
        '<BR>Invitation For Supply No:'+IFSTenderCommitte."IFS Code"+'</BR>'+
        '<BR>Tender Name:'+IFSTenderCommitte."Tender Name"+'</BR>'+
        '<BR>Appointing Authority:'+IFSTenderCommitte."Appointing Authority"+'</BR>';
        LoginDetails:='Attached herein, please find an e-copy of your appointment letter';


        ProcNote:='<BR> If you require any assistance, please contact our Procurement team by Phone '+ HRSetup."Phone No."+' or vendor support team via Email: '+PPayableSetup."Default Proc Email Contact";

        FileDirectory :=  'C:\DOCS\';
        FileName := 'AppointmentLetter_'+IFSTenderCommitte."Document No."+'.pdf';
         REPORT.SAVEASPDF(70048,FileDirectory+FileName,IFSCommitteMembers);



        IF CustEmail='' THEN
         EXIT;

        //MESSAGE:='This is to notify you that there has been a request for Registration ' +  SupplierRequest."No." + ' From Supplier'+ SupplierRequest.Name;
        emailhdr:='Tender/Procurement Committee appointment (Reference No: '+IFSTenderCommitte."Document No."+')';

        cu400.Create(CustEmail, emailhdr, CompanyDetails+'<BR></BR>'+SenderMessage+SupplierDetails+LoginDetails+ActivationDetails, TRUE);

        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, RequesterEmail);
        EmailHelper.AddFileAttachment(cu400, FileDirectory+FileName, FileName);

        cu400.AppendToBody(ProcNote);


        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;

        IFSCommitteMembers."Notified on Email":=TRUE;
        IFSCommitteMembers."Date/Time Notified":=CURRENTDATETIME;
        IFSCommitteMembers.MODIFY(TRUE);


         SLEEP(1000);
         Window.CLOSE;

        UNTIL IFSCommitteMembers.NEXT=0;
        END;


        //update IFS
        IFS.RESET;
        IFS.SETRANGE(Code,IFSTenderCommitte."IFS Code");
        IF IFS.FINDSET THEN BEGIN
          CommitteType.RESET;
          CommitteType.SETRANGE("Committee Type",IFSTenderCommitte."Committee Type");
          IF CommitteType.FINDSET THEN BEGIN
            IF CommitteType."Mandate Type"=CommitteType."Mandate Type"::"Tender Evaluation" THEN
              IFS."Bid Evaluation Committe":=IFSTenderCommitte."Document No."
            ELSE IF CommitteType."Mandate Type"=CommitteType."Mandate Type"::"Tender Opening" THEN
              IFS."Bid Opening Committe":=IFSTenderCommitte."Document No.";
            IFS.MODIFY(TRUE);
            END;

          END;
    end;

    procedure SuggestBidScoreGuide(SupplierRatingTemp: Record "Bid Scoring Template")
    var
        EvaluationCriteria: Record "Bid Score Requirement";
        ScoreGuide: Record "Bid Score Guide";
        i: Integer;
        entryno: Integer;
    begin
        IF SupplierRatingTemp.Released=TRUE THEN
          ERROR('The Supplier Rating Template is already Released, it cannot be modified unless Reopened');

        //Suggest every evaluation critera with associated score guide entries



        EvaluationCriteria.RESET;
        EvaluationCriteria.SETRANGE("Template ID",SupplierRatingTemp.Code);
        IF EvaluationCriteria.FINDSET THEN BEGIN
          REPEAT
          ScoreGuide.RESET;
          ScoreGuide.SETRANGE("Template ID",EvaluationCriteria."Template ID");
          ScoreGuide.SETRANGE("Criteria Group ID",EvaluationCriteria."Criteria Group ID");
          ScoreGuide.SETRANGE("Requirement ID",EvaluationCriteria."Requirement ID");
          IF NOT ScoreGuide.FINDSET THEN BEGIN

            IF EvaluationCriteria."Rating Type"=EvaluationCriteria."Rating Type"::"Yes/No" THEN BEGIN
              i:=1;
              REPEAT
                ScoreGuide.RESET;
                IF ScoreGuide.FINDLAST THEN
                  entryno:=ScoreGuide."Entry No";
              ScoreGuide.INIT;
              ScoreGuide."Template ID":=SupplierRatingTemp.Code;
              ScoreGuide."Criteria Group ID":=EvaluationCriteria."Criteria Group ID";
              ScoreGuide."Requirement ID":=EvaluationCriteria."Requirement ID";
              ScoreGuide."Rating Type":=ScoreGuide."Rating Type"::"Yes/No";
              ScoreGuide."Entry No":=entryno+1;
              ScoreGuide."Min Bid Value":=0;
              ScoreGuide."Min Date Value":=0D;
              ScoreGuide."Max Bid Value":=0;
              ScoreGuide."Max Date Value":=0D;
              IF i=1 THEN BEGIN
              ScoreGuide."Response Value":=SupplierRatingTemp."YES Bid Rating Response Value";
              ScoreGuide."Score %":=SupplierRatingTemp."Default YES Bid Rating Score %";
              END ELSE BEGIN
              ScoreGuide."Response Value":=SupplierRatingTemp."NO Bid Rating Response Value";
              ScoreGuide."Score %":=SupplierRatingTemp."Default NO Bid Rating Score %";
                END;
              i+=1;
              ScoreGuide.INSERT(TRUE);
              UNTIL i=3;
              END;
              IF EvaluationCriteria."Rating Type"=EvaluationCriteria."Rating Type"::Number THEN BEGIN
                IF EvaluationCriteria."Desired Perfomance Direction"=EvaluationCriteria."Desired Perfomance Direction"::"Increasing KPI" THEN BEGIN
                  i:=1;
              REPEAT
                ScoreGuide.RESET;
                IF ScoreGuide.FINDLAST THEN
                  entryno:=ScoreGuide."Entry No";
              ScoreGuide.INIT;
              ScoreGuide."Template ID":=SupplierRatingTemp.Code;
              ScoreGuide."Criteria Group ID":=EvaluationCriteria."Criteria Group ID";
              ScoreGuide."Requirement ID":=EvaluationCriteria."Requirement ID";
              ScoreGuide."Entry No":=entryno+1;
              ScoreGuide."Rating Type":=ScoreGuide."Rating Type"::Number;
              IF i=1 THEN BEGIN
              ScoreGuide."Min Bid Value":=0;
              ScoreGuide."Min Date Value":=0D;
              ScoreGuide."Max Bid Value":=EvaluationCriteria."Target Qty"-1;
              ScoreGuide."Max Date Value":=0D;
              //ScoreGuide."Response Value":=SupplierRatingTemp."YES Bid Rating Response Value";
              ScoreGuide."Score %":=0;
              END ELSE BEGIN
              ScoreGuide."Min Bid Value":=EvaluationCriteria."Target Qty";
              ScoreGuide."Min Date Value":=0D;
              ScoreGuide."Max Bid Value":=SupplierRatingTemp."Max Bid Value Limit";
              ScoreGuide."Max Date Value":=0D;
             // ScoreGuide."Response Value":=SupplierRatingTemp."NO Bid Rating Response Value";
              ScoreGuide."Score %":=100;
                END;
              i+=1;
              ScoreGuide.INSERT(TRUE);
              UNTIL i=3;
                  END;
            IF EvaluationCriteria."Target Qty"<>0 THEN BEGIN
            IF EvaluationCriteria."Desired Perfomance Direction"=EvaluationCriteria."Desired Perfomance Direction"::"Decreasing KPI" THEN BEGIN
                  i:=1;
              REPEAT
                ScoreGuide.RESET;
                 IF ScoreGuide.FINDLAST THEN
                  entryno:=ScoreGuide."Entry No";
              ScoreGuide.INIT;
              ScoreGuide."Template ID":=SupplierRatingTemp.Code;
              ScoreGuide."Criteria Group ID":=EvaluationCriteria."Criteria Group ID";
              ScoreGuide."Requirement ID":=EvaluationCriteria."Requirement ID";
              ScoreGuide."Entry No":=entryno+1;
              ScoreGuide."Rating Type":=ScoreGuide."Rating Type"::Number;
              IF i=1 THEN BEGIN
              ScoreGuide."Min Bid Value":=0;
              ScoreGuide."Min Date Value":=0D;
              ScoreGuide."Max Bid Value":=EvaluationCriteria."Target Qty"-1;
              ScoreGuide."Max Date Value":=0D;
              //ScoreGuide."Response Value":=SupplierRatingTemp."YES Bid Rating Response Value";
              ScoreGuide."Score %":=100;
              END ELSE BEGIN
              ScoreGuide."Min Bid Value":=EvaluationCriteria."Target Qty";
              ScoreGuide."Min Date Value":=0D;
              ScoreGuide."Max Bid Value":=SupplierRatingTemp."Max Bid Value Limit";
              ScoreGuide."Max Date Value":=0D;
              //ScoreGuide."Response Value":=SupplierRatingTemp."NO Bid Rating Response Value";
              ScoreGuide."Score %":=0;
                END;
              i+=1;
              ScoreGuide.INSERT;
              UNTIL i=3;
                  END;
                  END ELSE BEGIN
              IF EvaluationCriteria."Desired Perfomance Direction"=EvaluationCriteria."Desired Perfomance Direction"::"Decreasing KPI" THEN BEGIN
                  i:=1;
              REPEAT
                ScoreGuide.RESET;
                IF ScoreGuide.FINDLAST THEN
                  entryno:=ScoreGuide."Entry No";
              ScoreGuide.INIT;
              ScoreGuide."Template ID":=SupplierRatingTemp.Code;
              ScoreGuide."Criteria Group ID":=EvaluationCriteria."Criteria Group ID";
              ScoreGuide."Requirement ID":=EvaluationCriteria."Requirement ID";
              ScoreGuide."Entry No":=entryno+1;
              ScoreGuide."Rating Type":=ScoreGuide."Rating Type"::Number;
              IF i=1 THEN BEGIN
              ScoreGuide."Min Bid Value":=0;
              ScoreGuide."Min Date Value":=0D;
              ScoreGuide."Max Bid Value":=EvaluationCriteria."Target Qty"-1;
              ScoreGuide."Max Date Value":=0D;
              //ScoreGuide."Response Value":=SupplierRatingTemp."YES Bid Rating Response Value";
              ScoreGuide."Score %":=100;
              END ELSE BEGIN
              ScoreGuide."Min Bid Value":=EvaluationCriteria."Target Qty"+1;
              ScoreGuide."Min Date Value":=0D;
              ScoreGuide."Max Bid Value":=SupplierRatingTemp."Max Bid Value Limit";
              ScoreGuide."Max Date Value":=0D;
              //ScoreGuide."Response Value":=SupplierRatingTemp."NO Bid Rating Response Value";
              ScoreGuide."Score %":=0;
                END;
              i+=1;
              ScoreGuide.INSERT(TRUE);
              UNTIL i=3;
                    END;
                    END;
              END;
              IF EvaluationCriteria."Rating Type"=EvaluationCriteria."Rating Type"::"Options Text" THEN BEGIN
                  i:=1;
              REPEAT
                ScoreGuide.RESET;
                 IF ScoreGuide.FINDLAST THEN
                  entryno:=ScoreGuide."Entry No";
              ScoreGuide.INIT;
              ScoreGuide."Template ID":=SupplierRatingTemp.Code;
              ScoreGuide."Criteria Group ID":=EvaluationCriteria."Criteria Group ID";
              ScoreGuide."Requirement ID":=EvaluationCriteria."Requirement ID";
               ScoreGuide."Entry No":=entryno+1;
               ScoreGuide."Rating Type":=ScoreGuide."Rating Type"::"Options Text";
              ScoreGuide."Min Bid Value":=0;
              ScoreGuide."Min Date Value":=0D;
              ScoreGuide."Max Bid Value":=0;
              ScoreGuide."Max Date Value":=0D;
              IF i=1 THEN BEGIN
              ScoreGuide."Response Value":='1-POOR';
              ScoreGuide."Score %":=SupplierRatingTemp."1-POOR Option Text Bid Score %";
              END ELSE IF i=2 THEN BEGIN
              ScoreGuide."Response Value":='2-FAIR';
              ScoreGuide."Score %":=SupplierRatingTemp."2-FAIR Option Text Bid Score %";
                END ELSE IF i=3 THEN BEGIN
              ScoreGuide."Response Value":='3-GOOD';
              ScoreGuide."Score %":=SupplierRatingTemp."3-GOOD Option Text Bid Score %";
                END ELSE IF i=4 THEN BEGIN
              ScoreGuide."Response Value":='4-VERY GOOD';
              ScoreGuide."Score %":=SupplierRatingTemp."4-VERY GOOD  Text Bid Score %";
                END ELSE IF i=5 THEN BEGIN
              ScoreGuide."Response Value":='5-EXCELLENT';
              ScoreGuide."Score %":=SupplierRatingTemp."5-EXCELLENT Text Bid Score %";
                END;
              i+=1;
              ScoreGuide.INSERT(TRUE);
              UNTIL i=6;
              END;
          END;
          UNTIL EvaluationCriteria.NEXT=0;
        END;



        MESSAGE('Supplier Score Guide has been Suggested successfuly');
    end;

    procedure FnNotifyPrebidAttendees(PreBid: Record "IFS Prebid Register")
    var
        SupplierReq: Record Contact;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Procurement Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
        CompanyDetails: Text[250];
        SupplierDetails: Text[1000];
        SenderMessage: Text[1000];
        ProcNote: Text[1000];
        LoginDetails: Text[1000];
        PortalUser: Record "Dynasoft Portal User";
        Password: Text[50];
        ActivationDetails: Text[1000];
        IFSPrebidAttendees: Record "IFS Prebid Bidder Attendance";
    begin
        ///Notifying Procurement Team on supplier Request


           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;

        IFSPrebidAttendees.RESET;
        IFSPrebidAttendees.SETRANGE("Prebid Register ID",PreBid.Code);
        IF IFSPrebidAttendees.FINDSET THEN BEGIN
          REPEAT
        IFSPrebidAttendees.TESTFIELD("Representative Email");
        RequesterEmail:=IFSPrebidAttendees."Representative Email";
        RequesterName:=IFSPrebidAttendees."Representative Name";

        Window.OPEN('Notifying the Sender...');

        WindowisOpen := TRUE;


        Counter:=Counter+1;

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Default Proc Email Contact" = '' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
          CustEmail:=PPayableSetup."Default Proc Email Contact";

        CompanyDetails:='Dear,  '+ RequesterName + '<BR>'+ IFSPrebidAttendees."Bidder No";
        SenderMessage:='<BR>Thank You for participating in the prebid meeting (Meeting Reference No:'+PreBid.Code+') held on '+FORMAT(PreBid."Pre-bid Visit Date")+
        'as summarized below: </BR>';
        SupplierDetails:='<BR>Tender invitation Notice No:'+PreBid."IFS Code"+'</BR>'+'<BR> Tender Reference No:'+PreBid."Tender External Document No"+'</BR>'+
        '<BR>Tender Name:'+PreBid."Tender Description"+'</BR>'+
        '<BR>Prebid meeting Time and Venue:'+FORMAT(PreBid."Pre-bid Visit Start Time")+' To '+FORMAT(PreBid."Pre-bid Visit Start Time")+' ,'+PreBid."Prebid Meeting Venue"+ '</BR>';
        LoginDetails:='Attached herein, please find summarized minutes of the Prebid meeting';


        ProcNote:='<BR> If you require any assistance, please contact our Procurement team by Phone '+ HRSetup."Phone No."+' or vendor support team via Email: '+PPayableSetup."Default Proc Email Contact";

        IF CustEmail='' THEN
         EXIT;

        //MESSAGE:='This is to notify you that there has been a request for Registration ' +  SupplierRequest."No." + ' From Supplier'+ SupplierRequest.Name;
        emailhdr:='Minutes of Prebid meeting (Reference No: '+PreBid.Code+')';

        cu400.Create(RequesterEmail, emailhdr, CompanyDetails+'<BR></BR>'+SenderMessage+SupplierDetails+LoginDetails+ActivationDetails, TRUE);

        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, CustEmail);

        cu400.AppendToBody(ProcNote);


        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;


        IFSPrebidAttendees."Notified on Email":=TRUE;
        IFSPrebidAttendees."Date/Time Notified":=CURRENTDATETIME;
        IFSPrebidAttendees.MODIFY(TRUE);


         SLEEP(1000);
         Window.CLOSE;

        UNTIL IFSPrebidAttendees.NEXT=0;
        END;
    end;

    procedure suggestIntentionToBidVends(TenderAddendum: Record "Tender Addendum Notice")
    var
        TenderAddedumBidders: Record "Tender Addendum Bidder";
        IntentionToBid: Record "Standard Vendor Purchase Code";
        Bids: Record "Purchase Header";
    begin

        TenderAddedumBidders.RESET;
        TenderAddedumBidders.SETRANGE("Addendum Notice No.",TenderAddendum."Addendum Notice No.");
        IF NOT TenderAddedumBidders.FINDSET THEN BEGIN
          IntentionToBid.RESET;
          IntentionToBid.SETRANGE(Code,TenderAddendum."Invitation Notice No.");
          IF IntentionToBid.FINDSET THEN BEGIN
            REPEAT
              TenderAddedumBidders.INIT;
              TenderAddedumBidders."Addendum Notice No.":=TenderAddendum."Addendum Notice No.";
              TenderAddedumBidders."Vendor No.":=IntentionToBid."Vendor No.";
              TenderAddedumBidders."IFS No.":=IntentionToBid.Code;
              TenderAddedumBidders."Vendor Name":=IntentionToBid."Vendor Name";
              TenderAddedumBidders."Primary Email":=IntentionToBid."Primary Email";
              TenderAddedumBidders.INSERT(TRUE);
              UNTIL IntentionToBid.NEXT=0;
              MESSAGE('Suggested successfuly');
            END ELSE BEGIN
              Bids.RESET;
              Bids.SETRANGE("Invitation For Supply No",TenderAddendum."Invitation Notice No.");
              IF Bids.FINDSET THEN BEGIN
                REPEAT
              TenderAddedumBidders.INIT;
              TenderAddedumBidders."Addendum Notice No.":=TenderAddendum."Addendum Notice No.";
              TenderAddedumBidders."Vendor No.":=Bids."Buy-from Vendor No.";
              TenderAddedumBidders."IFS No.":=Bids."IFS Code";
              TenderAddedumBidders."Vendor Name":=Bids."Buy-from Vendor Name";
              //TenderAddedumBidders."Primary Email":=Bids.;
              TenderAddedumBidders.INSERT(TRUE);
                UNTIL Bids.NEXT=0;
                END;
              END;
          END;
    end;

    procedure SendAddendumNotice(Tenderaddendum: Record "Tender Addendum Notice")
    var
        SupplierReq: Record Contact;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Procurement Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
        CompanyDetails: Text[250];
        SupplierDetails: Text[1000];
        SenderMessage: Text[1000];
        ProcNote: Text[1000];
        LoginDetails: Text[1000];
        PortalUser: Record "Dynasoft Portal User";
        Password: Text[50];
        ActivationDetails: Text[1000];
        TenderAddendumBidders: Record "Tender Addendum Bidder";
    begin
        ///Notifying Procurement Team on supplier Request


           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;

        TenderAddendumBidders.RESET;
        TenderAddendumBidders.SETRANGE("Addendum Notice No.",Tenderaddendum."Addendum Notice No.");
        IF TenderAddendumBidders.FINDSET THEN BEGIN
          REPEAT
        TenderAddendumBidders.TESTFIELD("Primary Email");
        RequesterEmail:=TenderAddendumBidders."Primary Email";
        RequesterName:=TenderAddendumBidders."Vendor Name";

        Window.OPEN('Notifying the Sender...');

        WindowisOpen := TRUE;


        Counter:=Counter+1;

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Default Proc Email Contact" = '' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
          CustEmail:=PPayableSetup."Default Proc Email Contact";

        CompanyDetails:='To:'+ RequesterName;
        SenderMessage:='<BR>Please note we have issued an Addendum Notice  (Reference No:'+Tenderaddendum."Addendum Notice No."+
        ' as summarized below: </BR>';
        SupplierDetails:='<BR>Tender invitation Notice No:'+Tenderaddendum."Invitation Notice No."+'</BR>'+'<BR> Tender Reference No:'+Tenderaddendum."Tender No"+'</BR>'+
        '<BR>Tender Name:'+Tenderaddendum.Description+'</BR>'+
        '<BR>Addendum Description:'+Tenderaddendum."Addendum Instructions"+ '</BR>';
        LoginDetails:='Please login to e-procurement portal to view the Addendum Notice Details';


        ProcNote:='<BR> If you require any assistance, please contact our Procurement team by Phone '+ HRSetup."Phone No."+' or vendor support team via Email: '+PPayableSetup."Default Proc Email Contact";

        IF CustEmail='' THEN
         EXIT;

        //MESSAGE:='This is to notify you that there has been a request for Registration ' +  SupplierRequest."No." + ' From Supplier'+ SupplierRequest.Name;
        emailhdr:='Tender Addendum Notice (Reference No: '+Tenderaddendum."Addendum Notice No."+')';

        cu400.Create(RequesterEmail, emailhdr, CompanyDetails+'<BR></BR>'+SenderMessage+SupplierDetails+LoginDetails+ActivationDetails, TRUE);

        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, CustEmail);

        cu400.AppendToBody(ProcNote);


        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;


        TenderAddendumBidders."Addendum e-Notice Sent":=TRUE;
        TenderAddendumBidders."e-Notice Sent Date/Time":=CURRENTDATETIME;
        TenderAddendumBidders.MODIFY(TRUE);


         SLEEP(1000);
         Window.CLOSE;

        UNTIL TenderAddendumBidders.NEXT=0;
        END;
    end;

    procedure UpdateBidResponse(Purch: Record "Purchase Header")
    var
        Vendor: Record Vendor;
        BidOwner: Record "Bid Business Owner";
        VendBusinessOwner: Record "Vendor Business Owner";
        BidPreferences: Record "Bid Preference & Reservation";
        VendSpecialGroup: Record "Vendor Special Group Entry";
        BidLitigation: Record "Bid Litigation History";
        VendLitigation: Record "Vendor Litigation History";
        BidPastExperience: Record "Bid Past Experience";
        VendPastExperience: Record "Vendor Past Experience";
        BidAuditedBal: Record "Bid Audited Balance Sheet";
        VendAuditedBal: Record "Vendor Audited Balance Sheet";
        BidIncomeStat: Record "Bid Audited Income Statement";
        VendIncomeStat: Record "Vendor Audited Income Statemen";
        BidVendBankAccount: Record "Bid Vendor Bank Account";
        VendBankAccount: Record "Vendor Bank Account";
        BidKeyStaff: Record "Bid Key Staff";
        VendKeyStaff: Record "Vendor Professional Staff";
        BidKeyStaffQual: Record "Bid Key Staff Qualification";
        VendKeyStaffQual: Record "Vendor Staff Qualification";
        BidStaffExperience: Record "Bid Key Staff Experience";
        VendStaffExperience: Record "Vendor Staff Experience";
    begin
        /*Vendor.RESET;
        Vendor.SETRANGE("No.",Purch."Vendor No.");
        IF Vendor.FINDSET THEN BEGIN
          //Purch.INIT;
          Purch."Building/House No":=Vendor."Building/House No";
          Purch."Plot No":=Vendor."Plot No";
          Purch.Street:=Vendor.Street;
          Purch."Nature of Business":=Vendor."Nature of Business";
          Purch."Current Trade Licence No":=Vendor."Current Trade Licence No";
          Purch."Trade Licence Expiry Date":=Vendor."Trade Licence Expiry Date";
          Purch."Max Value of Business":=Vendor."Max Value of Business";
          Purch."Preferred Bank Account Code":=Vendor."Preferred Bank Account Code";
          Purch."Business Type":=Vendor."Business Type";
          Purch."Nominal Capital LCY":=Vendor."Nominal Capital LCY";
          Purch."Issued Capital LCY":=Vendor."Issued Capital LCY";
          Purch.MODIFY(TRUE)
          END;*/

        //a)Owners/Directors
           BidOwner.RESET;
           BidOwner.SETRANGE(No,Purch."No.");
           IF NOT BidOwner.FINDSET THEN BEGIN
             VendBusinessOwner.RESET;
             VendBusinessOwner.SETRANGE("Vendor No.",Purch."Vendor No.");
             VendBusinessOwner.SETRANGE(Blocked,FALSE);
             IF VendBusinessOwner.FINDSET THEN BEGIN
               REPEAT
                 BidOwner.INIT;
                 BidOwner."Document Type":=Purch."Document Type";
                 BidOwner.No:=Purch."No.";
                 BidOwner."Vendor No.":=Purch."Vendor No.";
                 BidOwner."Entry No.":=VendBusinessOwner."Entry No.";
                 BidOwner.Name:=VendBusinessOwner.Name;
                 BidOwner.Address:=VendBusinessOwner.Address;
                 BidOwner."Post Code":=VendBusinessOwner."Post Code";
                 BidOwner."Address 2":=VendBusinessOwner."Address 2";
                 BidOwner.City:=VendBusinessOwner.City;
                 BidOwner."Phone No.":=VendBusinessOwner."Phone No.";
                 BidOwner."Nationality ID":=VendBusinessOwner."Nationality ID";
                 BidOwner."Citizenship Type":=VendBusinessOwner."Citizenship Type";
                 BidOwner."ID/Passport No.":=VendBusinessOwner."ID/Passport No.";
                 BidOwner."Entity Ownership %":=VendBusinessOwner."Entity Ownership %";
                 BidOwner."Share Types":=VendBusinessOwner."Share Types";
                 BidOwner."No. of Shares":=VendBusinessOwner."No. of Shares";
                 BidOwner."Nominal Value/Share":=VendBusinessOwner."Nominal Value/Share";
                 BidOwner."Total Nominal Value":=VendBusinessOwner."Total Nominal Value";
                 BidOwner."Ownership Effective Date":=VendBusinessOwner."Ownership Effective Date";
                 BidOwner.Blocked:=VendBusinessOwner.Blocked;
                 BidOwner.INSERT(TRUE);
                 UNTIL VendBusinessOwner.NEXT=0;
               END;

             END;
        //b)Preference and Reservations

            BidPreferences.RESET;
            BidPreferences.SETRANGE("Document No.",Purch."No.");
           IF NOT BidPreferences.FINDSET THEN BEGIN
             VendSpecialGroup.RESET;
             VendSpecialGroup.SETRANGE("Vendor No",Purch."Vendor No.");
             VendSpecialGroup.SETRANGE(Blocked,FALSE);
             IF VendSpecialGroup.FINDSET THEN BEGIN
               REPEAT
                 BidPreferences.INIT;
                 BidPreferences."Document Type":=Purch."Document Type";
                 BidPreferences."Document No.":=Purch."No.";
                 BidPreferences."Vendor No.":=Purch."Vendor No.";
                 BidPreferences."AGPO Certificate No":=VendSpecialGroup."Certifcate No";
                 BidPreferences."Registered Special Group":=VendSpecialGroup."Registered Special Group";
                 BidPreferences."Products/Service Category":=VendSpecialGroup."Products/Service Category";
                 BidPreferences."Certificate Effective Date":=VendSpecialGroup."Effective Date";
                 BidPreferences."Certificate Expiry Date":=VendSpecialGroup."Certificate Expiry Date";
                 BidPreferences."Certifying Agency":=VendSpecialGroup."Certifying Agency";
                 BidPreferences.INSERT(TRUE);
                 UNTIL VendSpecialGroup.NEXT=0;
            END;
            END;

        //c)Litigation History

           BidLitigation.RESET;
           BidLitigation.SETRANGE("No.",Purch."No.");
           IF NOT BidLitigation.FINDSET THEN BEGIN
             VendLitigation.RESET;
             VendLitigation.SETRANGE("Vendor No.",Purch."Vendor No.");
             IF VendLitigation.FINDSET THEN BEGIN
               REPEAT
                 BidLitigation.INIT;
                 BidLitigation."Document Type":=Purch."Document Type";
                 BidLitigation."No.":=Purch."No.";
                 BidLitigation."Vendor No.":=Purch."Vendor No.";
                 BidLitigation."Entry No.":=VendLitigation."Entry No.";
                 BidLitigation."Dispute Matter":=VendLitigation."Dispute Matter";
                 BidLitigation."Other Dispute Party":=VendLitigation."Other Dispute Party";
                 BidLitigation."Dispute Amount LCY":=VendLitigation."Dispute Amount LCY";
                 BidLitigation."Category of Matter":=VendLitigation."Category of Matter";
                 BidLitigation.Year:=VendLitigation.Year;
                 BidLitigation."Award Type":=VendLitigation."Award Type";
                 BidLitigation.INSERT(TRUE);
                 UNTIL VendLitigation.NEXT=0;
                 END;
              END;

        //d)Past Experience
            /*
            BidPastExperience.RESET;
            BidPastExperience.SETRANGE("No.",Purch."No.");
             IF NOT BidPastExperience.FINDSET THEN BEGIN
               VendPastExperience.RESET;
               VendPastExperience.SETRANGE("Vendor No.",Purch."Vendor No.");
               IF VendPastExperience.FINDSET THEN BEGIN
                 REPEAT
                   BidPastExperience.INIT;
                   BidPastExperience."Document Type":=Purch."Document Type";
                   BidPastExperience."No.":=Purch."No.";
                   BidPastExperience."Vendor No.":=Purch."Vendor No.";
                   BidPastExperience."Entry No.":=VendPastExperience."Entry No.";
                   BidPastExperience."Client Name":=VendPastExperience."Client Name";
                   BidPastExperience.Address:=VendPastExperience.Address;
                   BidPastExperience."Address 2":=VendPastExperience."Address 2";
                   BidPastExperience."Country/Region Code":=VendPastExperience."Country/Region Code";
                   BidPastExperience."E-Mail":=VendPastExperience."E-Mail";
                   BidPastExperience."Primary Contact Person":=VendPastExperience."Primary Contact Person";
                   BidPastExperience."Primary Contact Designation":=VendPastExperience."Primary Contact Designation";
                   BidPastExperience."Primary Contact Tel":=VendPastExperience."Primary Contact Tel";
                   BidPastExperience."Primary Contact Email":=VendPastExperience."Primary Contact Email";
                   BidPastExperience."Assignment/Project Name":=VendPastExperience."Assignment Name";
                   BidPastExperience."Project Scope Summary":=VendPastExperience."Project Scope Summary";
                   BidPastExperience."Delivery Location":=VendPastExperience."Delivery Location";
                   BidPastExperience."Contract Ref No":=VendPastExperience."Contract Ref No";
                   BidPastExperience."Assignment Start Date":=VendPastExperience."Assignment Start Date";
                   BidPastExperience."Assignment End Date":=VendPastExperience."Assignment End Date";
                   BidPastExperience."Assignment Value LCY":=VendPastExperience."Assignment Value LCY";
                   BidPastExperience."Assignment Status":=VendPastExperience."Assignment Status";
                   BidPastExperience.INSERT(TRUE);
                   UNTIL VendPastExperience.NEXT=0;
                 END;
              END;
              */
        //e)Audited Balance Sheet-

            BidAuditedBal.RESET;
            BidAuditedBal.SETRANGE("No.",Purch."No.");
             IF NOT BidAuditedBal.FINDSET THEN BEGIN
               VendAuditedBal.RESET;
               VendAuditedBal.SETRANGE("Vendor No.",Purch."Vendor No.");
               IF VendAuditedBal.FINDSET THEN BEGIN
                 REPEAT
                   BidAuditedBal.INIT;
                   BidAuditedBal."Document Type":=Purch."Document Type";
                   BidAuditedBal."No.":=Purch."No.";
                   BidAuditedBal."Vendor No.":=Purch."Vendor No.";
                   BidAuditedBal."Audit Year Code Reference":=VendAuditedBal."Audit Year Code Reference";
                   BidAuditedBal."Current Assets (LCY)":=VendAuditedBal."Current Assets (LCY)";
                   BidAuditedBal."Fixed Assets (LCY)":=VendAuditedBal."Fixed Assets (LCY)";
                   BidAuditedBal."Total Assets (LCY)":=VendAuditedBal."Total Assets (LCY)";
                   BidAuditedBal."Current Liabilities (LCY)":=VendAuditedBal."Current Liabilities (LCY)";
                   BidAuditedBal."Long-term Liabilities (LCY)":=VendAuditedBal."Long-term Liabilities (LCY)";
                   BidAuditedBal."Total Liabilities (LCY)":=VendAuditedBal."Total Liabilities (LCY)";
                   BidAuditedBal."Owners Equity (LCY)":=VendAuditedBal."Owners Equity (LCY)";
                   BidAuditedBal."Total Liabilities & Equity(LCY":=VendAuditedBal."Total Liabilities & Equity(LCY";
                   BidAuditedBal."Debt Ratio":=VendAuditedBal."Debt Ratio";
                   BidAuditedBal."Current Ratio":=VendAuditedBal."Current Ratio";
                   BidAuditedBal."Working Capital (LCY)":=VendAuditedBal."Working Capital (LCY)";
                   BidAuditedBal."Assets-To-Equity Ratio":=VendAuditedBal."Assets-To-Equity Ratio";
                   BidAuditedBal."Debt-To-Equity Ratio":=VendAuditedBal."Debt-To-Equity Ratio";
                   BidAuditedBal.INSERT(TRUE);
                   UNTIL VendAuditedBal.NEXT=0;

                 END;
              END;

        //f)Audited Income Statement-

              BidIncomeStat.RESET;
            BidIncomeStat.SETRANGE("No.",Purch."No.");
             IF NOT BidIncomeStat.FINDSET THEN BEGIN
               VendIncomeStat.RESET;
               VendIncomeStat.SETRANGE("Vendor No.",Purch."Vendor No.");
               IF VendIncomeStat.FINDSET THEN BEGIN
                 REPEAT
                   BidIncomeStat.INIT;
                   BidIncomeStat."Document Type":=Purch."Document Type";
                   BidIncomeStat."No.":=Purch."No.";
                   BidIncomeStat."Vendor No.":=Purch."Vendor No.";
                   BidIncomeStat."Audit Year Code Reference":=VendIncomeStat."Audit Year Code Reference";
                   BidIncomeStat."Total Revenue (LCY)":=VendIncomeStat."Total Revenue (LCY)";
                   BidIncomeStat."Total COGS (LCY)":=VendIncomeStat."Total COGS (LCY)";
                   BidIncomeStat."Gross Margin (LCY)":=VendIncomeStat."Gross Margin (LCY)";
                   BidIncomeStat."Total Operating Expenses (LCY)":=VendIncomeStat."Total Operating Expenses (LCY)";
                   BidIncomeStat."Operating Income/EBIT (LCY)":=VendIncomeStat."Operating Income/EBIT (LCY)";
                   BidIncomeStat."Other Non-operating Re/Exp LCY":=VendIncomeStat."Other Non-operating Re/Exp LCY";
                   BidIncomeStat."Interest Expense (LCY)":=VendIncomeStat."Interest Expense (LCY)";
                   BidIncomeStat."Income Before Taxes (LCY)":=VendIncomeStat."Income Before Taxes (LCY)";
                   BidIncomeStat."Income Tax Expense (LCY)":=VendIncomeStat."Income Tax Expense (LCY)";
                   BidIncomeStat."Net Income from Ops  (LCY)":=VendIncomeStat."Net Income from Ops  (LCY)";
                   BidIncomeStat."Below-the-line Items (LCY)":=VendIncomeStat."Below-the-line Items (LCY)";
                   BidIncomeStat."Net Income":=VendIncomeStat."Net Income";
                   BidIncomeStat.INSERT(TRUE);
                   UNTIL VendIncomeStat.NEXT=0;
                   END;
            END;

        //g)Vendor Bank Accounts

              BidVendBankAccount.RESET;
              BidVendBankAccount.SETRANGE("No.",Purch."No.");
               IF NOT BidVendBankAccount.FINDSET THEN BEGIN
                 VendBankAccount.RESET;
                 VendBankAccount.SETRANGE("Vendor No.",Purch."Vendor No.");
                 IF VendBankAccount.FINDSET THEN BEGIN
                   REPEAT
                     BidVendBankAccount.INIT;
                     BidVendBankAccount."Document Type":=Purch."Document Type";
                     BidVendBankAccount."No.":=Purch."No.";
                     BidVendBankAccount."Vendor No.":=Purch."Vendor No.";
                     BidVendBankAccount.Code:=VendBankAccount.Code;
                     BidVendBankAccount.Name:=VendBankAccount.Name;
                     BidVendBankAccount."Available Credit Line Valu":=VendBankAccount."Available Credit Line Valu";
                     BidVendBankAccount."Currency Code":=VendBankAccount."Currency Code";
                     BidVendBankAccount.Address:=VendBankAccount.Address;
                     BidVendBankAccount."Address 2":=VendBankAccount."Address 2";
                     BidVendBankAccount."Post Code":=VendBankAccount."Post Code";
                     BidVendBankAccount.City:=VendBankAccount.City;
                     BidVendBankAccount."Country/Region Code":=VendBankAccount."Country/Region Code";
                     BidVendBankAccount."Phone No.":=VendBankAccount."Phone No.";
                     BidVendBankAccount."Bank Account No.":=VendBankAccount."Bank Account No.";
                     BidVendBankAccount."Bank Branch No.":=VendBankAccount."Bank Branch No.";
                     BidVendBankAccount.Contact:=VendBankAccount.Contact;
                     BidVendBankAccount."Telex No.":=VendBankAccount."Telex No.";
                     BidVendBankAccount."Transit No.":=VendBankAccount."Transit No.";
                     BidVendBankAccount.County:=VendBankAccount.County;
                     BidVendBankAccount."Fax No.":=VendBankAccount."Fax No.";
                     BidVendBankAccount."Telex Answer Back":=VendBankAccount."Telex Answer Back";
                     BidVendBankAccount."Language Code":=VendBankAccount."Language Code";
                     BidVendBankAccount."E-Mail":=VendBankAccount."E-Mail";
                     BidVendBankAccount."Home Page":=VendBankAccount."Home Page";
                     BidVendBankAccount.IBAN:=VendBankAccount.IBAN;
                     BidVendBankAccount."SWIFT Code":=VendBankAccount."SWIFT Code";
                     BidVendBankAccount."Bank Clearing Code":=VendBankAccount."Bank Clearing Code";
                     BidVendBankAccount."Bank Clearing Standard":=VendBankAccount."Bank Clearing Standard";
                     BidVendBankAccount.INSERT(TRUE);

                     UNTIL VendBankAccount.NEXT=0;
                   END;

               END;

        //h)Key staff



                VendKeyStaff.RESET;
                VendKeyStaff.SETRANGE("Vendor No.",Purch."Vendor No.");
                IF VendKeyStaff.FINDSET THEN BEGIN
                  REPEAT
                    BidKeyStaff.INIT;
                    BidKeyStaff."Document Type":=Purch."Document Type";
                    BidKeyStaff."No.":=Purch."No.";
                    BidKeyStaff."Vendor No.":=Purch."Vendor No.";
                    BidKeyStaff."Staff No.":=VendKeyStaff."Staff Number";
                    BidKeyStaff."Staff Name":=VendKeyStaff."Staff Name";
                    BidKeyStaff."Years with Firm":=VendKeyStaff."Years With the Firm";
                    BidKeyStaff."Staff Category":=VendKeyStaff."Staff Category";
                    BidKeyStaff."Phone No.":=VendKeyStaff."Phone No.";
                    BidKeyStaff.Nationality:=VendKeyStaff.Nationality;
                    BidKeyStaff."E-Mail":=VendKeyStaff."E-Mail";
                    BidKeyStaff.INSERT(TRUE);
                    UNTIL VendKeyStaff.NEXT=0;
                  END;

        //i)Key Staff Qualifications-

                  VendKeyStaffQual.RESET;
                  VendKeyStaffQual.SETRANGE("Vendor No",Purch."No.");
                  IF VendKeyStaffQual.FINDSET THEN BEGIN
                    REPEAT
                      BidKeyStaffQual.INIT;
                      BidKeyStaffQual."Document Type":=Purch."Document Type";
                      BidKeyStaffQual."No.":=Purch."No.";
                      BidKeyStaffQual."Vendor No.":=Purch."Vendor No.";
                      BidKeyStaffQual."Staff No.":=VendKeyStaffQual."Staff Id";
                      BidKeyStaffQual."Entry No":=VendKeyStaffQual."Entry No";
                      BidKeyStaffQual."Qualification Category":=VendKeyStaffQual."Qualification Category";
                      BidKeyStaffQual."Qualification Name":=VendKeyStaffQual."Qualification Name";
                      BidKeyStaffQual.Institution:=VendKeyStaffQual.Institution;
                      BidKeyStaffQual."Start Year":=VendKeyStaffQual."Start Year";
                      BidKeyStaffQual."End Year":=VendKeyStaffQual."End Year";
                      BidKeyStaffQual."Outstanding Achievements":=VendKeyStaffQual."Outstanding Achievements";
                      BidKeyStaffQual.INSERT(TRUE);
                      UNTIL VendKeyStaffQual.NEXT=0;
                    END;

        //j)Key Staff Experience-



                  VendStaffExperience.RESET;
                  VendStaffExperience.SETRANGE("Vendor No",Purch."No.");
                  IF VendStaffExperience.FINDSET THEN BEGIN
                    REPEAT
                      BidStaffExperience.INIT;
                      BidStaffExperience."Document Type":=Purch."Document Type";
                      BidStaffExperience."No.":=Purch."No.";
                      BidStaffExperience."Vendor No.":=Purch."Vendor No.";
                      BidStaffExperience."Staff No.":=VendStaffExperience."Staff ID";
                      BidStaffExperience."Entry No":=VendStaffExperience."Entry No";
                      BidStaffExperience."Experience Category":=VendStaffExperience."Experience Category";
                      BidStaffExperience."Years of Experience":=VendStaffExperience."Years of Experience";
                      BidStaffExperience."Experience Summary":=VendStaffExperience."Experience Summary";
                      BidStaffExperience."Sample Assignments/Projects":=VendStaffExperience."Assignment Description";
                      BidStaffExperience."Experience From Year":=VendStaffExperience."Start Year";
                      BidStaffExperience."Experience To Year":=VendStaffExperience."End Year";
                      BidStaffExperience.INSERT(TRUE);

                      UNTIL VendStaffExperience.NEXT=0;
                    END;
    end;

    procedure UpdateBidResponseFromITT(Purch: Record "Purchase Header")
    var
        Vendor: Record Vendor;
        BidOwner: Record "Bid Business Owner";
        VendBusinessOwner: Record "Vendor Business Owner";
        BidPreferences: Record "Bid Preference & Reservation";
        VendSpecialGroup: Record "Vendor Special Group Entry";
        BidLitigation: Record "Bid Litigation History";
        VendLitigation: Record "Vendor Litigation History";
        BidPastExperience: Record "Bid Past Experience";
        VendPastExperience: Record "Vendor Past Experience";
        BidAuditedBal: Record "Bid Audited Balance Sheet";
        VendAuditedBal: Record "Vendor Audited Balance Sheet";
        BidIncomeStat: Record "Bid Audited Income Statement";
        VendIncomeStat: Record "Vendor Audited Income Statemen";
        BidVendBankAccount: Record "Bid Vendor Bank Account";
        VendBankAccount: Record "Vendor Bank Account";
        BidKeyStaff: Record "Bid Key Staff";
        VendKeyStaff: Record "Vendor Professional Staff";
        BidKeyStaffQual: Record "Bid Key Staff Qualification";
        VendKeyStaffQual: Record "Vendor Staff Qualification";
        BidStaffExperience: Record "Bid Key Staff Experience";
        VendStaffExperience: Record "Vendor Staff Experience";
        IFS: Record "Standard Purchase Code";
        IFSLines: Record "Standard Purchase Line";
        PurchLines: Record "Purchase Line";
        PurchHeader: Record "Purchase Header";
    begin
        /*PurchHeader.RESET;
        PurchHeader.SETRANGE("No.",Purch."No.");
        IF NOT PurchHeader.FINDSET THEN BEGIN


        IFS.RESET;
        IFS.SETRANGE(Code,Purch."Invitation For Supply No");
        IF IFS.FINDSET THEN BEGIN
         Purch.INIT;
         Purch."Document Type":=Purch."Document Type"::Quote;
         Purch."Invitation Notice Type":=IFS."Invitation Notice Type";
         Purch."Bid Envelope Type":=IFS."Bid Envelop Type";
         Purch."Tender Description":=IFS."Tender Summary";
         Purch."Responsibility Center":=IFS."Responsibility Center";
         Purch."Location Code":=IFS."Location Code";
         Purch."Language Code":=IFS."Language Code";
         Purch."Purchaser Code":=IFS."Purchaser Code";
         Purch."Currency Code":=IFS."Currency Code";
         //Purch.seal/Commended By Fred To enable testing
         Purch.INSERT(TRUE);
        END;
        END;
        IFSLines.RESET;
        IFSLines.SETRANGE("Standard Purchase Code",Purch."Invitation For Supply No");
        IF IFSLines.FINDSET THEN BEGIN
          REPEAT

          PurchLines.INIT;
          PurchLines."Document Type":=PurchLines."Document Type"::Quote;
          PurchLines."Document No.":=Purch."No.";
          PurchLines."Line No.":=IFSLines."Line No.";
          PurchLines."Buy-from Vendor No.":=Purch."Vendor No.";
          PurchLines.Type:=IFSLines.Type;
          PurchLines."No.":=IFSLines."No.";
          //PurchLines."Location Code":=IFSLines.
          //PurchLines."Posting Group":=IFSLines
          PurchLines.Description:=IFSLines.Description;
          PurchLines."Description 2":=IFSLines.Description;
          //PurchLines."Unit of Measure":=IFSLines."Unit of Measure Code";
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
          */
        //END;

        Vendor.RESET;
        Vendor.SETRANGE("No.",Purch."Vendor No.");
        IF Vendor.FINDSET THEN BEGIN
          //Purch.INIT;
          Purch."Building/House No":=Vendor."Building/House No";
          Purch."Plot No":=Vendor."Plot No";
          Purch.Street:=Vendor.Street;
          Purch."Nature of Business":=Vendor."Nature of Business";
          Purch."Current Trade Licence No":=Vendor."Current Trade Licence No";
          Purch."Trade Licence Expiry Date":=Vendor."Trade Licence Expiry Date";
          Purch."Max Value of Business":=Vendor."Max Value of Business";
          Purch."Preferred Bank Account Code":=Vendor."Preferred Bank Account Code";
          Purch."Business Type":=Vendor."Business Type";
          Purch."Nominal Capital LCY":=Vendor."Nominal Capital LCY";
          Purch."Issued Capital LCY":=Vendor."Issued Capital LCY";
          Purch.MODIFY(TRUE)
          END;

        //a)Owners/Directors
           BidOwner.RESET;
           BidOwner.SETRANGE(No,Purch."No.");
           IF NOT BidOwner.FINDSET THEN BEGIN
             VendBusinessOwner.RESET;
             VendBusinessOwner.SETRANGE("Vendor No.",Purch."Vendor No.");
             VendBusinessOwner.SETRANGE(Blocked,FALSE);
             IF VendBusinessOwner.FINDSET THEN BEGIN
               REPEAT
                 BidOwner.INIT;
                 BidOwner."Document Type":=Purch."Document Type";
                 BidOwner.No:=Purch."No.";
                 BidOwner."Vendor No.":=Purch."Vendor No.";
                 BidOwner."Entry No.":=VendBusinessOwner."Entry No.";
                 BidOwner.Name:=VendBusinessOwner.Name;
                 BidOwner.Address:=VendBusinessOwner.Address;
                 BidOwner."Post Code":=VendBusinessOwner."Post Code";
                 BidOwner."Address 2":=VendBusinessOwner."Address 2";
                 BidOwner.City:=VendBusinessOwner.City;
                 BidOwner."Phone No.":=VendBusinessOwner."Phone No.";
                 BidOwner."Nationality ID":=VendBusinessOwner."Nationality ID";
                 BidOwner."Citizenship Type":=VendBusinessOwner."Citizenship Type";
                 BidOwner."ID/Passport No.":=VendBusinessOwner."ID/Passport No.";
                 BidOwner."Entity Ownership %":=VendBusinessOwner."Entity Ownership %";
                 BidOwner."Share Types":=VendBusinessOwner."Share Types";
                 BidOwner."No. of Shares":=VendBusinessOwner."No. of Shares";
                 BidOwner."Nominal Value/Share":=VendBusinessOwner."Nominal Value/Share";
                 BidOwner."Total Nominal Value":=VendBusinessOwner."Total Nominal Value";
                 BidOwner."Ownership Effective Date":=VendBusinessOwner."Ownership Effective Date";
                 BidOwner.Blocked:=VendBusinessOwner.Blocked;
                 BidOwner.INSERT(TRUE);
                 UNTIL VendBusinessOwner.NEXT=0;
               END;

             END;
        //b)Preference and Reservations

            BidPreferences.RESET;
            BidPreferences.SETRANGE("Document No.",Purch."No.");
           IF NOT BidPreferences.FINDSET THEN BEGIN
             VendSpecialGroup.RESET;
             VendSpecialGroup.SETRANGE("Vendor No",Purch."Vendor No.");
             VendSpecialGroup.SETRANGE(Blocked,FALSE);
             IF VendSpecialGroup.FINDSET THEN BEGIN
               REPEAT
                 BidPreferences.INIT;
                 BidPreferences."Document Type":=Purch."Document Type";
                 BidPreferences."Document No.":=Purch."No.";
                 BidPreferences."Vendor No.":=Purch."Vendor No.";
                 BidPreferences."AGPO Certificate No":=VendSpecialGroup."Certifcate No";
                 BidPreferences."Registered Special Group":=VendSpecialGroup."Registered Special Group";
                 BidPreferences."Products/Service Category":=VendSpecialGroup."Products/Service Category";
                 BidPreferences."Certificate Effective Date":=VendSpecialGroup."Effective Date";
                 BidPreferences."Certificate Expiry Date":=VendSpecialGroup."Certificate Expiry Date";
                 BidPreferences."Certifying Agency":=VendSpecialGroup."Certifying Agency";
                 BidPreferences.INSERT(TRUE);
                 UNTIL VendSpecialGroup.NEXT=0;
            END;
            END;

        //c)Litigation History

           BidLitigation.RESET;
           BidLitigation.SETRANGE("No.",Purch."No.");
           IF NOT BidLitigation.FINDSET THEN BEGIN
             VendLitigation.RESET;
             VendLitigation.SETRANGE("Vendor No.",Purch."Vendor No.");
             IF VendLitigation.FINDSET THEN BEGIN
               REPEAT
                 BidLitigation.INIT;
                 BidLitigation."Document Type":=Purch."Document Type";
                 BidLitigation."No.":=Purch."No.";
                 BidLitigation."Vendor No.":=Purch."Vendor No.";
                 BidLitigation."Entry No.":=VendLitigation."Entry No.";
                 BidLitigation."Dispute Matter":=VendLitigation."Dispute Matter";
                 BidLitigation."Other Dispute Party":=VendLitigation."Other Dispute Party";
                 BidLitigation."Dispute Amount LCY":=VendLitigation."Dispute Amount LCY";
                 BidLitigation."Category of Matter":=VendLitigation."Category of Matter";
                 BidLitigation.Year:=VendLitigation.Year;
                 BidLitigation."Award Type":=VendLitigation."Award Type";
                 BidLitigation.INSERT(TRUE);
                 UNTIL VendLitigation.NEXT=0;
                 END;
              END;

        //d)Past Experience

            BidPastExperience.RESET;
            BidPastExperience.SETRANGE("No.",Purch."No.");
             IF NOT BidPastExperience.FINDSET THEN BEGIN
               VendPastExperience.RESET;
               VendPastExperience.SETRANGE("Vendor No.",Purch."Vendor No.");
               IF VendPastExperience.FINDSET THEN BEGIN
                 REPEAT
                   BidPastExperience.INIT;
                   BidPastExperience."Document Type":=Purch."Document Type";
                   BidPastExperience."No.":=Purch."No.";
                   BidPastExperience."Vendor No.":=Purch."Vendor No.";
                   BidPastExperience."Entry No.":=VendPastExperience."Entry No.";
                   BidPastExperience."Client Name":=VendPastExperience."Client Name";
                   BidPastExperience.Address:=VendPastExperience.Address;
                   BidPastExperience."Address 2":=VendPastExperience."Address 2";
                   BidPastExperience."Country/Region Code":=VendPastExperience."Country/Region Code";
                   BidPastExperience."E-Mail":=VendPastExperience."E-Mail";
                   BidPastExperience."Primary Contact Person":=VendPastExperience."Primary Contact Person";
                   BidPastExperience."Primary Contact Designation":=VendPastExperience."Primary Contact Designation";
                   BidPastExperience."Primary Contact Tel":=VendPastExperience."Primary Contact Tel";
                   BidPastExperience."Primary Contact Email":=VendPastExperience."Primary Contact Email";
                   BidPastExperience."Assignment/Project Name":=VendPastExperience."Assignment Name";
                   BidPastExperience."Project Scope Summary":=VendPastExperience."Project Scope Summary";
                   BidPastExperience."Delivery Location":=VendPastExperience."Delivery Location";
                   BidPastExperience."Contract Ref No":=VendPastExperience."Contract Ref No";
                   BidPastExperience."Assignment Start Date":=VendPastExperience."Assignment Start Date";
                   BidPastExperience."Assignment End Date":=VendPastExperience."Assignment End Date";
                   BidPastExperience."Assignment Value LCY":=VendPastExperience."Assignment Value LCY";
                   BidPastExperience."Assignment Status":=VendPastExperience."Assignment Status";
                   BidPastExperience.INSERT(TRUE);
                   UNTIL VendPastExperience.NEXT=0;
                 END;
              END;
        //e)Audited Balance Sheet-

            BidAuditedBal.RESET;
            BidAuditedBal.SETRANGE("No.",Purch."No.");
             IF NOT BidAuditedBal.FINDSET THEN BEGIN
               VendAuditedBal.RESET;
               VendAuditedBal.SETRANGE("Vendor No.",Purch."Vendor No.");
               IF VendAuditedBal.FINDSET THEN BEGIN
                 REPEAT
                   BidAuditedBal.INIT;
                   BidAuditedBal."Document Type":=Purch."Document Type";
                   BidAuditedBal."No.":=Purch."No.";
                   BidAuditedBal."Vendor No.":=Purch."Vendor No.";
                   BidAuditedBal."Audit Year Code Reference":=VendAuditedBal."Audit Year Code Reference";
                   BidAuditedBal."Current Assets (LCY)":=VendAuditedBal."Current Assets (LCY)";
                   BidAuditedBal."Fixed Assets (LCY)":=VendAuditedBal."Fixed Assets (LCY)";
                   BidAuditedBal."Total Assets (LCY)":=VendAuditedBal."Total Assets (LCY)";
                   BidAuditedBal."Current Liabilities (LCY)":=VendAuditedBal."Current Liabilities (LCY)";
                   BidAuditedBal."Long-term Liabilities (LCY)":=VendAuditedBal."Long-term Liabilities (LCY)";
                   BidAuditedBal."Total Liabilities (LCY)":=VendAuditedBal."Total Liabilities (LCY)";
                   BidAuditedBal."Owners Equity (LCY)":=VendAuditedBal."Owners Equity (LCY)";
                   BidAuditedBal."Total Liabilities & Equity(LCY":=VendAuditedBal."Total Liabilities & Equity(LCY";
                   BidAuditedBal."Debt Ratio":=VendAuditedBal."Debt Ratio";
                   BidAuditedBal."Current Ratio":=VendAuditedBal."Current Ratio";
                   BidAuditedBal."Working Capital (LCY)":=VendAuditedBal."Working Capital (LCY)";
                   BidAuditedBal."Assets-To-Equity Ratio":=VendAuditedBal."Assets-To-Equity Ratio";
                   BidAuditedBal."Debt-To-Equity Ratio":=VendAuditedBal."Debt-To-Equity Ratio";
                   BidAuditedBal.INSERT(TRUE);
                   UNTIL VendAuditedBal.NEXT=0;

                 END;
              END;

        //f)Audited Income Statement-

              BidIncomeStat.RESET;
            BidIncomeStat.SETRANGE("No.",Purch."No.");
             IF NOT BidIncomeStat.FINDSET THEN BEGIN
               VendIncomeStat.RESET;
               VendIncomeStat.SETRANGE("Vendor No.",Purch."Vendor No.");
               IF VendIncomeStat.FINDSET THEN BEGIN
                 REPEAT
                   BidIncomeStat.INIT;
                   BidIncomeStat."Document Type":=Purch."Document Type";
                   BidIncomeStat."No.":=Purch."No.";
                   BidIncomeStat."Vendor No.":=Purch."Vendor No.";
                   BidIncomeStat."Audit Year Code Reference":=VendIncomeStat."Audit Year Code Reference";
                   BidIncomeStat."Total Revenue (LCY)":=VendIncomeStat."Total Revenue (LCY)";
                   BidIncomeStat."Total COGS (LCY)":=VendIncomeStat."Total COGS (LCY)";
                   BidIncomeStat."Gross Margin (LCY)":=VendIncomeStat."Gross Margin (LCY)";
                   BidIncomeStat."Total Operating Expenses (LCY)":=VendIncomeStat."Total Operating Expenses (LCY)";
                   BidIncomeStat."Operating Income/EBIT (LCY)":=VendIncomeStat."Operating Income/EBIT (LCY)";
                   BidIncomeStat."Other Non-operating Re/Exp LCY":=VendIncomeStat."Other Non-operating Re/Exp LCY";
                   BidIncomeStat."Interest Expense (LCY)":=VendIncomeStat."Interest Expense (LCY)";
                   BidIncomeStat."Income Before Taxes (LCY)":=VendIncomeStat."Income Before Taxes (LCY)";
                   BidIncomeStat."Income Tax Expense (LCY)":=VendIncomeStat."Income Tax Expense (LCY)";
                   BidIncomeStat."Net Income from Ops  (LCY)":=VendIncomeStat."Net Income from Ops  (LCY)";
                   BidIncomeStat."Below-the-line Items (LCY)":=VendIncomeStat."Below-the-line Items (LCY)";
                   BidIncomeStat."Net Income":=VendIncomeStat."Net Income";
                   BidIncomeStat.INSERT(TRUE);
                   UNTIL VendIncomeStat.NEXT=0;
                   END;
            END;

        //g)Vendor Bank Accounts

              BidVendBankAccount.RESET;
              BidVendBankAccount.SETRANGE("No.",Purch."No.");
               IF NOT BidVendBankAccount.FINDSET THEN BEGIN
                 VendBankAccount.RESET;
                 VendBankAccount.SETRANGE("Vendor No.",Purch."Vendor No.");
                 IF VendBankAccount.FINDSET THEN BEGIN
                   REPEAT
                     BidVendBankAccount.INIT;
                     BidVendBankAccount."Document Type":=Purch."Document Type";
                     BidVendBankAccount."No.":=Purch."No.";
                     BidVendBankAccount."Vendor No.":=Purch."Vendor No.";
                     BidVendBankAccount.Code:=VendBankAccount.Code;
                     BidVendBankAccount.Name:=VendBankAccount.Name;
                     BidVendBankAccount."Available Credit Line Valu":=VendBankAccount."Available Credit Line Valu";
                     BidVendBankAccount."Currency Code":=VendBankAccount."Currency Code";
                     BidVendBankAccount.Address:=VendBankAccount.Address;
                     BidVendBankAccount."Address 2":=VendBankAccount."Address 2";
                     BidVendBankAccount."Post Code":=VendBankAccount."Post Code";
                     BidVendBankAccount.City:=VendBankAccount.City;
                     BidVendBankAccount."Country/Region Code":=VendBankAccount."Country/Region Code";
                     BidVendBankAccount."Phone No.":=VendBankAccount."Phone No.";
                     BidVendBankAccount."Bank Account No.":=VendBankAccount."Bank Account No.";
                     BidVendBankAccount."Bank Branch No.":=VendBankAccount."Bank Branch No.";
                     BidVendBankAccount.Contact:=VendBankAccount.Contact;
                     BidVendBankAccount."Telex No.":=VendBankAccount."Telex No.";
                     BidVendBankAccount."Transit No.":=VendBankAccount."Transit No.";
                     BidVendBankAccount.County:=VendBankAccount.County;
                     BidVendBankAccount."Fax No.":=VendBankAccount."Fax No.";
                     BidVendBankAccount."Telex Answer Back":=VendBankAccount."Telex Answer Back";
                     BidVendBankAccount."Language Code":=VendBankAccount."Language Code";
                     BidVendBankAccount."E-Mail":=VendBankAccount."E-Mail";
                     BidVendBankAccount."Home Page":=VendBankAccount."Home Page";
                     BidVendBankAccount.IBAN:=VendBankAccount.IBAN;
                     BidVendBankAccount."SWIFT Code":=VendBankAccount."SWIFT Code";
                     BidVendBankAccount."Bank Clearing Code":=VendBankAccount."Bank Clearing Code";
                     BidVendBankAccount."Bank Clearing Standard":=VendBankAccount."Bank Clearing Standard";
                     BidVendBankAccount.INSERT(TRUE);

                     UNTIL VendBankAccount.NEXT=0;
                   END;

               END;

        //h)Key staff



                VendKeyStaff.RESET;
                VendKeyStaff.SETRANGE("Vendor No.",Purch."Vendor No.");
                IF VendKeyStaff.FINDSET THEN BEGIN
                  REPEAT
                    BidKeyStaff.INIT;
                    BidKeyStaff."Document Type":=Purch."Document Type";
                    BidKeyStaff."No.":=Purch."No.";
                    BidKeyStaff."Vendor No.":=Purch."Vendor No.";
                    BidKeyStaff."Staff No.":=VendKeyStaff."Staff Number";
                    BidKeyStaff."Staff Name":=VendKeyStaff."Staff Name";
                    BidKeyStaff."Years with Firm":=VendKeyStaff."Years With the Firm";
                    BidKeyStaff."Staff Category":=VendKeyStaff."Staff Category";
                    BidKeyStaff."Phone No.":=VendKeyStaff."Phone No.";
                    BidKeyStaff.Nationality:=VendKeyStaff.Nationality;
                    BidKeyStaff."E-Mail":=VendKeyStaff."E-Mail";
                    BidKeyStaff.INSERT(TRUE);
                    UNTIL VendKeyStaff.NEXT=0;
                  END;

        //i)Key Staff Qualifications-

                  VendKeyStaffQual.RESET;
                  VendKeyStaffQual.SETRANGE("Vendor No",Purch."No.");
                  IF VendKeyStaffQual.FINDSET THEN BEGIN
                    REPEAT
                      BidKeyStaffQual.INIT;
                      BidKeyStaffQual."Document Type":=Purch."Document Type";
                      BidKeyStaffQual."No.":=Purch."No.";
                      BidKeyStaffQual."Vendor No.":=Purch."Vendor No.";
                      BidKeyStaffQual."Staff No.":=VendKeyStaffQual."Staff Id";
                      BidKeyStaffQual."Entry No":=VendKeyStaffQual."Entry No";
                      BidKeyStaffQual."Qualification Category":=VendKeyStaffQual."Qualification Category";
                      BidKeyStaffQual."Qualification Name":=VendKeyStaffQual."Qualification Name";
                      BidKeyStaffQual.Institution:=VendKeyStaffQual.Institution;
                      BidKeyStaffQual."Start Year":=VendKeyStaffQual."Start Year";
                      BidKeyStaffQual."End Year":=VendKeyStaffQual."End Year";
                      BidKeyStaffQual."Outstanding Achievements":=VendKeyStaffQual."Outstanding Achievements";
                      BidKeyStaffQual.INSERT(TRUE);
                      UNTIL VendKeyStaffQual.NEXT=0;
                    END;

        //j)Key Staff Experience-



                  VendStaffExperience.RESET;
                  VendStaffExperience.SETRANGE("Vendor No",Purch."No.");
                  IF VendStaffExperience.FINDSET THEN BEGIN
                    REPEAT
                      BidStaffExperience.INIT;
                      BidStaffExperience."Document Type":=Purch."Document Type";
                      BidStaffExperience."No.":=Purch."No.";
                      BidStaffExperience."Vendor No.":=Purch."Vendor No.";
                      BidStaffExperience."Staff No.":=VendStaffExperience."Staff ID";
                      BidStaffExperience."Entry No":=VendStaffExperience."Entry No";
                      BidStaffExperience."Experience Category":=VendStaffExperience."Experience Category";
                      BidStaffExperience."Years of Experience":=VendStaffExperience."Years of Experience";
                      BidStaffExperience."Experience Summary":=VendStaffExperience."Experience Summary";
                      BidStaffExperience."Sample Assignments/Projects":=VendStaffExperience."Assignment Description";
                      BidStaffExperience."Experience From Year":=VendStaffExperience."Start Year";
                      BidStaffExperience."Experience To Year":=VendStaffExperience."End Year";
                      BidStaffExperience.INSERT(TRUE);

                      UNTIL VendStaffExperience.NEXT=0;
                    END;
    end;

    procedure SuggestBidEvaluationCriteria(EvaluationHeader: Record "Bid Evaluation Register")
    var
        Bidevaluationscore: Record "Bid Evaluation Score Entry";
        BidSCoreGuide: Record "Bid Score Requirement";
        LineNo: Integer;
        BidScore: Record "Bid Score Guide";
        BidEvaluationCriteria: Record "Bid Evaluation Criteria Group";
        EvaluationCriteria: Record "Bid Score Criteria Group";
        BidEvalScore: Record "Bid Evaluation Score Guide";
    begin

        EvaluationHeader.TESTFIELD("Bid Scoring Document No.");



        Bidevaluationscore.RESET;
        IF Bidevaluationscore.FINDLAST THEN
        LineNo:=Bidevaluationscore."Line No";

        Bidevaluationscore.RESET;
        Bidevaluationscore.SETRANGE("Bid Scoring Document No.",EvaluationHeader."Bid Scoring Document No.");
        Bidevaluationscore.SETRANGE(Code,EvaluationHeader.Code);
        IF Bidevaluationscore.FINDSET THEN BEGIN
          Bidevaluationscore.DELETEALL;

          END;

        BidEvaluationCriteria.RESET;
        BidEvaluationCriteria.SETRANGE("Template ID",EvaluationHeader."Bid Scoring Document No.");
        BidEvaluationCriteria.SETRANGE("Document No",EvaluationHeader.Code);
        IF BidEvaluationCriteria.FINDSET THEN BEGIN
          BidEvaluationCriteria.DELETEALL;
          END;

        BidEvalScore.RESET;
        BidEvalScore.SETRANGE("Template ID",EvaluationHeader."Bid Scoring Document No.");
        BidEvalScore.SETRANGE("Document No",EvaluationHeader.Code);
        IF BidEvalScore.FINDSET THEN BEGIN
          BidEvalScore.DELETEALL;
          END;


        BidSCoreGuide.RESET;
        BidSCoreGuide.SETRANGE("Template ID",EvaluationHeader."Bid Scoring Document No.");
        BidSCoreGuide.SETRANGE("Evaluation Type",EvaluationHeader."Evaluation Type");
        IF BidSCoreGuide.FINDSET THEN BEGIN
          REPEAT
          Bidevaluationscore.INIT;
          Bidevaluationscore.Code:=EvaluationHeader.Code;
          Bidevaluationscore."Line No":=LineNo+1;;
          Bidevaluationscore."Bid No.":=EvaluationHeader."Bid No.";
          Bidevaluationscore."Vendor No.":=EvaluationHeader."Vendor No.";
          Bidevaluationscore."Criteria Group":=BidSCoreGuide."Criteria Group ID";
          Bidevaluationscore."Requirement ID":=BidSCoreGuide."Requirement ID";
          Bidevaluationscore."Evaluation Requirement":=BidSCoreGuide."Evaluation Requirement";
          Bidevaluationscore."Rating Type":=BidSCoreGuide."Rating Type";
          Bidevaluationscore."Target Qty":=BidSCoreGuide."Target Qty";
          Bidevaluationscore."Target Value/KPI":=BidSCoreGuide."Target Value";
          Bidevaluationscore."Unit of Measure":=BidSCoreGuide."Unit of Measure";
          //Bidevaluationscore."Response Value":=Bid
          //Bidevaluationscore."Bid Response Actual Qty":=BidSCoreGuide.
          //Bidevaluationscore."Score %":=
          Bidevaluationscore."Assigned Weight %":=BidSCoreGuide."Assigned Weight %";
          //Bidevaluationscore."Weighted Line Score":=BidSCoreGuide.
          Bidevaluationscore."Equipment Type":=BidSCoreGuide."Equipment Type";
          Bidevaluationscore."Desired Perfomance Direction":=BidSCoreGuide."Desired Perfomance Direction";
          Bidevaluationscore."Bid Scoring Document No.":=EvaluationHeader."Bid Scoring Document No.";
          Bidevaluationscore.INSERT(TRUE);
          LineNo+=1;
        UNTIL BidSCoreGuide.NEXT=0;
        END;

        //add bid evaluation criteria
        EvaluationCriteria.RESET;
        EvaluationCriteria.SETRANGE("Template ID",EvaluationHeader."Bid Scoring Document No.");
        EvaluationCriteria.SETRANGE("Evaluation Type",EvaluationHeader."Evaluation Type");
        IF EvaluationCriteria.FINDSET THEN BEGIN
          REPEAT
            BidEvaluationCriteria.INIT;
            BidEvaluationCriteria."Template ID":=EvaluationCriteria."Template ID";
            BidEvaluationCriteria."Criteria Group ID":=EvaluationCriteria."Criteria Group ID";
            BidEvaluationCriteria."Document No":=EvaluationHeader.Code;
            BidEvaluationCriteria."Evaluation Type":=EvaluationCriteria."Evaluation Type";
            BidEvaluationCriteria.Description:=EvaluationCriteria.Description;
            BidEvaluationCriteria."Total Weight %":=EvaluationCriteria."Total Weight %";
            BidEvaluationCriteria.INSERT(TRUE);
            UNTIL EvaluationCriteria.NEXT=0;
          END;

        //add Bid Evaluation Score Guide
          BidScore.RESET;
          BidScore.SETRANGE("Template ID",EvaluationHeader."Bid Scoring Document No.");
          BidScore.SETRANGE("Evaluation Type",EvaluationHeader."Evaluation Type");
          IF BidScore.FINDSET THEN BEGIN
            REPEAT
            BidEvalScore.INIT;
            BidEvalScore."Template ID":=BidScore."Template ID";
            BidEvalScore."Criteria Group ID":=BidScore."Criteria Group ID";
            BidEvalScore."Requirement ID":=BidScore."Requirement ID";
            BidEvalScore."Entry No":=BidScore."Entry No";
            BidEvalScore."Response Value":=BidScore."Response Value";
            BidEvalScore."Document No":=EvaluationHeader.Code;
            BidEvalScore."Target Qty":=BidScore."Target Qty";
            BidEvalScore."Rating Type":=BidScore."Rating Type";
            BidEvalScore."Evaluation Type":=BidScore."Evaluation Type";
            BidEvalScore."Desired Perfomance Direction":=BidScore."Desired Perfomance Direction";
            BidEvalScore."Min Bid Value":=BidScore."Min Bid Value";
            BidEvalScore."Max Bid Value":=BidScore."Max Bid Value";
            BidEvalScore."Min Date Value":=BidScore."Min Date Value";
            BidEvalScore."Max Date Value":=BidScore."Max Date Value";
            BidEvalScore."Score %":=BidScore."Score %";
            BidEvalScore.INSERT(TRUE);
            UNTIL BidScore.NEXT=0;
            END;
    end;

    procedure PostBidOpeningRegister(BidOpeningRegister: Record "Bid Opening Register")
    var
        IFSDetails: Record "Standard Vendor Purchase Code";
        BidOpeningLines: Record "Bid Opening Register Line";
        IFS: Record "Standard Purchase Code";
    begin
            IF NOT ConfirmManagement.GetResponseOrDefault(Text001,TRUE) THEN
              EXIT;
        BidOpeningLines.RESET;
        BidOpeningLines.SETRANGE(Code,BidOpeningRegister.Code);
        IF BidOpeningLines.FINDSET THEN BEGIN
          REPEAT
            IFSDetails.RESET;
            IFSDetails.SETRANGE(Code,BidOpeningLines."IFS Code");
            IFSDetails.SETRANGE("Vendor No.",BidOpeningLines."Vendor No.");
            IF IFSDetails.FINDSET THEN BEGIN
              IFSDetails."Bid Opening Register No.":=BidOpeningRegister.Code;
              IFSDetails."Bid Opening Date (Technical)":=BidOpeningRegister."Bid Opening Date";
              IFSDetails.MODIFY(TRUE);
            END;
            FnNotifyBidOpeningAttendees(BidOpeningLines);
            UNTIL BidOpeningLines.NEXT=0;

          END;
          BidOpeningRegister.Posted:=TRUE;
          BidOpeningRegister."Posted By":=USERID;
          BidOpeningRegister."Posted Date":=TODAY;
          BidOpeningRegister."Bid Opening End Time":=TIME;
          BidOpeningRegister."Bid Opening End Date":=TODAY;
          IFS.RESET;
          IFS.SETRANGE(Code,BidOpeningRegister."IFS Code");
          IF IFS.FINDSET THEN BEGIN
            IFS."Bid Opening Register":=BidOpeningRegister.Code;
            IFS.MODIFY(TRUE);

        END;
        MESSAGE('Bid Opening register No: %1 Has been opened Successfully',BidOpeningRegister.Code);
    end;

    procedure FnNotifyBidOpeningAttendees(BidOpening: Record "Bid Opening Register Line")
    var
        SupplierReq: Record Contact;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Procurement Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
        CompanyDetails: Text[250];
        SupplierDetails: Text[1000];
        SenderMessage: Text[1000];
        ProcNote: Text[1000];
        LoginDetails: Text[1000];
        PortalUser: Record "Dynasoft Portal User";
        Password: Text[50];
        ActivationDetails: Text[1000];
        IFSPrebidAttendees: Record "Bid Opening Bidder Attendance";
        BidopeningRegister: Record "Bid Opening Register";
    begin
        ///Notifying Procurement Team on supplier Request
        vend.RESET;
        vend.SETRANGE("No.",BidOpening."Vendor No.");
        IF vend.FINDSET THEN BEGIN
          BidopeningRegister.RESET;
          BidopeningRegister.SETRANGE(Code,BidOpening.Code);

           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;

        vend.TESTFIELD("E-Mail");
        RequesterEmail:=vend."E-Mail";
        RequesterName:=vend.Name;

        Window.OPEN('Notifying the Sender...');

        WindowisOpen := TRUE;


        Counter:=Counter+1;

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Default Proc Email Contact" = '' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
          CustEmail:=PPayableSetup."Default Proc Email Contact";

        CompanyDetails:='Dear,  '+ RequesterName + '<BR>'+ vend."No.";
        SenderMessage:='<BR>Thank You for participating in the Bid Opening meeting (Meeting Reference No:'+BidOpening.Code+') held on '+FORMAT(BidopeningRegister."Bid Opening Date")+
        'as summarized below: </BR>';
        SupplierDetails:='<BR>Tender invitation Notice No:'+BidopeningRegister."IFS Code"+'</BR>'+'<BR> Tender Name:'+BidopeningRegister."Tender Name"+'</BR>'+
        '<BR>Bid Opening Meeting Time and Venue:'+FORMAT(BidopeningRegister."Bid Opening Start Time")+' To '+FORMAT(BidopeningRegister."Bid Opening End Time")+' ,'+BidopeningRegister."Bid Opening Venue"+ '</BR>';
        LoginDetails:='Attached herein, please find summarized minutes of the Bid Opening meeting';


        ProcNote:='<BR> If you require any assistance, please contact our Procurement team by Phone '+ HRSetup."Phone No."+' or vendor support team via Email: '+PPayableSetup."Default Proc Email Contact";

        FileDirectory :=  'C:\DOCS\';
        FileName := 'BidOpening_'+BidopeningRegister.Code+'.pdf';
         REPORT.SAVEASPDF(70040,FileDirectory+FileName,BidopeningRegister);


        IF CustEmail='' THEN
         EXIT;

        //MESSAGE:='This is to notify you that there has been a request for Registration ' +  SupplierRequest."No." + ' From Supplier'+ SupplierRequest.Name;
        emailhdr:='Bid Opening Register (Reference No: '+BidopeningRegister.Code+')';

        cu400.Create(RequesterEmail, emailhdr, CompanyDetails+'<BR></BR>'+SenderMessage+SupplierDetails+LoginDetails+ActivationDetails, TRUE);
        EmailHelper.AddFileAttachment(cu400, FileDirectory+FileName, FileName);
        IFSPrebidAttendees.RESET;
        IFSPrebidAttendees.SETRANGE("Vendor No.",vend."No.");
        IFSPrebidAttendees.SETRANGE(Code,BidOpening.Code);
        IF IFSPrebidAttendees.FINDSET THEN BEGIN
          REPEAT
          EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, IFSPrebidAttendees."Representative Email");
         IFSPrebidAttendees."Notified By Email":=TRUE;
        IFSPrebidAttendees."Date/Time Notified":=TODAY;
        IFSPrebidAttendees.MODIFY(TRUE);
          UNTIL IFSPrebidAttendees.NEXT=0;
          END;
        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, CustEmail);

        cu400.AppendToBody(ProcNote);


        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;
        BidOpening.Notified:=TRUE;
        BidOpening."Date/Time Notified":=TODAY;
        BidOpening.MODIFY(TRUE);



         SLEEP(1000);
         Window.CLOSE;

        //UNTIL vend.NEXT=0;
        END;
    end;

    procedure UnsealBid(BidOpeningRegister: Record "Bid Opening Register")
    var
        IFSDetails: Record "Standard Vendor Purchase Code";
        BidOpeningLines: Record "Bid Opening Register Line";
        Bids: Record "Purchase Header";
        BidsSecurity: Record "Bid_Contract Security Register";
    begin
        BidOpeningRegister.TESTFIELD("Opening Person 1");
        BidOpeningRegister.TESTFIELD("Opening Person 2");
        BidOpeningRegister.TESTFIELD("Opening Person 3");
        BidOpeningRegister.TESTFIELD("Opening Person 4");
        Bids.RESET;
        Bids.SETRANGE("Invitation For Supply No",BidOpeningRegister."IFS Code");
        Bids.SETRANGE("Document Type",Bids."Document Type"::Quote);
        //Bids.SETRANGE("Responsive Bid (Evaluation)",TRUE);
        IF Bids.FINDSET THEN BEGIN
          REPEAT


        BidOpeningLines.RESET;
        BidOpeningLines.SETRANGE("Bid No.",Bids."No.");
        BidOpeningLines.SETRANGE("IFS Code",BidOpeningRegister."IFS Code");
        BidOpeningLines.SETRANGE(Code,BidOpeningRegister.Code);
        IF NOT BidOpeningLines.FINDSET THEN BEGIN
          BidOpeningLines.INIT;
          BidOpeningLines.Code:=BidOpeningRegister.Code;
          BidOpeningLines."Vendor No.":=Bids."Buy-from Vendor No.";
          BidOpeningLines."IFS Code":=BidOpeningRegister."IFS Code";
          BidOpeningLines."Bidder Name":=Bids."Buy-from Vendor Name";
          BidOpeningLines."Bid No.":=Bids."No.";
          BidOpeningLines."External Bid Reference No":=BidOpeningRegister."IFS Code";
          BidsSecurity.RESET;
          BidsSecurity.SETRANGE("No.",Bids."No.");
          IF BidsSecurity.FINDSET THEN BEGIN
            IF BidsSecurity."Security Amount (LCY)">0 THEN
          BidOpeningLines."Valid Bid Security Provided":=TRUE;
          BidOpeningLines."Bid Security Issuer":=BidsSecurity."Issuer/Guarantor Name";
          BidOpeningLines."Bid Security Amount (LCY)":=BidsSecurity."Security Amount (LCY)";
          //MESSAGE('%1 %2',BidsSecurity."Security Amount (LCY)",BidsSecurity."Issuer/Guarantor Name");
          IF BidOpeningLines."Bid Security Amount (LCY)">=BidsSecurity."Security Amount (LCY)" THEN
          BidOpeningLines."Bid Security Amount Pass":=TRUE
          ELSE
          BidOpeningLines."Bid Security Amount Pass":=FALSE;
          END;
          Bids.CALCFIELDS(Bids."Amount Including VAT");
          BidOpeningLines."Total Tender Price (LCY)":=Bids."Amount Including VAT";
          //BidOpeningLines."Complete Bid Doc Submitted":=
          //BidOpeningLines."Late Bid":=
         // BidOpeningLines."Late Bid Submission Time":=
          BidOpeningLines."Bid Withdrawal Notice No.":=Bids."Withdrawal Notice No";
          //BidOpeningLines."Bid Modification Notice No.":=Bids.bid
          BidOpeningLines."Bid Withdrawal Notice No.":=Bids."Withdrawal Notice No";
          IF BidOpeningLines."Bid Modification Notice No."<>'' THEN
          BidOpeningLines."Bid Modification Exists":=TRUE
          ELSE
          BidOpeningLines."Bid Modification Exists":=FALSE;
          IF BidOpeningLines."Bid Withdrawal Notice No."<>'' THEN
          BidOpeningLines."Bid Withdrawal Exists":=TRUE
          ELSE
          BidOpeningLines."Bid Withdrawal Exists":=FALSE;
          //BidOpeningLines."Final Bid Opening Result":=
          //BidOpeningLines."Tender Opening Com Remarks":=
          BidOpeningLines.INSERT(TRUE);

          END;

        UNTIL Bids.NEXT=0;
        END;
          /*BidOpeningRegister.Posted:=TRUE;
          BidOpeningRegister."Posted By":=USERID;
          BidOpeningRegister."Posted Date":=TODAY;*/
    end;

    procedure PostPreliminaryEvaluation(EvaluationHeader: Record "Bid Evaluation Register")
    var
        Bidevaluationscore: Record "Bid Evaluation Score Entry";
        BidSCoreGuide: Record "Bid Score Requirement";
        LineNo: Integer;
        IFSDetails: Record "Standard Vendor Purchase Code";
        ProcuremnetSetup: Record "Procurement Setup";
        IFS: Record "Standard Purchase Code";
        Bids: Record "Purchase Header";
    begin

        IF NOT ConfirmManagement.GetResponseOrDefault(Text001,TRUE) THEN
              EXIT;
        EvaluationHeader.TESTFIELD("IFS Code");
        EvaluationHeader.TESTFIELD("Bid No.");
        EvaluationHeader.TESTFIELD("Evaluation Date");
        EvaluationHeader.TESTFIELD("Evaluation Lead");
        //EvaluationHeader.TESTFIELD("Due Diligence Report ID");


        EvaluationHeader.Posted:=TRUE;
        EvaluationHeader."Posted By":=USERID;
        EvaluationHeader."Posted Date":=TODAY;
        //EvaluationHeader."Due Dilgence Date":=EvaluationHeader."Evaluation Date";
        Bids.RESET;
        Bids.SETRANGE("No.",EvaluationHeader."Bid No.");
        Bids.SETRANGE("IFS Code",EvaluationHeader."IFS Code");
        IF Bids.FINDSET THEN BEGIN

          Bids."Preliminary Evaluation Date":=EvaluationHeader."Evaluation Date";
          IF EvaluationHeader."Preliminary Evaluation Score"=EvaluationHeader."Preliminary Evaluation Score"::Responsive THEN
          Bids."Responsive Bid (Evaluation)":=TRUE;
          //Bids.e:=EvaluationHeader.;
          //Bids."Due Diligence Voucher":=EvaluationHeader.Code;
          Bids.MODIFY;
          END;

            IFSDetails.RESET;
            IFSDetails.SETRANGE(Code,EvaluationHeader."IFS Code");
            IFSDetails.SETRANGE("Vendor No.",EvaluationHeader."Vendor No.");
            IF IFSDetails.FINDSET THEN BEGIN
              IFSDetails."Preliminary Evaluation Date":=EvaluationHeader."Evaluation Date";
              IFSDetails."Preliminary Evaluation Outcome":=FORMAT(EvaluationHeader."Preliminary Evaluation Score");
              IFSDetails."Preliminary Evaluation Reg":=EvaluationHeader.Code;
              IFSDetails."Preminary Evaluation Committee":=EvaluationHeader."Appointed Bid Evaluation Commi";
              IFSDetails.MODIFY(TRUE);
            END;


            ProcuremnetSetup.GET;
            IF ProcuremnetSetup."Notify Committe Members"=TRUE THEN
            FnSendBidEvaluationNotification(EvaluationHeader);

           IFS.RESET;
           IFS.SETRANGE(Code,EvaluationHeader."IFS Code");
           IF IFS.FINDSET THEN BEGIN
             IFS."Document Status":=IFS."Document Status"::Evaluation;
             IFS.MODIFY;
             END;
    end;

    procedure FnSendBidEvaluationNotification(evaluationHeaader: Record "Bid Evaluation Register")
    var
        SupplierReq: Record Contact;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Procurement Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
        CompanyDetails: Text[250];
        SupplierDetails: Text[1000];
        SenderMessage: Text[1000];
        ProcNote: Text[1000];
        LoginDetails: Text[1000];
        PortalUser: Record "Dynasoft Portal User";
        Password: Text[50];
        ActivationDetails: Text[1000];
        IFSCommitteMembers: Record "Bid Evaluation Committee";
        IFSTenderCommitte: Record "IFS Tender Committee";
        EvaluationRegister: Record "Bid Evaluation Register";
    begin
        ///Notifying Procurement Team on supplier Request


           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;


        IFSCommitteMembers.RESET;
        IFSCommitteMembers.SETRANGE("Document No.",evaluationHeaader.Code);
        IF IFSCommitteMembers.FINDSET THEN BEGIN
          REPEAT
        IFSCommitteMembers.TESTFIELD(Email);
        RequesterEmail:=IFSCommitteMembers.Email;
        RequesterName:=IFSCommitteMembers."Member Name";
        Window.OPEN('Notifying the Sender...');
        WindowisOpen := TRUE;

        IFSTenderCommitte.RESET;
        IFSTenderCommitte.SETRANGE("Document No.",evaluationHeaader."Appointed Bid Evaluation Commi");
        IF IFSTenderCommitte.FINDSET THEN



        Counter:=Counter+1;

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Default Proc Email Contact" = '' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
          CustEmail:=PPayableSetup."Default Proc Email Contact";

        CompanyDetails:='Dear,  '+ RequesterName;
        SenderMessage:='<BR>Please find attached summary of the Evaluation No:'+evaluationHeaader.Code+'</BR>';
        SupplierDetails:='<BR>Appointment Reference No:'+IFSCommitteMembers."Appointed Bid Opening Com"+'</BR>'+'<BR> Committee Type:'+IFSTenderCommitte."Committee Type"+'</BR>'+
        '<BR>Membership Role:'+FORMAT(IFSCommitteMembers."Role Type")+'</BR>'+
        '<BR>Appointment Effective Date:'+FORMAT(IFSTenderCommitte."Appointment Effective Date")+'</BR>'+
        '<BR>Invitation For Supply No:'+IFSCommitteMembers."IFS Code"+'</BR>'+
        '<BR>Tender Name:'+IFSTenderCommitte."Tender Name"+'</BR>'+
        '<BR>Appointing Authority:'+IFSTenderCommitte."Appointing Authority"+'</BR>';
        LoginDetails:='Attached herein, please find an e-copy of Tender Evaluation Summary';


        ProcNote:='<BR> If you require any assistance, please contact our Procurement team by Phone '+ HRSetup."Phone No."+' or vendor support team via Email: '+PPayableSetup."Default Proc Email Contact";

        EvaluationRegister.RESET;
        EvaluationRegister.SETRANGE(Code,evaluationHeaader.Code);
        IF EvaluationRegister.FINDSET THEN
        FileDirectory :=  'C:\DOCS\';
        FileName := 'BidEvaluation_'+evaluationHeaader.Code+'.pdf';
         REPORT.SAVEASPDF(70041,FileDirectory+FileName,EvaluationRegister);
         IF EvaluationRegister."Evaluation Type"=evaluationHeaader."Evaluation Type"::"Financial Evaluation" THEN
           REPORT.SAVEASPDF(70042,FileDirectory+FileName,EvaluationRegister);

        IF CustEmail='' THEN
         EXIT;

        //MESSAGE:='This is to notify you that there has been a request for Registration ' +  SupplierRequest."No." + ' From Supplier'+ SupplierRequest.Name;
        emailhdr:='Tender/Procurement Evaluation Summary (Reference No: '+evaluationHeaader.Code+')';

        cu400.Create(CustEmail, emailhdr, CompanyDetails+'<BR></BR>'+SenderMessage+SupplierDetails+LoginDetails+ActivationDetails, TRUE);

        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, RequesterEmail);

        cu400.AppendToBody(ProcNote);

        EmailHelper.AddFileAttachment(cu400, FileDirectory+FileName, FileName);
        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;

        IFSCommitteMembers."Notified on Email":=TRUE;
        IFSCommitteMembers."Date/Time Notified":=CURRENTDATETIME;
        IFSCommitteMembers.MODIFY(TRUE);


         SLEEP(1000);
         Window.CLOSE;

        UNTIL IFSCommitteMembers.NEXT=0;
        END;
    end;

    procedure SuggestFinanceEvaluationCriteria(EvaluationHeader: Record "Bid Evaluation Register")
    var
        Bidevaluationscore: Record "Bid Evaluation Score Entry";
        BidSCoreGuide: Record "Bid Score Requirement";
        LineNo: Integer;
        BidScore: Record "Bid Score Guide";
        BidEvaluationCriteria: Record "Bid Evaluation Criteria Group";
        EvaluationCriteria: Record "Bid Score Criteria Group";
        BidEvalScore: Record "Bid Evaluation Score Guide";
        BidRegister: Record "Bid Evaluation Register";
        FinEvaluationLine: Record "Finance Evaluation Line";
        Bids: Record "Purchase Header";
    begin

        EvaluationHeader.TESTFIELD("Bid Scoring Document No.");

        FinEvaluationLine.RESET;
        FinEvaluationLine.SETRANGE("Document ID",EvaluationHeader.Code);
        IF FinEvaluationLine.FINDSET THEN BEGIN
          FinEvaluationLine.DELETEALL;
        END;

        //add finance evaluation line
        BidRegister.RESET;
        BidRegister.SETRANGE("IFS Code",EvaluationHeader."IFS Code");
        BidRegister.SETRANGE("Evaluation Type",BidRegister."Evaluation Type"::"Technical Evaluation");
        BidRegister.SETRANGE("Technical Evaluation  Decision",BidRegister."Technical Evaluation  Decision"::Pass);
        IF BidRegister.FINDSET THEN BEGIN
        REPEAT
        FinEvaluationLine.INIT;
        FinEvaluationLine."Document ID":=EvaluationHeader.Code;
        FinEvaluationLine."Document Type":=FinEvaluationLine."Document Type"::Quote;
        FinEvaluationLine."No.":=BidRegister."Bid No.";
        FinEvaluationLine."Bidder Name":=BidRegister."Bidder Name";
        FinEvaluationLine."Bidder No":=BidRegister."Vendor No.";
        FinEvaluationLine."Invitation For Supply No":=BidRegister."IFS Code";
        FinEvaluationLine."Financial Evaluation Date":=TODAY;
        Bids.RESET;
        Bids.SETRANGE("No.",BidRegister."Bid No.");
        IF Bids.FINDSET THEN BEGIN
          FinEvaluationLine."Bid Currency Code":=Bids."Currency Code";
          FinEvaluationLine."Read-out Bid Price (A)":=Bids."Amount Including VAT";
          END;
        //FinEvaluationLine."Bid Currency Code":=BidRegister
        FinEvaluationLine."Preliminary Evaluation Date":=BidRegister."Evaluation Date";
        FinEvaluationLine."Responsive Bid":=TRUE;
        FinEvaluationLine."Technical Evaluation Date":=BidRegister."Evaluation Date";
        FinEvaluationLine."Weighted Tech Score %":=BidRegister."Weighted Technical Eval Score";
        Bids.CALCFIELDS(Bids."Amount Including VAT");
        FinEvaluationLine."Final Evaluated Bid Price":=Bids."Amount Including VAT";
        FinEvaluationLine."Read-out Bid Price (A)":=Bids."Amount Including VAT";
        FinEvaluationLine."Passed Tech Evaluation":=TRUE;
        FinEvaluationLine."Tech Evaluation Ranking":=BidRegister."Tech Evaluation Ranking";
        FinEvaluationLine.INSERT(TRUE);
        UNTIL BidRegister.NEXT=0;
        END;



        Bidevaluationscore.RESET;
        IF Bidevaluationscore.FINDLAST THEN
        LineNo:=Bidevaluationscore."Line No";

        Bidevaluationscore.RESET;
        Bidevaluationscore.SETRANGE("Bid Scoring Document No.",EvaluationHeader."Bid Scoring Document No.");
        Bidevaluationscore.SETRANGE(Code,EvaluationHeader.Code);
        IF Bidevaluationscore.FINDSET THEN BEGIN
          Bidevaluationscore.DELETEALL;

          END;

        BidEvaluationCriteria.RESET;
        BidEvaluationCriteria.SETRANGE("Template ID",EvaluationHeader."Bid Scoring Document No.");
        BidEvaluationCriteria.SETRANGE("Document No",EvaluationHeader.Code);
        IF BidEvaluationCriteria.FINDSET THEN BEGIN
          BidEvaluationCriteria.DELETEALL;
          END;

        BidEvalScore.RESET;
        BidEvalScore.SETRANGE("Template ID",EvaluationHeader."Bid Scoring Document No.");
        BidEvalScore.SETRANGE("Document No",EvaluationHeader.Code);
        IF BidEvalScore.FINDSET THEN BEGIN
          BidEvalScore.DELETEALL;
          END;


        BidSCoreGuide.RESET;
        BidSCoreGuide.SETRANGE("Template ID",EvaluationHeader."Bid Scoring Document No.");
        BidSCoreGuide.SETRANGE("Evaluation Type",EvaluationHeader."Evaluation Type");
        IF BidSCoreGuide.FINDSET THEN BEGIN
          REPEAT
          Bidevaluationscore.INIT;
          Bidevaluationscore.Code:=EvaluationHeader.Code;
          Bidevaluationscore."Line No":=LineNo+1;;
          Bidevaluationscore."Bid No.":=EvaluationHeader."Bid No.";
          Bidevaluationscore."Vendor No.":=EvaluationHeader."Vendor No.";
          Bidevaluationscore."Criteria Group":=BidSCoreGuide."Criteria Group ID";
          Bidevaluationscore."Requirement ID":=BidSCoreGuide."Requirement ID";
          Bidevaluationscore."Evaluation Requirement":=BidSCoreGuide."Evaluation Requirement";
          Bidevaluationscore."Rating Type":=BidSCoreGuide."Rating Type";
          Bidevaluationscore."Target Qty":=BidSCoreGuide."Target Qty";
          Bidevaluationscore."Target Value/KPI":=BidSCoreGuide."Target Value";
          Bidevaluationscore."Unit of Measure":=BidSCoreGuide."Unit of Measure";
          //Bidevaluationscore."Response Value":=Bid
          //Bidevaluationscore."Bid Response Actual Qty":=BidSCoreGuide.
          //Bidevaluationscore."Score %":=
          Bidevaluationscore."Assigned Weight %":=BidSCoreGuide."Assigned Weight %";
          //Bidevaluationscore."Weighted Line Score":=BidSCoreGuide.
          Bidevaluationscore."Equipment Type":=BidSCoreGuide."Equipment Type";
          Bidevaluationscore."Desired Perfomance Direction":=BidSCoreGuide."Desired Perfomance Direction";
          Bidevaluationscore."Bid Scoring Document No.":=EvaluationHeader."Bid Scoring Document No.";
          Bidevaluationscore.INSERT(TRUE);
          LineNo+=1;
        UNTIL BidSCoreGuide.NEXT=0;
        END;

        //add bid evaluation criteria
        EvaluationCriteria.RESET;
        EvaluationCriteria.SETRANGE("Template ID",EvaluationHeader."Bid Scoring Document No.");
        EvaluationCriteria.SETRANGE("Evaluation Type",EvaluationHeader."Evaluation Type");
        IF EvaluationCriteria.FINDSET THEN BEGIN
          REPEAT
            BidEvaluationCriteria.INIT;
            BidEvaluationCriteria."Template ID":=EvaluationCriteria."Template ID";
            BidEvaluationCriteria."Criteria Group ID":=EvaluationCriteria."Criteria Group ID";
            BidEvaluationCriteria."Document No":=EvaluationHeader.Code;
            BidEvaluationCriteria."Evaluation Type":=EvaluationCriteria."Evaluation Type";
            BidEvaluationCriteria.Description:=EvaluationCriteria.Description;
            BidEvaluationCriteria."Total Weight %":=EvaluationCriteria."Total Weight %";
            BidEvaluationCriteria.INSERT(TRUE);
            UNTIL EvaluationCriteria.NEXT=0;
          END;

        //add Bid Evaluation Score Guide
          BidScore.RESET;
          BidScore.SETRANGE("Template ID",EvaluationHeader."Bid Scoring Document No.");
          BidScore.SETRANGE("Evaluation Type",EvaluationHeader."Evaluation Type");
          IF BidScore.FINDSET THEN BEGIN
            REPEAT
            BidEvalScore.INIT;
            BidEvalScore."Template ID":=BidScore."Template ID";
            BidEvalScore."Criteria Group ID":=BidScore."Criteria Group ID";
            BidEvalScore."Requirement ID":=BidScore."Requirement ID";
            BidEvalScore."Entry No":=BidScore."Entry No";
            BidEvalScore."Response Value":=BidScore."Response Value";
            BidEvalScore."Document No":=EvaluationHeader.Code;
            BidEvalScore."Target Qty":=BidScore."Target Qty";
            BidEvalScore."Rating Type":=BidScore."Rating Type";
            BidEvalScore."Evaluation Type":=BidScore."Evaluation Type";
            BidEvalScore."Desired Perfomance Direction":=BidScore."Desired Perfomance Direction";
            BidEvalScore."Min Bid Value":=BidScore."Min Bid Value";
            BidEvalScore."Max Bid Value":=BidScore."Max Bid Value";
            BidEvalScore."Min Date Value":=BidScore."Min Date Value";
            BidEvalScore."Max Date Value":=BidScore."Max Date Value";
            BidEvalScore."Score %":=BidScore."Score %";
            BidEvalScore.INSERT(TRUE);
            UNTIL BidScore.NEXT=0;
            END;
    end;

    procedure PosTechnicalEvaluation(EvaluationHeader: Record "Bid Evaluation Register")
    var
        Bidevaluationscore: Record "Bid Evaluation Score Entry";
        BidSCoreGuide: Record "Bid Score Requirement";
        LineNo: Integer;
        IFSDetails: Record "Standard Vendor Purchase Code";
        ProcuremnetSetup: Record "Procurement Setup";
        IFS: Record "Standard Purchase Code";
        Bids: Record "Purchase Header";
        FinanceLine: Record "Finance Evaluation Line";
    begin
        IF NOT ConfirmManagement.GetResponseOrDefault(Text001,TRUE) THEN
              EXIT;
        EvaluationHeader.TESTFIELD("IFS Code");
        EvaluationHeader.TESTFIELD("Bid No.");
        EvaluationHeader.TESTFIELD("Evaluation Date");
        EvaluationHeader.TESTFIELD("Evaluation Lead");
        EvaluationHeader.TESTFIELD("Technical Evaluation  Decision");
        EvaluationHeader.TESTFIELD("Weighted Technical Eval Score");


        EvaluationHeader.Posted:=TRUE;
        EvaluationHeader."Posted By":=USERID;
        EvaluationHeader."Posted Date":=TODAY;

        Bids.RESET;
        Bids.SETRANGE("No.",EvaluationHeader."Bid No.");
        Bids.SETRANGE("IFS Code",EvaluationHeader."IFS Code");
        IF Bids.FINDSET THEN BEGIN
          Bids."Tech Evaluation Ranking":=EvaluationHeader."Tech Evaluation Ranking";
          Bids."Technical Evaluation Date":=EvaluationHeader."Evaluation Date";
          IF EvaluationHeader."Technical Evaluation  Decision"=EvaluationHeader."Technical Evaluation  Decision"::Pass THEN
          Bids."Passed Tech Evaluation":=TRUE;
          Bids."Weighted Tech Score %":=EvaluationHeader."Weighted Technical Eval Score";
          Bids."Responsive Bid (Evaluation)":=TRUE;
          Bids.MODIFY;
          END;

            IFSDetails.RESET;
            IFSDetails.SETRANGE(Code,EvaluationHeader."IFS Code");
            IFSDetails.SETRANGE("Vendor No.",EvaluationHeader."Vendor No.");
            IF IFSDetails.FINDSET THEN BEGIN
              IFSDetails."Technical Evaluation Reg":=EvaluationHeader.Code;
              IFSDetails."Technical Evaluation Date":=EvaluationHeader."Created Date";
              IFSDetails."Technical Evaluation  Outcome":=FORMAT(EvaluationHeader."Preliminary Evaluation Score");
              IFSDetails."Evaluation Committee Rem":=EvaluationHeader."Tender Evaluation Comm Remarks";
              IFSDetails.MODIFY(TRUE);
            END ELSE BEGIN

              IFSDetails.INIT;
              IFSDetails."Vendor No.":=EvaluationHeader."Vendor No.";
              IFSDetails.Code:=EvaluationHeader."IFS Code";
              IFS.RESET;
              IFS.SETRANGE(Code,EvaluationHeader."IFS Code");
              IF IFS.FINDSET THEN BEGIN
                IFSDetails.Description:=IFS."Tender Name";
              IFSDetails."IFS Code":=IFS.Code;
                END;

              IFSDetails."Bid No.":=EvaluationHeader."Bid No.";
              IFSDetails."Vendor Name":=EvaluationHeader."Bidder Name";
              IFSDetails."Preliminary Evaluation Reg":=EvaluationHeader.Code;
              IFSDetails."Preliminary Evaluation Date":=EvaluationHeader."Created Date";
              IFSDetails."Preliminary Evaluation Outcome":=FORMAT(EvaluationHeader."Preliminary Evaluation Score");
              IFSDetails."Preminary Evaluation Committee":=EvaluationHeader."Tender Evaluation Comm Remarks";
              IFSDetails."Technical Evaluation Reg":=EvaluationHeader.Code;
              IFSDetails."Technical Evaluation Date":=EvaluationHeader."Created Date";
              IFSDetails."Technical Evaluation  Outcome":=FORMAT(EvaluationHeader."Preliminary Evaluation Score");
              IFSDetails."Evaluation Committee Rem":=EvaluationHeader."Tender Evaluation Comm Remarks";
              IFSDetails.INSERT(TRUE);
            END;
            ProcuremnetSetup.GET;
            IF ProcuremnetSetup."Notify Committe Members"=TRUE THEN
            FnSendBidEvaluationNotification(EvaluationHeader);

           IFS.RESET;
           IFS.SETRANGE(Code,EvaluationHeader."IFS Code");
           IF IFS.FINDSET THEN BEGIN
             IFS."Document Status":=IFS."Document Status"::Evaluation;
             IFS.MODIFY;
             END;
    end;

    procedure PosFinanceEvaluation(EvaluationHeader: Record "Bid Evaluation Register")
    var
        Bidevaluationscore: Record "Bid Evaluation Score Entry";
        BidSCoreGuide: Record "Bid Score Requirement";
        LineNo: Integer;
        IFSDetails: Record "Standard Vendor Purchase Code";
        ProcuremnetSetup: Record "Procurement Setup";
        IFS: Record "Standard Purchase Code";
        Bids: Record "Purchase Header";
        FinanceLine: Record "Finance Evaluation Line";
        FinalEvalReport: Record "Bid Tabulation Header";
        FinalEvalLine: Record "Bid Tabulation Line";
        BidEvaluationRegister: Record "Bid Evaluation Register";
    begin
         IF NOT ConfirmManagement.GetResponseOrDefault(Text001,TRUE) THEN
              EXIT;
        EvaluationHeader.TESTFIELD("IFS Code");
        EvaluationHeader.TESTFIELD("Tender Evaluation Comm Remarks");
        EvaluationHeader.TESTFIELD("Evaluation Date");
        EvaluationHeader.TESTFIELD("Evaluation Lead");
        //EvaluationHeader.TESTFIELD("Weighted Financial Eval Score");
        //EvaluationHeader.TESTFIELD("Award Decision");




        FinanceLine.RESET;
        FinanceLine.SETRANGE("Document ID",EvaluationHeader.Code);
        IF FinanceLine.FINDSET THEN BEGIN
          REPEAT
        Bids.RESET;
        Bids.SETRANGE("No.",FinanceLine."No.");
        Bids.SETRANGE("IFS Code",EvaluationHeader."IFS Code");
        IF Bids.FINDSET THEN BEGIN
          Bids."Final Evaluated Bid Price":=FinanceLine."Final Evaluated Bid Price";
          Bids."Financial Evaluation Date":=EvaluationHeader."Evaluation Date";
          Bids."Financial Evaluation Ranking":=FinanceLine."Financial Evaluation Ranking";
          Bids."Aggregate Ranking":=FinanceLine."Aggregate Ranking";
          Bids."Aggregate Weighted Score %":=FinanceLine."Aggregate Weighted Score %";
          Bids."Weighted Financial Score %":=FinanceLine."Weighted Financial Score %";
          Bids."Weighted Tech Score %":=FinanceLine."Weighted Tech Score %";
          Bids."Read-out Bid Price (A)":=FinanceLine."Read-out Bid Price (A)";
          Bids."Arithmetic Corrections (B)":=FinanceLine."Arithmetic Corrections (B)";
          Bids."Corrected Bid Price (C=A+B)":=FinanceLine."Corrected Bid Price";
          //Bids."Unconditional Discount % (D)":=
          //Bids."Unconditional Disc Amount (E)":=
          Bids."Corrected & Disc Bid Price":=FinanceLine."Corrected Bid Price";
          ////Bids."Any Additional Adjustments (G)":=
          //Bids."Any Priced Deviations (H))":=
          //IF EvaluationHeader."Technical Evaluation  Decision"=EvaluationHeader."Technical Evaluation  Decision"::Pass THEN
          Bids."Final Tender Outcome":=FinanceLine."Final Tender Outcome";
          Bids."Document Status":=Bids."Document Status"::Evaluation;
          //Bids."Weighted Tech Score %":=EvaluationHeader."Weighted Technical Eval Score";
          Bids.MODIFY;

            IFSDetails.RESET;
            IFSDetails.SETRANGE(Code,EvaluationHeader."IFS Code");
            IFSDetails.SETRANGE("Vendor No.",Bids."Buy-from Vendor No.");
            IF IFSDetails.FINDSET THEN BEGIN
              IFSDetails."Bid Opening Finance Register":=EvaluationHeader."Finance Opening Register No.";
              IFSDetails."Bid Opening Date (Financial)":=EvaluationHeader."Finance Opening Date";
              IFSDetails."Financial Eval Register No":=EvaluationHeader."Bid Scoring Document No.";
              IFSDetails."Financial Evaluation Date":=EvaluationHeader."Evaluation Date";
              IFSDetails."Read-out Bid Price (A)":=FinanceLine."Read-out Bid Price (A)";
              IFSDetails."Arithmetic Corrections (B)":=FinanceLine."Arithmetic Corrections (B)";
              IFSDetails."Corrected Bid Price (C=A+B)":=FinanceLine."Corrected Bid Price";
              IFSDetails."Unconditional Discount % (D)":=FinanceLine."Unconditional Discount % (D)";
              IFSDetails."Unconditional Disc Amount (E)":=FinanceLine."Unconditional Disc Amount (E)";
              IFSDetails."Corrected & Disc Bid Price":=FinanceLine."Corrected & Disc Bid Price";
              IFSDetails."Any Additional Adjustments (G)":=FinanceLine."Any Additional Adjustments (G)";
              IFSDetails."Any Priced Deviations (H))":=FinanceLine."Any Priced Deviations (H))";
              IFSDetails."Final Evaluated Bid Price":=FinanceLine."Final Evaluated Bid Price";
              IFSDetails."Weighted Financial Score %":=FinanceLine."Weighted Financial Score %";
              IFSDetails."Weighted Technical  Score %":=FinanceLine."Weighted Tech Score %";
              IFSDetails."Evaluation Committee Rem":=FinanceLine."Evaluation Committee Remarks";
              IFSDetails."Evaluation Committee Recomm":=FinanceLine."Evaluation Committee Recomm";
              IFSDetails."Financial Evaluation Comm Rem":=FinanceLine."Evaluation Committee Remarks";
              IFSDetails."Aggregate Weighted Score %":=FinanceLine."Aggregate Weighted Score %";
              IFSDetails.MODIFY(TRUE);
            END ELSE BEGIN

              IFSDetails.INIT;
              IFSDetails."Vendor No.":=FinanceLine."Bidder No";
              IFSDetails.Code:=EvaluationHeader."IFS Code";
              IFS.RESET;
              IFS.SETRANGE(Code,EvaluationHeader."IFS Code");
              IF IFS.FINDSET THEN BEGIN
                IFSDetails.Description:=IFS."Tender Name";
              IFSDetails."IFS Code":=IFS.Code;
                END;

              IFSDetails."Bid No.":=FinanceLine."No.";
              IFSDetails."Vendor Name":=FinanceLine."Bidder Name";
              //eIFSDetails."Primary Email":=Bids.
              //IFSDetails."Invitation Email Sent":=
              IFSDetails."Bid Opening Finance Register":=EvaluationHeader."Finance Opening Register No.";
              IFSDetails."Bid Opening Date (Financial)":=EvaluationHeader."Finance Opening Date";
              IFSDetails."Financial Eval Register No":=EvaluationHeader."Bid Scoring Document No.";
              IFSDetails."Financial Evaluation Date":=EvaluationHeader."Evaluation Date";
              IFSDetails."Read-out Bid Price (A)":=FinanceLine."Read-out Bid Price (A)";
              IFSDetails."Arithmetic Corrections (B)":=FinanceLine."Arithmetic Corrections (B)";
              IFSDetails."Corrected Bid Price (C=A+B)":=FinanceLine."Corrected Bid Price";
              IFSDetails."Unconditional Discount % (D)":=FinanceLine."Unconditional Discount % (D)";
              IFSDetails."Unconditional Disc Amount (E)":=FinanceLine."Unconditional Disc Amount (E)";
              IFSDetails."Corrected & Disc Bid Price":=FinanceLine."Corrected & Disc Bid Price";
              IFSDetails."Any Additional Adjustments (G)":=FinanceLine."Any Additional Adjustments (G)";
              IFSDetails."Any Priced Deviations (H))":=FinanceLine."Any Priced Deviations (H))";
              IFSDetails."Final Evaluated Bid Price":=FinanceLine."Final Evaluated Bid Price";
              IFSDetails."Weighted Financial Score %":=FinanceLine."Weighted Financial Score %";
              IFSDetails."Weighted Technical  Score %":=FinanceLine."Weighted Tech Score %";
              IFSDetails."Evaluation Committee Rem":=FinanceLine."Evaluation Committee Remarks";
              IFSDetails."Evaluation Committee Recomm":=FinanceLine."Evaluation Committee Recomm";
              IFSDetails."Financial Evaluation Comm Rem":=FinanceLine."Evaluation Committee Remarks";
              IFSDetails."Aggregate Weighted Score %":=FinanceLine."Aggregate Weighted Score %";
              IFSDetails.INSERT(TRUE);
              END;
          END;
        UNTIL FinanceLine.NEXT=0;
        END;




            /*ProcuremnetSetup.GET;
            IF ProcuremnetSetup."Notify Committe Members"=TRUE THEN
            FnSendBidEvaluationNotification(EvaluationHeader);*/

           IFS.RESET;
           IFS.SETRANGE(Code,EvaluationHeader."IFS Code");
           IF IFS.FINDSET THEN BEGIN
             IFS."Document Status":=IFS."Document Status"::Evaluation;
             IFS.MODIFY;
             END;

        //Generate Final Evaluation Report
        FinalEvalReport.RESET;
        FinalEvalReport.SETRANGE("IFS Code",EvaluationHeader."IFS Code");
        FinalEvalReport.SETRANGE("Document Type",FinalEvalReport."Document Type"::"Evaluation Report");
        IF NOT FinalEvalReport.FINDSET THEN BEGIN

          FinalEvalReport.INIT;
          FinalEvalReport."Document Type":=FinalEvalReport."Document Type"::"Evaluation Report";
          FinalEvalReport."IFS Code":=EvaluationHeader."IFS Code";
          FinalEvalReport."Document Date":=EvaluationHeader."Evaluation Date";
          FinalEvalReport."Financial Evaluation ID":=EvaluationHeader.Code;
          FinalEvalReport.Description:='Final Tender evaluation Report'+EvaluationHeader."IFS Code";
          IFS.RESET;
          IFS.SETRANGE(Code,EvaluationHeader."IFS Code");
          IF IFS.FINDSET THEN BEGIN
          FinalEvalReport."Tender Name":=IFS."Tender Name";
                END;
          FinalEvalReport."Raised By":=EvaluationHeader."Evaluation Lead";
          FinalEvalReport.Name:=EvaluationHeader."Evaluation Lead Name";
          FinalEvalReport."Tender Committee Role":=FinalEvalReport."Tender Committee Role"::Chairperson;
          FinalEvalReport."Bid Opening Date":=EvaluationHeader."Bid Opening Date";
          FinalEvalReport."Evaluation Completion Date":=EvaluationHeader."Evaluation Date";
          FinalEvalReport.VALIDATE(FinalEvalReport."Appointed Bid Opening Comm",EvaluationHeader."Bid Opening Register No.");
          FinalEvalReport.VALIDATE(FinalEvalReport."Appointed Bid Evaluation Com",EvaluationHeader."Bid Scoring Document No.");
          FinalEvalReport."Primary Region":=EvaluationHeader."Primary Region";
          IF FinalEvalReport.INSERT(TRUE) THEN BEGIN
            //Update Final Evaluation

            FinanceLine.RESET;
            FinanceLine.SETRANGE("Document ID",EvaluationHeader.Code);
            IF FinanceLine.FINDSET THEN BEGIN
              REPEAT
              FinalEvalLine.INIT;
              FinalEvalLine."Tabulation ID":=FinalEvalReport.Code;
              FinalEvalLine."Tabulation Type":=FinalEvalLine."Tabulation Type"::"Evaluation Report";
              FinalEvalLine."Document Type":=FinalEvalLine."Document Type"::Quote;
              FinalEvalLine."No.":=FinanceLine."No.";
              FinalEvalLine."Bidder Name":=FinanceLine."Bidder Name";
              FinalEvalLine."Bidder No":=FinanceLine."Bidder No";
              FinalEvalLine."Invitation For Supply No":=FinanceLine."Invitation For Supply No";
              FinalEvalLine."Bid Currency Code":=FinanceLine."Bid Currency Code";
             // FinalEvalLine.ReFinanceLine."Read-out Bid Price (A)"
              FinalEvalLine."Preliminary Evaluation Date":=FinanceLine."Preliminary Evaluation Date";
              FinalEvalLine."Responsive Bid":=FinanceLine."Responsive Bid";
              FinalEvalLine."Technical Evaluation Date":=FinanceLine."Technical Evaluation Date";
              FinalEvalLine."Weighted Tech Score %":=FinanceLine."Weighted Tech Score %";
              FinalEvalLine."Passed Tech Evaluation":=FinanceLine."Passed Tech Evaluation";
              FinalEvalLine."Tech Evaluation Ranking":=FinanceLine."Tech Evaluation Ranking";
              //FinalEvalLine.  IFSDetails."Bid Opening Finance Register"
              //FinalEvalLine."Bid Opening Date":=FinanceLine.ope
              //FinalEvalLine.finaIFSDetails."Financial Eval Register No"
              FinalEvalLine."Financial Evaluation Date":=FinanceLine."Financial Evaluation Date";
              FinalEvalLine."Read-out Bid Price (A)":=FinanceLine."Read-out Bid Price (A)";
              FinalEvalLine."Arithmetic Corrections (B)":=FinanceLine."Arithmetic Corrections (B)";
              FinalEvalLine."Corrected Bid Price (C=A+B)":=FinanceLine."Corrected Bid Price";
              FinalEvalLine."Unconditional Discount % (D)":=FinanceLine."Unconditional Discount % (D)";
              FinalEvalLine."Unconditional Disc Amount (E)":=FinanceLine."Unconditional Disc Amount (E)";
              FinalEvalLine."Corrected & Disc Bid Price":=FinanceLine."Corrected & Disc Bid Price";
              FinalEvalLine."Any Additional Adjustments (G)":=FinanceLine."Any Additional Adjustments (G)";
              FinalEvalLine."Any Priced Deviations (H))":=FinanceLine."Any Priced Deviations (H))";
              FinalEvalLine."Final Evaluated Bid Price":=FinanceLine."Final Evaluated Bid Price";
              FinalEvalLine."Weighted Financial Score %":=FinanceLine."Weighted Financial Score %";
              FinalEvalLine."Weighted Tech Score %":=FinanceLine."Weighted Tech Score %";
              FinalEvalLine."Evaluation Committee Recomm":=FinanceLine."Evaluation Committee Recomm";
              FinalEvalLine."Financial Evaluation Comm Rem":=FinanceLine."Evaluation Committee Remarks";
              FinalEvalLine."Aggregate Weighted Score %":=FinanceLine."Aggregate Weighted Score %";
              IFSDetails.RESET;
              IFSDetails.SETRANGE(Code,EvaluationHeader."IFS Code");
              IFSDetails.SETRANGE("Vendor No.",Bids."Buy-from Vendor No.");
              IF IFSDetails.FINDSET THEN BEGIN
              FinalEvalLine."Pre-bid Register No.":=IFSDetails."Prebid Register No.";
              FinalEvalLine."Prebid Conference Date":=IFSDetails."Prebid Meeting Date";
              FinalEvalLine."Bid Opening Date":=IFSDetails."Bid Opening Date (Technical)";
              FinalEvalLine."Bid Opening Committee Remarks":=IFSDetails."Bid Opening Committee Remarks";
              FinalEvalLine."Bid Opening Date (Financial)":=IFSDetails."Bid Opening Date (Financial)";
              FinalEvalLine."Bid Opening Finance Register":=IFSDetails."Bid Opening Finance Register";
              FinalEvalLine."Bid Opening Register No.":=IFSDetails."Bid Opening Register No.";
              FinalEvalLine."Bid Opening Result":=IFSDetails."Bid Opening Result";
              FinalEvalLine."Preliminary Evaluation Date":=IFSDetails."Preliminary Evaluation Date";
              FinalEvalLine."Preliminary Evaluation Outcome":=IFSDetails."Preliminary Evaluation Outcome";
              FinalEvalLine."Preliminary Evaluation Reg":=IFSDetails."Preliminary Evaluation Reg";
              FinalEvalLine."Preminary Evaluation Committee":=IFSDetails."Preminary Evaluation Committee";
              //FinalEvalLine."Tech Evaluation Ranking":=IFSDetails.;
              FinalEvalLine."Technical Evaluation Date":=IFSDetails."Technical Evaluation Date";
              END;


              FinalEvalLine.INSERT(TRUE);
              UNTIL FinanceLine.NEXT=0;

              END;
              //Preliminary & Technical entries
              BidEvaluationRegister.RESET;
              BidEvaluationRegister.SETRANGE("IFS Code",EvaluationHeader."IFS Code");
              BidEvaluationRegister.SETFILTER("Evaluation Type",'%1|%2',BidEvaluationRegister."Evaluation Type"::"Preliminary Evaluation",BidEvaluationRegister."Evaluation Type"::"Technical Evaluation");
              IF BidEvaluationRegister."Evaluation Type"=BidEvaluationRegister."Evaluation Type"::"Preliminary Evaluation" THEN
              BidEvaluationRegister.SETRANGE("Preliminary Evaluation Score",BidEvaluationRegister."Preliminary Evaluation Score"::"Non-Responsive");
              IF BidEvaluationRegister."Evaluation Type"=BidEvaluationRegister."Evaluation Type"::"Technical Evaluation" THEN
              BidEvaluationRegister.SETRANGE("Technical Evaluation  Decision",BidEvaluationRegister."Technical Evaluation  Decision"::Fail);
              IF BidEvaluationRegister.FINDSET THEN BEGIN
              REPEAT



              FinalEvalLine.INIT;
              FinalEvalLine."Tabulation ID":=FinalEvalReport.Code;
              FinalEvalLine."Tabulation Type":=FinalEvalLine."Tabulation Type"::"Evaluation Report";
              FinalEvalLine."Document Type":=FinalEvalLine."Document Type"::Quote;
              FinalEvalLine."No.":=BidEvaluationRegister."Bid No.";
              FinalEvalLine."Bidder Name":=BidEvaluationRegister."Bidder Name";
              FinalEvalLine."Bidder No":=BidEvaluationRegister."Vendor No.";
              FinalEvalLine."Invitation For Supply No":=BidEvaluationRegister."IFS Code";
              //FinalEvalLine."Bid Currency Code":=BidEvaluationRegister.cu;
             // FinalEvalLine.ReFinanceLine."Read-out Bid Price (A)"
              FinalEvalLine."Preliminary Evaluation Date":=BidEvaluationRegister."Evaluation Date";
              //FinalEvalLine."Responsive Bid":=BidEvaluationRegister."Preliminary Evaluation Score";
              FinalEvalLine."Technical Evaluation Date":=BidEvaluationRegister."Evaluation Date";
              FinalEvalLine."Weighted Tech Score %":=BidEvaluationRegister."Weighted Technical Eval Score";
              //FinalEvalLine."Passed Tech Evaluation":=BidEvaluationRegister.t;
              //FinalEvalLine."Tech Evaluation Ranking":=BidEvaluationRegister."Technical Evaluation  Decision";
              //FinalEvalLine.  IFSDetails."Bid Opening Finance Register"
              //FinalEvalLine."Bid Opening Date":=FinanceLine.ope
              //FinalEvalLine.finaIFSDetails."Financial Eval Register No"
              /*FinalEvalLine."Financial Evaluation Date":=FinanceLine."Financial Evaluation Date";
              FinalEvalLine."Read-out Bid Price (A)":=FinanceLine."Read-out Bid Price (A)";
              FinalEvalLine."Arithmetic Corrections (B)":=FinanceLine."Arithmetic Corrections (B)";
              FinalEvalLine."Corrected Bid Price (C=A+B)":=FinanceLine."Corrected Bid Price";
              FinalEvalLine."Unconditional Discount % (D)":=FinanceLine."Unconditional Discount % (D)";
              FinalEvalLine."Unconditional Disc Amount (E)":=FinanceLine."Unconditional Disc Amount (E)";
              FinalEvalLine."Corrected & Disc Bid Price":=FinanceLine."Corrected & Disc Bid Price";
              FinalEvalLine."Any Additional Adjustments (G)":=FinanceLine."Any Additional Adjustments (G)";
              FinalEvalLine."Any Priced Deviations (H))":=FinanceLine."Any Priced Deviations (H))";
              FinalEvalLine."Final Evaluated Bid Price":=FinanceLine."Final Evaluated Bid Price";
              FinalEvalLine."Weighted Financial Score %":=FinanceLine."Weighted Financial Score %";
              FinalEvalLine."Weighted Tech Score %":=FinanceLine."Weighted Tech Score %";
              FinalEvalLine."Evaluation Committee Recomm":=FinanceLine."Evaluation Committee Recomm";
              FinalEvalLine."Financial Evaluation Comm Rem":=FinanceLine."Evaluation Committee Remarks";
              FinalEvalLine."Aggregate Weighted Score %":=FinanceLine."Aggregate Weighted Score %";*/
              IFSDetails.RESET;
              IFSDetails.SETRANGE(Code,EvaluationHeader."IFS Code");
              IFSDetails.SETRANGE("Vendor No.",BidEvaluationRegister."Vendor No.");
              IF IFSDetails.FINDSET THEN BEGIN
              FinalEvalLine."Pre-bid Register No.":=IFSDetails."Prebid Register No.";
              FinalEvalLine."Prebid Conference Date":=IFSDetails."Prebid Meeting Date";
              FinalEvalLine."Bid Opening Date":=IFSDetails."Bid Opening Date (Technical)";
              FinalEvalLine."Bid Opening Committee Remarks":=IFSDetails."Bid Opening Committee Remarks";
              FinalEvalLine."Bid Opening Date (Financial)":=IFSDetails."Bid Opening Date (Financial)";
              FinalEvalLine."Bid Opening Finance Register":=IFSDetails."Bid Opening Finance Register";
              FinalEvalLine."Bid Opening Register No.":=IFSDetails."Bid Opening Register No.";
              FinalEvalLine."Bid Opening Result":=IFSDetails."Bid Opening Result";
              FinalEvalLine."Preliminary Evaluation Date":=IFSDetails."Preliminary Evaluation Date";
              FinalEvalLine."Preliminary Evaluation Outcome":=IFSDetails."Preliminary Evaluation Outcome";
              FinalEvalLine."Preliminary Evaluation Reg":=IFSDetails."Preliminary Evaluation Reg";
              FinalEvalLine."Preminary Evaluation Committee":=IFSDetails."Preminary Evaluation Committee";
              //FinalEvalLine."Tech Evaluation Ranking":=IFSDetails.;
              FinalEvalLine."Technical Evaluation Date":=IFSDetails."Technical Evaluation Date";
              END;


              FinalEvalLine.INSERT(TRUE);


              UNTIL BidEvaluationRegister.NEXT=0;
              END;

            END;
            PAGE.RUN(75275,FinalEvalReport)
          END;
          EvaluationHeader.Posted:=TRUE;
        EvaluationHeader."Posted By":=USERID;
        EvaluationHeader."Posted Date":=TODAY;
    end;

    procedure FnSendFinBidEvaluationNotification(evaluationHeaader: Record "Bid Evaluation Register")
    var
        SupplierReq: Record Contact;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Procurement Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
        CompanyDetails: Text[250];
        SupplierDetails: Text[1000];
        SenderMessage: Text[1000];
        ProcNote: Text[1000];
        LoginDetails: Text[1000];
        PortalUser: Record "Dynasoft Portal User";
        Password: Text[50];
        ActivationDetails: Text[1000];
        IFSCommitteMembers: Record "Bid Evaluation Committee";
        IFSTenderCommitte: Record "IFS Tender Committee";
        EvaluationRegister: Record "Bid Evaluation Register";
    begin
        ///Notifying Procurement Team on supplier Request


           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;


        IFSCommitteMembers.RESET;
        IFSCommitteMembers.SETRANGE("Document No.",evaluationHeaader.Code);
        IF IFSCommitteMembers.FINDSET THEN BEGIN
          REPEAT
        IFSCommitteMembers.TESTFIELD(Email);
        RequesterEmail:=IFSCommitteMembers.Email;
        RequesterName:=IFSCommitteMembers."Member Name";
        Window.OPEN('Notifying the Sender...');
        WindowisOpen := TRUE;

        IFSTenderCommitte.RESET;
        IFSTenderCommitte.SETRANGE("Document No.",evaluationHeaader."Appointed Bid Evaluation Commi");
        IF IFSTenderCommitte.FINDSET THEN



        Counter:=Counter+1;

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Default Proc Email Contact" = '' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
          CustEmail:=PPayableSetup."Default Proc Email Contact";

        CompanyDetails:='Dear,  '+ RequesterName;
        SenderMessage:='<BR>Please find attached summary of the Evaluation No:'+evaluationHeaader.Code+'</BR>';
        SupplierDetails:='<BR>Appointment Reference No:'+IFSCommitteMembers."Appointed Bid Opening Com"+'</BR>'+'<BR> Committee Type:'+IFSTenderCommitte."Committee Type"+'</BR>'+
        '<BR>Membership Role:'+FORMAT(IFSCommitteMembers."Role Type")+'</BR>'+
        '<BR>Appointment Effective Date:'+FORMAT(IFSTenderCommitte."Appointment Effective Date")+'</BR>'+
        '<BR>Invitation For Supply No:'+IFSCommitteMembers."IFS Code"+'</BR>'+
        '<BR>Tender Name:'+IFSTenderCommitte."Tender Name"+'</BR>'+
        '<BR>Appointing Authority:'+IFSTenderCommitte."Appointing Authority"+'</BR>';
        LoginDetails:='Attached herein, please find an e-copy of Tender Evaluation Summary';


        ProcNote:='<BR> If you require any assistance, please contact our Procurement team by Phone '+ HRSetup."Phone No."+' or vendor support team via Email: '+PPayableSetup."Default Proc Email Contact";

        EvaluationRegister.RESET;
        EvaluationRegister.SETRANGE(Code,evaluationHeaader.Code);
        IF EvaluationRegister.FINDSET THEN
        FileDirectory :=  'C:\DOCS\';
        FileName := 'BidEvaluation_'+evaluationHeaader.Code+'.pdf';
         REPORT.SAVEASPDF(70042,FileDirectory+FileName,EvaluationRegister);

        IF CustEmail='' THEN
         EXIT;

        //MESSAGE:='This is to notify you that there has been a request for Registration ' +  SupplierRequest."No." + ' From Supplier'+ SupplierRequest.Name;
        emailhdr:='Tender/Procurement Evaluation Summary (Reference No: '+evaluationHeaader.Code+')';

        cu400.Create(CustEmail, emailhdr, CompanyDetails+'<BR></BR>'+SenderMessage+SupplierDetails+LoginDetails+ActivationDetails, TRUE);

        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, RequesterEmail);

        cu400.AppendToBody(ProcNote);

        EmailHelper.AddFileAttachment(cu400, FileDirectory+FileName, FileName);
        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;

        IFSCommitteMembers."Notified on Email":=TRUE;
        IFSCommitteMembers."Date/Time Notified":=CURRENTDATETIME;
        IFSCommitteMembers.MODIFY(TRUE);


         SLEEP(1000);
         Window.CLOSE;

        UNTIL IFSCommitteMembers.NEXT=0;
        END;
    end;

    procedure SuggestFinalEvalReport(FinalEvalReport: Record "Bid Tabulation Header")
    var
        Bidevaluationscore: Record "Bid Evaluation Score Entry";
        BidSCoreGuide: Record "Bid Score Requirement";
        LineNo: Integer;
        IFSDetails: Record "Standard Vendor Purchase Code";
        ProcuremnetSetup: Record "Procurement Setup";
        IFS: Record "Standard Purchase Code";
        Bids: Record "Purchase Header";
        FinanceLine: Record "Finance Evaluation Line";
        FinalEvalLine: Record "Bid Tabulation Line";
        EvaluationHeader: Record "Bid Evaluation Register";
    begin


        //Generate Final Evaluation Report
        EvaluationHeader.RESET;
        EvaluationHeader.SETRANGE(Code,FinalEvalReport."Financial Evaluation ID");
        IF EvaluationHeader.FINDSET THEN BEGIN
          //FinalEvalReport.INIT;
          FinalEvalReport."Document Type":=FinalEvalReport."Document Type"::"Evaluation Report";
          FinalEvalReport."IFS Code":=EvaluationHeader."IFS Code";
          FinalEvalReport."Document Date":=EvaluationHeader."Evaluation Date";
          FinalEvalReport.Description:='Final Tender evaluation Report'+EvaluationHeader."IFS Code";
          IFS.RESET;
          IFS.SETRANGE(Code,EvaluationHeader."IFS Code");
          IF IFS.FINDSET THEN BEGIN
          FinalEvalReport."Tender Name":=IFS."Tender Name";
                END;
          FinalEvalReport."Raised By":=EvaluationHeader."Evaluation Lead";
          FinalEvalReport.Name:=EvaluationHeader."Evaluation Lead Name";
          FinalEvalReport."Tender Committee Role":=FinalEvalReport."Tender Committee Role"::Chairperson;
          FinalEvalReport."Bid Opening Date":=EvaluationHeader."Bid Opening Date";
          FinalEvalReport."Evaluation Completion Date":=EvaluationHeader."Evaluation Date";
          FinalEvalReport.VALIDATE(FinalEvalReport."Appointed Bid Opening Comm",EvaluationHeader."Bid Opening Register No.");
          FinalEvalReport.VALIDATE(FinalEvalReport."Appointed Bid Evaluation Com",EvaluationHeader."Bid Scoring Document No.");
          FinalEvalReport."Primary Region":=EvaluationHeader."Primary Region";
          IF FinalEvalReport.MODIFY(TRUE) THEN BEGIN
            FinanceLine.RESET;
            FinanceLine.SETRANGE("Document ID",EvaluationHeader.Code);
            IF FinanceLine.FINDSET THEN BEGIN
              REPEAT
              FinalEvalLine.INIT;
              FinalEvalLine."Tabulation ID":=FinalEvalReport.Code;
              FinalEvalLine."Tabulation Type":=FinalEvalLine."Tabulation Type"::"Evaluation Report";
              FinalEvalLine."Document Type":=FinalEvalLine."Document Type"::Quote;
              FinalEvalLine."No.":=FinanceLine."No.";
              FinalEvalLine."Bidder Name":=FinanceLine."Bidder Name";
              FinalEvalLine."Bidder No":=FinanceLine."Bidder No";
              FinalEvalLine."Invitation For Supply No":=FinanceLine."Invitation For Supply No";
              FinalEvalLine."Bid Currency Code":=FinanceLine."Bid Currency Code";
             // FinalEvalLine.ReFinanceLine."Read-out Bid Price (A)"
              FinalEvalLine."Preliminary Evaluation Date":=FinanceLine."Preliminary Evaluation Date";
              FinalEvalLine."Responsive Bid":=FinanceLine."Responsive Bid";
              FinalEvalLine."Technical Evaluation Date":=FinanceLine."Technical Evaluation Date";
              FinalEvalLine."Weighted Tech Score %":=FinanceLine."Weighted Tech Score %";
              FinalEvalLine."Passed Tech Evaluation":=FinanceLine."Passed Tech Evaluation";
              FinalEvalLine."Tech Evaluation Ranking":=FinanceLine."Tech Evaluation Ranking";
              //FinalEvalLine.  IFSDetails."Bid Opening Finance Register"
              //FinalEvalLine."Bid Opening Date":=FinanceLine.ope
              //FinalEvalLine.finaIFSDetails."Financial Eval Register No"
              FinalEvalLine."Financial Evaluation Date":=FinanceLine."Financial Evaluation Date";
              FinalEvalLine."Read-out Bid Price (A)":=FinanceLine."Read-out Bid Price (A)";
              FinalEvalLine."Arithmetic Corrections (B)":=FinanceLine."Arithmetic Corrections (B)";
              FinalEvalLine."Corrected Bid Price (C=A+B)":=FinanceLine."Corrected Bid Price";
              FinalEvalLine."Unconditional Discount % (D)":=FinanceLine."Unconditional Discount % (D)";
              FinalEvalLine."Unconditional Disc Amount (E)":=FinanceLine."Unconditional Disc Amount (E)";
              FinalEvalLine."Corrected & Disc Bid Price":=FinanceLine."Corrected & Disc Bid Price";
              FinalEvalLine."Any Additional Adjustments (G)":=FinanceLine."Any Additional Adjustments (G)";
              FinalEvalLine."Any Priced Deviations (H))":=FinanceLine."Any Priced Deviations (H))";
              FinalEvalLine."Final Evaluated Bid Price":=FinanceLine."Final Evaluated Bid Price";
              FinalEvalLine."Weighted Financial Score %":=FinanceLine."Weighted Financial Score %";
              FinalEvalLine."Weighted Tech Score %":=FinanceLine."Weighted Tech Score %";
              FinalEvalLine."Evaluation Committee Recomm":=FinanceLine."Evaluation Committee Recomm";
              FinalEvalLine."Financial Evaluation Comm Rem":=FinanceLine."Evaluation Committee Remarks";
              FinalEvalLine."Aggregate Weighted Score %":=FinanceLine."Aggregate Weighted Score %";
              IFSDetails.RESET;
              IFSDetails.SETRANGE(Code,EvaluationHeader."IFS Code");
              IFSDetails.SETRANGE("Vendor No.",Bids."Buy-from Vendor No.");
              IF IFSDetails.FINDSET THEN BEGIN
              FinalEvalLine."Pre-bid Register No.":=IFSDetails."Prebid Register No.";
              FinalEvalLine."Prebid Conference Date":=IFSDetails."Prebid Meeting Date";
              FinalEvalLine."Bid Opening Date":=IFSDetails."Bid Opening Date (Technical)";
              FinalEvalLine."Bid Opening Committee Remarks":=IFSDetails."Bid Opening Committee Remarks";
              FinalEvalLine."Bid Opening Date (Financial)":=IFSDetails."Bid Opening Date (Financial)";
              FinalEvalLine."Bid Opening Finance Register":=IFSDetails."Bid Opening Finance Register";
              FinalEvalLine."Bid Opening Register No.":=IFSDetails."Bid Opening Register No.";
              FinalEvalLine."Bid Opening Result":=IFSDetails."Bid Opening Result";
              FinalEvalLine."Preliminary Evaluation Date":=IFSDetails."Preliminary Evaluation Date";
              FinalEvalLine."Preliminary Evaluation Outcome":=IFSDetails."Preliminary Evaluation Outcome";
              FinalEvalLine."Preliminary Evaluation Reg":=IFSDetails."Preliminary Evaluation Reg";
              FinalEvalLine."Preminary Evaluation Committee":=IFSDetails."Preminary Evaluation Committee";
              //FinalEvalLine."Tech Evaluation Ranking":=IFSDetails.;
              FinalEvalLine."Technical Evaluation Date":=IFSDetails."Technical Evaluation Date";
              END;


              FinalEvalLine.INSERT(TRUE);
              UNTIL FinanceLine.NEXT=0;

              END;
            END;
            //PAGE.RUN(75274,FinalEvalReport)
          END;
    end;

    procedure PostFinalEvaluationReport(FinalEvalReport: Record "Bid Tabulation Header")
    var
        Bidevaluationscore: Record "Bid Evaluation Score Entry";
        BidSCoreGuide: Record "Bid Score Requirement";
        LineNo: Integer;
        IFSDetails: Record "Standard Vendor Purchase Code";
        ProcuremnetSetup: Record "Procurement Setup";
        IFS: Record "Standard Purchase Code";
        Bids: Record "Purchase Header";
        FinanceLine: Record "Bid Tabulation Line";
        FinalEvalLine: Record "Bid Tabulation Line";
        FinalEvalReport1: Record "Bid Tabulation Header";
    begin

        FinalEvalReport.TESTFIELD("General Procurement Remarks");



        FinalEvalReport.Posted:=TRUE;
        FinalEvalReport."Posted By":=USERID;
        FinalEvalReport."Posted Date":=TODAY;

        FinalEvalLine.RESET;
        FinalEvalLine.SETRANGE("Tabulation ID",FinalEvalReport.Code);
        IF FinalEvalLine.FINDSET THEN BEGIN
          REPEAT
        //awarded winner Details
        IF FinalEvalLine."Evaluation Committee Recomm"=FinalEvalLine."Evaluation Committee Recomm"::Award THEN BEGIN
          FinalEvalReport."Awarded Bid No":=FinalEvalLine."No.";
          FinalEvalReport."Awarded Bidder No.":=FinalEvalLine."Bidder No";
          FinalEvalReport."Awarded Bidder Name":=FinalEvalLine."Bidder Name";
          FinalEvalReport."Award Tender Sum Inc Taxes":=FinalEvalLine."Final Evaluated Bid Price";


          END;

        Bids.RESET;
        Bids.SETRANGE("No.",FinalEvalLine."No.");
        Bids.SETRANGE("IFS Code",FinalEvalReport."IFS Code");
        IF Bids.FINDSET THEN BEGIN

          Bids."Final Evaluation Report":=FinalEvalReport.Code;
          Bids."Final Evaluation Report Date":=FinalEvalReport."Document Date";
          Bids.MODIFY(TRUE);

            IFSDetails.RESET;
            IFSDetails.SETRANGE(Code,FinalEvalReport."IFS Code");
            IFSDetails.SETRANGE("Vendor No.",FinalEvalLine."Bidder No");
            IFSDetails.SETRANGE("Bid No.",FinalEvalLine."No.");
            IF IFSDetails.FINDSET THEN BEGIN
            IFSDetails."Final Evaluation Report":=FinalEvalReport.Code;
            IFSDetails."Final Evaluation Date":=FinalEvalReport."Document Date";;
              IFSDetails.MODIFY(TRUE);
            END;
          END;
        UNTIL FinalEvalLine.NEXT=0;
        END;




            ProcuremnetSetup.GET;
            IF ProcuremnetSetup."Notify Committe Members"=TRUE THEN
            FnSendBidTabulationNotification(FinalEvalReport);

           IFS.RESET;
           IFS.SETRANGE(Code,FinalEvalReport."IFS Code");
           IF IFS.FINDSET THEN BEGIN
             IFS."Document Status":=IFS."Document Status"::Evaluation;
             IFS.MODIFY;
             END;

        //Generate PP
        FinalEvalReport1.RESET;
        FinalEvalReport1.SETRANGE("IFS Code",FinalEvalReport."IFS Code");
        FinalEvalReport1.SETRANGE("Document Type",FinalEvalReport."Document Type"::"Professional Opinion");
        IF NOT FinalEvalReport1.FINDSET THEN BEGIN
          FinalEvalReport1.INIT;
          FinalEvalReport1."Document Type":=FinalEvalReport."Document Type"::"Professional Opinion";
          FinalEvalReport1."IFS Code":=FinalEvalReport."IFS Code";
          FinalEvalReport1."Document Date":=FinalEvalReport."Document Date";
          FinalEvalReport1."Final Evaluation Report ID":=FinalEvalReport.Code;
          FinalEvalReport1.Description:='Proffesion Opinion: '+FinalEvalReport."IFS Code";
          FinalEvalReport1."Tender Name":=FinalEvalReport."Tender Name";
          FinalEvalReport1."Raised By":=FinalEvalReport."Raised By";
          FinalEvalReport1.Name:=FinalEvalReport.Name;
          FinalEvalReport1."Tender Committee Role":=FinalEvalReport."Tender Committee Role"::Chairperson;
          FinalEvalReport1."Bid Opening Date":=FinalEvalReport."Bid Opening Date";
          FinalEvalReport1."Evaluation Completion Date":=FinalEvalReport."Evaluation Completion Date";
          FinalEvalReport1.VALIDATE(FinalEvalReport1."Appointed Bid Opening Comm",FinalEvalReport."Appointed Bid Opening Comm");
          FinalEvalReport1.VALIDATE(FinalEvalReport1."Appointed Bid Evaluation Com",FinalEvalReport."Appointed Bid Evaluation Com");
          FinalEvalReport1."Primary Region":=FinalEvalReport."Primary Region";
            IFS.RESET;
           IFS.SETRANGE(Code,FinalEvalReport."IFS Code");
           IF IFS.FINDSET THEN BEGIN
           FinalEvalReport1."Annual Procurement Plan ID":=IFS."Procurement Plan ID";
           //FinalEvalReport1."Procurement Plan Date":=IFS.
           FinalEvalReport1."Financial Year Code":=IFS."Financial Year Code";
           FinalEvalReport1."Procurement Plan Line No.":=IFS."Procurement Plan Line No.";
           FinalEvalReport1."Procurement Plan Entry No":=IFS."Procurement Plan Entry No";
           FinalEvalReport1."Available Procurement Budget":=IFS."Available Procurement Budget";
           FinalEvalReport1."Budget Narration":=IFS."Budget Narration";
           FinalEvalReport1."Procurement Method":=IFS."Solicitation Type";
           END;
          IF FinalEvalReport1.INSERT(TRUE) THEN BEGIN
            FinanceLine.RESET;
            FinanceLine.SETRANGE("Tabulation ID",FinalEvalReport.Code);
            IF FinanceLine.FINDSET THEN BEGIN
              REPEAT
              FinalEvalLine.INIT;
              FinalEvalLine."Tabulation ID":=FinalEvalReport1.Code;
              FinalEvalLine."Tabulation Type":=FinalEvalLine."Tabulation Type"::"Professional Opinion";
              FinalEvalLine."Document Type":=FinalEvalLine."Document Type"::Quote;
              FinalEvalLine."No.":=FinanceLine."No.";
              FinalEvalLine."Bidder Name":=FinanceLine."Bidder Name";
              FinalEvalLine."Bidder No":=FinanceLine."Bidder No";
              FinalEvalLine."Invitation For Supply No":=FinanceLine."Invitation For Supply No";
              FinalEvalLine."Bid Currency Code":=FinanceLine."Bid Currency Code";
             // FinalEvalLine.ReFinanceLine."Read-out Bid Price (A)"
              FinalEvalLine."Preliminary Evaluation Date":=FinanceLine."Preliminary Evaluation Date";
              FinalEvalLine."Responsive Bid":=FinanceLine."Responsive Bid";
              FinalEvalLine."Technical Evaluation Date":=FinanceLine."Technical Evaluation Date";
              FinalEvalLine."Weighted Tech Score %":=FinanceLine."Weighted Tech Score %";
              FinalEvalLine."Passed Tech Evaluation":=FinanceLine."Passed Tech Evaluation";
              FinalEvalLine."Tech Evaluation Ranking":=FinanceLine."Tech Evaluation Ranking";
              //FinalEvalLine.  IFSDetails."Bid Opening Finance Register"
              //FinalEvalLine."Bid Opening Date":=FinanceLine.ope
              //FinalEvalLine.finaIFSDetails."Financial Eval Register No"
              FinalEvalLine."Financial Evaluation Date":=FinanceLine."Financial Evaluation Date";
              FinalEvalLine."Read-out Bid Price (A)":=FinanceLine."Read-out Bid Price (A)";
              FinalEvalLine."Arithmetic Corrections (B)":=FinanceLine."Arithmetic Corrections (B)";
              FinalEvalLine."Corrected Bid Price (C=A+B)":=FinanceLine."Corrected Bid Price (C=A+B)";
              FinalEvalLine."Unconditional Discount % (D)":=FinanceLine."Unconditional Discount % (D)";
              FinalEvalLine."Unconditional Disc Amount (E)":=FinanceLine."Unconditional Disc Amount (E)";
              FinalEvalLine."Corrected & Disc Bid Price":=FinanceLine."Corrected & Disc Bid Price";
              FinalEvalLine."Any Additional Adjustments (G)":=FinanceLine."Any Additional Adjustments (G)";
              FinalEvalLine."Any Priced Deviations (H))":=FinanceLine."Any Priced Deviations (H))";
              FinalEvalLine."Final Evaluated Bid Price":=FinanceLine."Final Evaluated Bid Price";
              FinalEvalLine."Weighted Financial Score %":=FinanceLine."Weighted Financial Score %";
              FinalEvalLine."Weighted Tech Score %":=FinanceLine."Weighted Tech Score %";
              FinalEvalLine."Evaluation Committee Recomm":=FinanceLine."Evaluation Committee Recomm";
              FinalEvalLine."Financial Evaluation Comm Rem":=FinanceLine."Financial Evaluation Comm Rem";
              FinalEvalLine."Aggregate Weighted Score %":=FinanceLine."Aggregate Weighted Score %";
              FinalEvalLine."Pre-bid Register No.":=FinanceLine."Pre-bid Register No.";
              FinalEvalLine."Prebid Conference Date":=FinanceLine."Prebid Conference Date";
              FinalEvalLine."Bid Opening Date":=FinanceLine."Bid Opening Date";
              FinalEvalLine."Bid Opening Committee Remarks":=FinanceLine."Bid Opening Committee Remarks";
              FinalEvalLine."Bid Opening Date (Financial)":=FinanceLine."Bid Opening Date (Financial)";
              FinalEvalLine."Bid Opening Finance Register":=FinanceLine."Bid Opening Finance Register";
              FinalEvalLine."Bid Opening Register No.":=FinanceLine."Bid Opening Register No.";
              FinalEvalLine."Bid Opening Result":=FinanceLine."Bid Opening Result";
              FinalEvalLine."Preliminary Evaluation Date":=FinanceLine."Preliminary Evaluation Date";
              FinalEvalLine."Preliminary Evaluation Outcome":=FinanceLine."Preliminary Evaluation Outcome";
              FinalEvalLine."Preliminary Evaluation Reg":=FinanceLine."Preliminary Evaluation Reg";
              FinalEvalLine."Preminary Evaluation Committee":=FinanceLine."Preminary Evaluation Committee";
              //FinalEvalLine."Tech Evaluation Ranking":=IFSDetails.;
              FinalEvalLine."Technical Evaluation Date":=FinanceLine."Technical Evaluation Date";
              IF FinanceLine."Evaluation Committee Recomm"=FinanceLine."Evaluation Committee Recomm"::Award THEN BEGIN
                FinalEvalReport1."Awarded Bid No":=FinanceLine."No.";
                FinalEvalReport1."Awarded Bidder No.":=FinanceLine."Bidder No";
                FinalEvalReport1."Awarded Bidder Name":=FinanceLine."Bidder Name";
                FinalEvalReport1."Award Tender Sum Inc Taxes":=FinanceLine."Final Evaluated Bid Price";
                FinalEvalReport1.MODIFY;
                END;


              FinalEvalLine.INSERT(TRUE);
              UNTIL FinanceLine.NEXT=0;

              END;
            END;
            PAGE.RUN(75278,FinalEvalReport1)
          END ELSE
          PAGE.RUN(75278,FinalEvalReport1)
    end;

    procedure SuggestProffesionOpinion(FinalEvalReport1: Record "Bid Tabulation Header")
    var
        Bidevaluationscore: Record "Bid Evaluation Score Entry";
        BidSCoreGuide: Record "Bid Score Requirement";
        LineNo: Integer;
        IFSDetails: Record "Standard Vendor Purchase Code";
        ProcuremnetSetup: Record "Procurement Setup";
        IFS: Record "Standard Purchase Code";
        Bids: Record "Purchase Header";
        FinanceLine: Record "Bid Tabulation Line";
        FinalEvalLine: Record "Bid Tabulation Line";
        EvaluationHeader: Record "Bid Evaluation Register";
        FinalEvalReport: Record "Bid Tabulation Header";
    begin
        //Generate PP
        FinalEvalReport.RESET;
        FinalEvalReport.SETRANGE(Code,FinalEvalReport1."Final Evaluation Report ID");
        //FinalEvalReport1.SETRANGE("Document Type",FinalEvalReport."Document Type"::"Professional Opinion");
        IF FinalEvalReport.FINDSET THEN BEGIN
          //FinalEvalReport1.INIT;

          FinalEvalReport1."Document Type":=FinalEvalReport."Document Type"::"Professional Opinion";
          FinalEvalReport1."IFS Code":=FinalEvalReport."IFS Code";
          FinalEvalReport1."Document Date":=FinalEvalReport."Document Date";
          FinalEvalReport1."Financial Evaluation ID":=FinalEvalReport.Code;
          FinalEvalReport1.Description:='Proffesion Opinion: '+FinalEvalReport."IFS Code";
          FinalEvalReport1."Tender Name":=FinalEvalReport."Tender Name";
          FinalEvalReport1."Raised By":=FinalEvalReport."Raised By";
          FinalEvalReport1.Name:=FinalEvalReport.Name;
          FinalEvalReport1."Tender Committee Role":=FinalEvalReport."Tender Committee Role"::Chairperson;
          FinalEvalReport1."Bid Opening Date":=FinalEvalReport."Bid Opening Date";
          FinalEvalReport1."Evaluation Completion Date":=FinalEvalReport."Evaluation Completion Date";
          FinalEvalReport1.VALIDATE(FinalEvalReport1."Appointed Bid Opening Comm",FinalEvalReport."Appointed Bid Opening Comm");
          FinalEvalReport1.VALIDATE(FinalEvalReport1."Appointed Bid Evaluation Com",FinalEvalReport."Appointed Bid Evaluation Com");
          FinalEvalReport1."Primary Region":=FinalEvalReport."Primary Region";
          IFS.RESET;
           IFS.SETRANGE(Code,FinalEvalReport."IFS Code");
           IF IFS.FINDSET THEN BEGIN
           FinalEvalReport1."Annual Procurement Plan ID":=IFS."Procurement Plan ID";
           //FinalEvalReport1."Procurement Plan Date":=IFS.
           FinalEvalReport1."Financial Year Code":=IFS."Financial Year Code";
           FinalEvalReport1."Procurement Plan Line No.":=IFS."Procurement Plan Line No.";
           FinalEvalReport1."Procurement Plan Entry No":=IFS."Procurement Plan Entry No";
           FinalEvalReport1."Available Procurement Budget":=IFS."Available Procurement Budget";
           FinalEvalReport1."Budget Narration":=IFS."Budget Narration";
           END;
          IF FinalEvalReport1.MODIFY(TRUE) THEN BEGIN
            FinanceLine.RESET;
            FinanceLine.SETRANGE("Tabulation ID",FinalEvalReport.Code);
            IF FinanceLine.FINDSET THEN BEGIN
              REPEAT
              FinalEvalLine.INIT;
              FinalEvalLine."Tabulation ID":=FinalEvalReport1.Code;
              FinalEvalLine."Tabulation Type":=FinalEvalLine."Tabulation Type"::"Professional Opinion";
              FinalEvalLine."Document Type":=FinalEvalLine."Document Type"::Quote;
              FinalEvalLine."No.":=FinanceLine."No.";
              FinalEvalLine."Bidder Name":=FinanceLine."Bidder Name";
              FinalEvalLine."Bidder No":=FinanceLine."Bidder No";
              FinalEvalLine."Invitation For Supply No":=FinanceLine."Invitation For Supply No";
              FinalEvalLine."Bid Currency Code":=FinanceLine."Bid Currency Code";
             // FinalEvalLine.ReFinanceLine."Read-out Bid Price (A)"
              FinalEvalLine."Preliminary Evaluation Date":=FinanceLine."Preliminary Evaluation Date";
              FinalEvalLine."Responsive Bid":=FinanceLine."Responsive Bid";
              FinalEvalLine."Technical Evaluation Date":=FinanceLine."Technical Evaluation Date";
              FinalEvalLine."Weighted Tech Score %":=FinanceLine."Weighted Tech Score %";
              FinalEvalLine."Passed Tech Evaluation":=FinanceLine."Passed Tech Evaluation";
              FinalEvalLine."Tech Evaluation Ranking":=FinanceLine."Tech Evaluation Ranking";
              //FinalEvalLine.  IFSDetails."Bid Opening Finance Register"
              //FinalEvalLine."Bid Opening Date":=FinanceLine.ope
              //FinalEvalLine.finaIFSDetails."Financial Eval Register No"
              FinalEvalLine."Financial Evaluation Date":=FinanceLine."Financial Evaluation Date";
              FinalEvalLine."Read-out Bid Price (A)":=FinanceLine."Read-out Bid Price (A)";
              FinalEvalLine."Arithmetic Corrections (B)":=FinanceLine."Arithmetic Corrections (B)";
              FinalEvalLine."Corrected Bid Price (C=A+B)":=FinanceLine."Corrected Bid Price (C=A+B)";
              FinalEvalLine."Unconditional Discount % (D)":=FinanceLine."Unconditional Discount % (D)";
              FinalEvalLine."Unconditional Disc Amount (E)":=FinanceLine."Unconditional Disc Amount (E)";
              FinalEvalLine."Corrected & Disc Bid Price":=FinanceLine."Corrected & Disc Bid Price";
              FinalEvalLine."Any Additional Adjustments (G)":=FinanceLine."Any Additional Adjustments (G)";
              FinalEvalLine."Any Priced Deviations (H))":=FinanceLine."Any Priced Deviations (H))";
              FinalEvalLine."Final Evaluated Bid Price":=FinanceLine."Final Evaluated Bid Price";
              FinalEvalLine."Weighted Financial Score %":=FinanceLine."Weighted Financial Score %";
              FinalEvalLine."Weighted Tech Score %":=FinanceLine."Weighted Tech Score %";
              FinalEvalLine."Evaluation Committee Recomm":=FinanceLine."Evaluation Committee Recomm";
              FinalEvalLine."Financial Evaluation Comm Rem":=FinanceLine."Financial Evaluation Comm Rem";
              FinalEvalLine."Aggregate Weighted Score %":=FinanceLine."Aggregate Weighted Score %";
              FinalEvalLine."Pre-bid Register No.":=FinanceLine."Pre-bid Register No.";
              FinalEvalLine."Prebid Conference Date":=FinanceLine."Prebid Conference Date";
              FinalEvalLine."Bid Opening Date":=FinanceLine."Bid Opening Date";
              FinalEvalLine."Bid Opening Committee Remarks":=FinanceLine."Bid Opening Committee Remarks";
              FinalEvalLine."Bid Opening Date (Financial)":=FinanceLine."Bid Opening Date (Financial)";
              FinalEvalLine."Bid Opening Finance Register":=FinanceLine."Bid Opening Finance Register";
              FinalEvalLine."Bid Opening Register No.":=FinanceLine."Bid Opening Register No.";
              FinalEvalLine."Bid Opening Result":=FinanceLine."Bid Opening Result";
              FinalEvalLine."Preliminary Evaluation Date":=FinanceLine."Preliminary Evaluation Date";
              FinalEvalLine."Preliminary Evaluation Outcome":=FinanceLine."Preliminary Evaluation Outcome";
              FinalEvalLine."Preliminary Evaluation Reg":=FinanceLine."Preliminary Evaluation Reg";
              FinalEvalLine."Preminary Evaluation Committee":=FinanceLine."Preminary Evaluation Committee";
              //FinalEvalLine."Tech Evaluation Ranking":=IFSDetails.;
              FinalEvalLine."Technical Evaluation Date":=FinanceLine."Technical Evaluation Date";



              FinalEvalLine.INSERT(TRUE);
              UNTIL FinanceLine.NEXT=0;

              END;
            END;
            //PAGE.RUN(75278,FinalEvalReport)
          END;
    end;

    procedure PostProffesionOpinion(FinalEvalReport: Record "Bid Tabulation Header")
    var
        Bidevaluationscore: Record "Bid Evaluation Score Entry";
        BidSCoreGuide: Record "Bid Score Requirement";
        LineNo: Integer;
        IFSDetails: Record "Standard Vendor Purchase Code";
        ProcuremnetSetup: Record "Procurement Setup";
        IFS: Record "Standard Purchase Code";
        Bids: Record "Purchase Header";
        FinanceLine: Record "Bid Tabulation Line";
        FinalEvalLine: Record "Bid Tabulation Line";
        FinalEvalReport1: Record "Bid Tabulation Header";
    begin

        //FinalEvalReport.TESTFIELD("General Procurement Remarks");



        FinalEvalReport.Posted:=TRUE;
        FinalEvalReport."Posted By":=USERID;
        FinalEvalReport."Posted Date":=TODAY;

        FinalEvalLine.RESET;
        FinalEvalLine.SETRANGE("Tabulation ID",FinalEvalReport.Code);
        IF FinalEvalLine.FINDSET THEN BEGIN
          REPEAT
        //awarded winner Details
        /*IF FinalEvalLine."Evaluation Committee Recomm"=FinalEvalLine."Evaluation Committee Recomm"::Award THEN BEGIN
          FinalEvalReport."Awarded Bid No":=FinalEvalLine."No.";
          FinalEvalReport."Awarded Bidder No.":=FinalEvalLine."Bidder No";
          FinalEvalReport."Awarded Bidder Name":=FinalEvalLine."Bidder Name";
          FinalEvalReport."Award Tender Sum Inc Taxes":=FinalEvalLine."Final Evaluated Bid Price";


          END;*/

        Bids.RESET;
        Bids.SETRANGE("No.",FinalEvalLine."No.");
        Bids.SETRANGE("IFS Code",FinalEvalReport."IFS Code");
        IF Bids.FINDSET THEN BEGIN

          Bids."Proffesion Opinion No":=FinalEvalReport.Code;
          Bids."Proffesion Opinion Date":=FinalEvalReport."Document Date";
          Bids.MODIFY(TRUE);

            IFSDetails.RESET;
            IFSDetails.SETRANGE(Code,FinalEvalReport."IFS Code");
            IFSDetails.SETRANGE("Vendor No.",FinalEvalLine."Bidder No");
            IFSDetails.SETRANGE("Bid No.",FinalEvalLine."No.");
            IF IFSDetails.FINDSET THEN BEGIN
            IFSDetails."Professional Opion ID":=FinalEvalReport.Code;
            IFSDetails."Professional Opion Date":=FinalEvalReport."Document Date";;
              IFSDetails.MODIFY(TRUE);
            END;
          END;
        UNTIL FinalEvalLine.NEXT=0;
        END;




            ProcuremnetSetup.GET;
            IF ProcuremnetSetup."Notify Committe Members"=TRUE THEN
            FnSendBidTabulationNotification(FinalEvalReport);

           IFS.RESET;
           IFS.SETRANGE(Code,FinalEvalReport."IFS Code");
           IF IFS.FINDSET THEN BEGIN
             IFS."Document Status":=IFS."Document Status"::Evaluation;
             IFS.MODIFY;
             END;

        //Generate PP
        FinalEvalReport1.RESET;
        FinalEvalReport1.SETRANGE("IFS Code",FinalEvalReport."IFS Code");
        FinalEvalReport1.SETRANGE("Document Type",FinalEvalReport."Document Type"::"Notice of Award");
        IF NOT FinalEvalReport1.FINDSET THEN BEGIN
          FinalEvalReport1.INIT;
          FinalEvalReport1."Document Type":=FinalEvalReport."Document Type"::"Notice of Award";
          FinalEvalReport1."IFS Code":=FinalEvalReport."IFS Code";
          FinalEvalReport1."Document Date":=FinalEvalReport."Document Date";
          FinalEvalReport1."Final Evaluation Report ID":=FinalEvalReport."Final Evaluation Report ID";
          FinalEvalReport1."Professional Opinion ID":=FinalEvalReport.Code;
          FinalEvalReport1.Description:='Notice of Award: '+FinalEvalReport."IFS Code";
          FinalEvalReport1."Tender Name":=FinalEvalReport."Tender Name";
          FinalEvalReport1."Raised By":=FinalEvalReport."Raised By";
          FinalEvalReport1.Name:=FinalEvalReport.Name;
          FinalEvalReport1."Tender Committee Role":=FinalEvalReport."Tender Committee Role"::Chairperson;
          FinalEvalReport1."Bid Opening Date":=FinalEvalReport."Bid Opening Date";
          FinalEvalReport1."Evaluation Completion Date":=FinalEvalReport."Evaluation Completion Date";
          FinalEvalReport1.VALIDATE(FinalEvalReport1."Appointed Bid Opening Comm",FinalEvalReport."Appointed Bid Opening Comm");
          FinalEvalReport1.VALIDATE(FinalEvalReport1."Appointed Bid Evaluation Com",FinalEvalReport."Appointed Bid Evaluation Com");
          FinalEvalReport1."Professional Opinion ID":=FinalEvalReport."Professional Opinion ID";
          FinalEvalReport1."Final Evaluation Report ID":=FinalEvalReport."Final Evaluation Report ID";
          FinalEvalReport1."Primary Region":=FinalEvalReport."Primary Region";

           IFS.RESET;
           IFS.SETRANGE(Code,FinalEvalReport."IFS Code");
           IF IFS.FINDSET THEN BEGIN
           FinalEvalReport1."Annual Procurement Plan ID":=IFS."Procurement Plan ID";
           //FinalEvalReport1."Procurement Plan Date":=IFS.
           FinalEvalReport1."Financial Year Code":=IFS."Financial Year Code";
           FinalEvalReport1."Procurement Plan Line No.":=IFS."Procurement Plan Line No.";
           FinalEvalReport1."Procurement Plan Entry No":=IFS."Procurement Plan Entry No";
           FinalEvalReport1."Available Procurement Budget":=IFS."Available Procurement Budget";
           FinalEvalReport1."Budget Narration":=IFS."Budget Narration";
           END;

          IF FinalEvalReport1.INSERT(TRUE) THEN BEGIN
            FinanceLine.RESET;
            FinanceLine.SETRANGE("Tabulation ID",FinalEvalReport.Code);
            IF FinanceLine.FINDSET THEN BEGIN
              REPEAT
              FinalEvalLine.INIT;
              FinalEvalLine."Tabulation ID":=FinalEvalReport1.Code;
              FinalEvalLine."Tabulation Type":=FinalEvalLine."Tabulation Type"::"Notice of Award";
              FinalEvalLine."Document Type":=FinalEvalLine."Document Type"::Quote;
              FinalEvalLine."No.":=FinanceLine."No.";
              FinalEvalLine."Bidder Name":=FinanceLine."Bidder Name";
              FinalEvalLine."Bidder No":=FinanceLine."Bidder No";
              FinalEvalLine."Invitation For Supply No":=FinanceLine."Invitation For Supply No";
              FinalEvalLine."Bid Currency Code":=FinanceLine."Bid Currency Code";
             // FinalEvalLine.ReFinanceLine."Read-out Bid Price (A)"
              FinalEvalLine."Preliminary Evaluation Date":=FinanceLine."Preliminary Evaluation Date";
              FinalEvalLine."Responsive Bid":=FinanceLine."Responsive Bid";
              FinalEvalLine."Technical Evaluation Date":=FinanceLine."Technical Evaluation Date";
              FinalEvalLine."Weighted Tech Score %":=FinanceLine."Weighted Tech Score %";
              FinalEvalLine."Passed Tech Evaluation":=FinanceLine."Passed Tech Evaluation";
              FinalEvalLine."Tech Evaluation Ranking":=FinanceLine."Tech Evaluation Ranking";
              //FinalEvalLine.  IFSDetails."Bid Opening Finance Register"
              //FinalEvalLine."Bid Opening Date":=FinanceLine.ope
              //FinalEvalLine.finaIFSDetails."Financial Eval Register No"
              FinalEvalLine."Financial Evaluation Date":=FinanceLine."Financial Evaluation Date";
              FinalEvalLine."Read-out Bid Price (A)":=FinanceLine."Read-out Bid Price (A)";
              FinalEvalLine."Arithmetic Corrections (B)":=FinanceLine."Arithmetic Corrections (B)";
              FinalEvalLine."Corrected Bid Price (C=A+B)":=FinanceLine."Corrected Bid Price (C=A+B)";
              FinalEvalLine."Unconditional Discount % (D)":=FinanceLine."Unconditional Discount % (D)";
              FinalEvalLine."Unconditional Disc Amount (E)":=FinanceLine."Unconditional Disc Amount (E)";
              FinalEvalLine."Corrected & Disc Bid Price":=FinanceLine."Corrected & Disc Bid Price";
              FinalEvalLine."Any Additional Adjustments (G)":=FinanceLine."Any Additional Adjustments (G)";
              FinalEvalLine."Any Priced Deviations (H))":=FinanceLine."Any Priced Deviations (H))";
              FinalEvalLine."Final Evaluated Bid Price":=FinanceLine."Final Evaluated Bid Price";
              FinalEvalLine."Weighted Financial Score %":=FinanceLine."Weighted Financial Score %";
              FinalEvalLine."Weighted Tech Score %":=FinanceLine."Weighted Tech Score %";
              FinalEvalLine."Evaluation Committee Recomm":=FinanceLine."Evaluation Committee Recomm";
              FinalEvalLine."Financial Evaluation Comm Rem":=FinanceLine."Financial Evaluation Comm Rem";
              FinalEvalLine."Aggregate Weighted Score %":=FinanceLine."Aggregate Weighted Score %";
              FinalEvalLine."Pre-bid Register No.":=FinanceLine."Pre-bid Register No.";
              FinalEvalLine."Prebid Conference Date":=FinanceLine."Prebid Conference Date";
              FinalEvalLine."Bid Opening Date":=FinanceLine."Bid Opening Date";
              FinalEvalLine."Bid Opening Committee Remarks":=FinanceLine."Bid Opening Committee Remarks";
              FinalEvalLine."Bid Opening Date (Financial)":=FinanceLine."Bid Opening Date (Financial)";
              FinalEvalLine."Bid Opening Finance Register":=FinanceLine."Bid Opening Finance Register";
              FinalEvalLine."Bid Opening Register No.":=FinanceLine."Bid Opening Register No.";
              FinalEvalLine."Bid Opening Result":=FinanceLine."Bid Opening Result";
              FinalEvalLine."Preliminary Evaluation Date":=FinanceLine."Preliminary Evaluation Date";
              FinalEvalLine."Preliminary Evaluation Outcome":=FinanceLine."Preliminary Evaluation Outcome";
              FinalEvalLine."Preliminary Evaluation Reg":=FinanceLine."Preliminary Evaluation Reg";
              FinalEvalLine."Preminary Evaluation Committee":=FinanceLine."Preminary Evaluation Committee";
              //FinalEvalLine."Tech Evaluation Ranking":=IFSDetails.;
              FinalEvalLine."Technical Evaluation Date":=FinanceLine."Technical Evaluation Date";
              IF FinanceLine."Evaluation Committee Recomm"=FinanceLine."Evaluation Committee Recomm"::Award THEN BEGIN
                FinalEvalReport1."Awarded Bid No":=FinanceLine."No.";
                FinalEvalReport1."Awarded Bidder No.":=FinanceLine."Bidder No";
                FinalEvalReport1."Awarded Bidder Name":=FinanceLine."Bidder Name";
                FinalEvalReport1."Award Tender Sum Inc Taxes":=FinanceLine."Final Evaluated Bid Price";
                FinalEvalReport1.MODIFY;
                END;


              FinalEvalLine.INSERT(TRUE);
              UNTIL FinanceLine.NEXT=0;

              END;
            END;
            PAGE.RUN(75281,FinalEvalReport1)
          END ELSE
          PAGE.RUN(75281,FinalEvalReport1)
    end;

    procedure FnSendBidTabulationNotification(evaluationHeaader: Record "Bid Tabulation Header")
    var
        SupplierReq: Record Contact;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Procurement Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
        CompanyDetails: Text[250];
        SupplierDetails: Text[1000];
        SenderMessage: Text[1000];
        ProcNote: Text[1000];
        LoginDetails: Text[1000];
        PortalUser: Record "Dynasoft Portal User";
        Password: Text[50];
        ActivationDetails: Text[1000];
        IFSCommitteMembers: Record "Bid Evaluation Committee";
        IFSTenderCommitte: Record "IFS Tender Committee";
        EvaluationRegister: Record "Bid Tabulation Header";
    begin
        ///Notifying Procurement Team on supplier Request


           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;


        IFSCommitteMembers.RESET;
        IFSCommitteMembers.SETRANGE("Document No.",evaluationHeaader.Code);
        IF IFSCommitteMembers.FINDSET THEN BEGIN
          REPEAT
        IFSCommitteMembers.TESTFIELD(Email);
        RequesterEmail:=IFSCommitteMembers.Email;
        RequesterName:=IFSCommitteMembers."Member Name";
        Window.OPEN('Notifying the Sender...');
        WindowisOpen := TRUE;

        IFSTenderCommitte.RESET;
        IFSTenderCommitte.SETRANGE("Document No.",evaluationHeaader."Appointed Bid Evaluation Com");
        IF IFSTenderCommitte.FINDSET THEN



        Counter:=Counter+1;

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Default Proc Email Contact" = '' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
          CustEmail:=PPayableSetup."Default Proc Email Contact";

        CompanyDetails:='Dear,  '+ RequesterName;
        SenderMessage:='<BR>Please find attached summary of the FInal Evaluation Report No:'+evaluationHeaader.Code+'</BR>';
        SupplierDetails:='<BR>Appointment Reference No:'+IFSCommitteMembers."Appointed Bid Opening Com"+'</BR>'+'<BR> Committee Type:'+IFSTenderCommitte."Committee Type"+'</BR>'+
        '<BR>Membership Role:'+FORMAT(IFSCommitteMembers."Role Type")+'</BR>'+
        '<BR>Appointment Effective Date:'+FORMAT(IFSTenderCommitte."Appointment Effective Date")+'</BR>'+
        '<BR>Invitation For Supply No:'+IFSCommitteMembers."IFS Code"+'</BR>'+
        '<BR>Tender Name:'+IFSTenderCommitte."Tender Name"+'</BR>'+
        '<BR>Appointing Authority:'+IFSTenderCommitte."Appointing Authority"+'</BR>';
        LoginDetails:='Attached herein, please find an e-copy of Final Tender Evaluation Summary Report';


        ProcNote:='<BR> If you require any assistance, please contact our Procurement team by Phone '+ HRSetup."Phone No."+' or vendor support team via Email: '+PPayableSetup."Default Proc Email Contact";

        EvaluationRegister.RESET;
        EvaluationRegister.SETRANGE(Code,evaluationHeaader.Code);
        IF EvaluationRegister.FINDSET THEN
        FileDirectory :=  'C:\DOCS\';
        FileName := 'BidEvaluation_'+evaluationHeaader.Code+'.pdf';
           REPORT.SAVEASPDF(70043,FileDirectory+FileName,EvaluationRegister);

        IF CustEmail='' THEN
         EXIT;

        //MESSAGE:='This is to notify you that there has been a request for Registration ' +  SupplierRequest."No." + ' From Supplier'+ SupplierRequest.Name;
        emailhdr:='Final Tender Evaluation Summary (Reference No: '+evaluationHeaader.Code+')';

        cu400.Create(CustEmail, emailhdr, CompanyDetails+'<BR></BR>'+SenderMessage+SupplierDetails+LoginDetails+ActivationDetails, TRUE);

        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, RequesterEmail);

        cu400.AppendToBody(ProcNote);

        EmailHelper.AddFileAttachment(cu400, FileDirectory+FileName, FileName);
        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;

        IFSCommitteMembers."Notified on Email":=TRUE;
        IFSCommitteMembers."Date/Time Notified":=CURRENTDATETIME;
        IFSCommitteMembers.MODIFY(TRUE);


         SLEEP(1000);
         Window.CLOSE;

        UNTIL IFSCommitteMembers.NEXT=0;
        END;
    end;

    procedure FnNotifyTenderAwarded(BidTabulation: Record "Bid Tabulation Header")
    var
        SupplierReq: Record Contact;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Procurement Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
        CompanyDetails: Text[250];
        SupplierDetails: Text[1000];
        SenderMessage: Text[1000];
        ProcNote: Text[1000];
        LoginDetails: Text[1000];
        PortalUser: Record "Dynasoft Portal User";
        Password: Text[50];
        ActivationDetails: Text[1000];
        IFSPrebidAttendees: Record "Bid Opening Bidder Attendance";
        BidopeningRegister: Record "Bid Opening Register";
        BidTab: Record "Bid Tabulation Header";
    begin
        ///Notifying Procurement Team on supplier Request
        vend.RESET;
        vend.SETRANGE("No.",BidTabulation."Awarded Bidder No.");
        IF vend.FINDSET THEN BEGIN
          /*BidopeningRegister.RESET;
          BidopeningRegister.SETRANGE(Code,BidOpening.Code);*/

           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;

        vend.TESTFIELD("E-Mail");
        RequesterEmail:=vend."E-Mail";
        RequesterName:=vend.Name;

        Window.OPEN('Notifying the Sender...');

        WindowisOpen := TRUE;


        Counter:=Counter+1;

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Default Proc Email Contact" = '' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
          CustEmail:=PPayableSetup."Default Proc Email Contact";

        CompanyDetails:='Dear,  '+ RequesterName + '<BR>'+ vend."No.";
        SenderMessage:='<BR>Thank You for participating in the Tender (Reference No:'+BidTabulation.Code+') Submitted on '+FORMAT(BidTabulation."Bid Opening Date")+
        'as summarized below: </BR>';
        SupplierDetails:='<BR>Tender invitation Notice No:'+BidTabulation."IFS Code"+'</BR>'+'<BR> Tender Name:'+BidTabulation."Tender Name"+'</BR>';
        LoginDetails:='<BR> This is to notify you that your bid was successful and you have been awarded the tender, Attached is the E-Award Letter </BR>';


        ProcNote:='<BR> If you require any assistance, please contact our Procurement team by Phone '+ HRSetup."Phone No."+' or vendor support team via Email: '+PPayableSetup."Default Proc Email Contact";

        BidTab.RESET;
        BidTab.SETRANGE(Code,BidTabulation.Code);
        IF BidTab.FINDSET THEN BEGIN

        FileDirectory :=  'C:\DOCS\';
        FileName := 'AwardLetter_'+BidTab.Code+'.pdf';
         REPORT.SAVEASPDF(70044,FileDirectory+FileName,BidTab);
         END;

        IF CustEmail='' THEN
         EXIT;

        //MESSAGE:='This is to notify you that there has been a request for Registration ' +  SupplierRequest."No." + ' From Supplier'+ SupplierRequest.Name;
        emailhdr:='Award Letter (Reference No: '+BidTabulation.Code+')';

        cu400.Create(RequesterEmail, emailhdr, CompanyDetails+'<BR></BR>'+SenderMessage+SupplierDetails+LoginDetails+ActivationDetails, TRUE);
        EmailHelper.AddFileAttachment(cu400, FileDirectory+FileName, FileName);
        /*IFSPrebidAttendees.RESET;
        IFSPrebidAttendees.SETRANGE("Vendor No.",vend."No.");
        IFSPrebidAttendees.SETRANGE(Code,BidOpening.Code);
        IF IFSPrebidAttendees.FINDSET THEN BEGIN
          REPEAT
          cu400.AddCC(IFSPrebidAttendees."Representative Email");
         IFSPrebidAttendees."Notified By Email":=TRUE;
        IFSPrebidAttendees."Date/Time Notified":=TODAY;
        IFSPrebidAttendees.MODIFY(TRUE);
          UNTIL IFSPrebidAttendees.NEXT=0;
          END;*/
        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, CustEmail);

        cu400.AppendToBody(ProcNote);


        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;
        /*BidTabulation.Notified:=TRUE;
        BidTabulation."Date/Time Notified":=TODAY;
        BidTabulation.MODIFY(TRUE);*/



         SLEEP(1000);
         Window.CLOSE;

        //UNTIL vend.NEXT=0;
        END;
    end;

    procedure FnNotifyTenderRegrets(BidTabulation: Record "Bid Tabulation Header")
    var
        SupplierReq: Record Contact;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Procurement Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
        CompanyDetails: Text[250];
        SupplierDetails: Text[1000];
        SenderMessage: Text[1000];
        ProcNote: Text[1000];
        LoginDetails: Text[1000];
        PortalUser: Record "Dynasoft Portal User";
        Password: Text[50];
        ActivationDetails: Text[1000];
        IFSPrebidAttendees: Record "Bid Opening Bidder Attendance";
        BidTabulationLine: Record "Bid Tabulation Line";
        BidLines: Record "Bid Tabulation Line";
    begin
        ///Notifying Procurement Team on supplier Request
        BidTabulationLine.RESET;
        BidTabulationLine.SETRANGE("Tabulation ID",BidTabulation.Code);
        IF BidTabulationLine.FINDSET THEN BEGIN
          REPEAT

        vend.RESET;
        vend.SETRANGE("No.",BidTabulationLine."Bidder No");
        IF vend.FINDSET THEN BEGIN
          /*BidopeningRegister.RESET;
          BidopeningRegister.SETRANGE(Code,BidOpening.Code);*/

           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;

        vend.TESTFIELD("E-Mail");
        RequesterEmail:=vend."E-Mail";
        RequesterName:=vend.Name;

        Window.OPEN('Notifying the Sender...');

        WindowisOpen := TRUE;


        Counter:=Counter+1;

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Default Proc Email Contact" = '' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
          CustEmail:=PPayableSetup."Default Proc Email Contact";

        CompanyDetails:='Dear,  '+ RequesterName + '<BR>'+ vend."No.";
        SenderMessage:='<BR>Thank You for participating in the Tender (Reference No:'+BidTabulation.Code+') Submitted on '+FORMAT(BidTabulation."Bid Opening Date")+
        'as summarized below: </BR>';
        SupplierDetails:='<BR>Tender invitation Notice No:'+BidTabulation."IFS Code"+'</BR>'+'<BR> Tender Name:'+BidTabulation."Tender Name"+'</BR>';
        LoginDetails:='<BR> This is to notify you that the above mentioned tender was not successful and you have, Attached is the E-Regret Letter </BR>';


        ProcNote:='<BR> If you require any assistance, please contact our Procurement team by Phone '+ HRSetup."Phone No."+' or vendor support team via Email: '+PPayableSetup."Default Proc Email Contact";
        BidLines.RESET;
        BidLines.SETRANGE("Tabulation ID",BidTabulation.Code);
        BidLines.SETRANGE("Bidder No",BidTabulationLine."Bidder No");
        IF BidLines.FINDSET THEN
        FileDirectory :=  'C:\DOCS\';
        FileName := 'RegretLetter_'+BidTabulation.Code+'.pdf';
         REPORT.SAVEASPDF(70045,FileDirectory+FileName,BidLines);


        IF CustEmail='' THEN
         EXIT;

        //MESSAGE:='This is to notify you that there has been a request for Registration ' +  SupplierRequest."No." + ' From Supplier'+ SupplierRequest.Name;
        emailhdr:='Regret Letter (Reference No: '+BidTabulation.Code+')';

        cu400.Create(RequesterEmail, emailhdr, CompanyDetails+'<BR></BR>'+SenderMessage+SupplierDetails+LoginDetails+ActivationDetails, TRUE);
        EmailHelper.AddFileAttachment(cu400, FileDirectory+FileName, FileName);
        /*IFSPrebidAttendees.RESET;
        IFSPrebidAttendees.SETRANGE("Vendor No.",vend."No.");
        IFSPrebidAttendees.SETRANGE(Code,BidOpening.Code);
        IF IFSPrebidAttendees.FINDSET THEN BEGIN
          REPEAT
          cu400.AddCC(IFSPrebidAttendees."Representative Email");
         IFSPrebidAttendees."Notified By Email":=TRUE;
        IFSPrebidAttendees."Date/Time Notified":=TODAY;
        IFSPrebidAttendees.MODIFY(TRUE);
          UNTIL IFSPrebidAttendees.NEXT=0;
          END;*/
        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, CustEmail);

        cu400.AppendToBody(ProcNote);


        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;
        /*BidTabulation.Notified:=TRUE;
        BidTabulation."Date/Time Notified":=TODAY;
        BidTabulation.MODIFY(TRUE);*/



         SLEEP(1000);
         Window.CLOSE;

        //UNTIL vend.NEXT=0;
        END;

        UNTIL BidTabulationLine.NEXT=0;
        END;
    end;

    procedure PostNOA(NOA: Record "Bid Tabulation Header")
    var
        Vendor: Record Vendor;
        BidOwner: Record "Bid Business Owner";
        VendBusinessOwner: Record "Vendor Business Owner";
        BidPreferences: Record "Bid Preference & Reservation";
        VendSpecialGroup: Record "Vendor Special Group Entry";
        BidLitigation: Record "Bid Litigation History";
        VendLitigation: Record "Vendor Litigation History";
        BidPastExperience: Record "Bid Past Experience";
        VendPastExperience: Record "Vendor Past Experience";
        BidAuditedBal: Record "Bid Audited Balance Sheet";
        VendAuditedBal: Record "Vendor Audited Balance Sheet";
        BidIncomeStat: Record "Bid Audited Income Statement";
        VendIncomeStat: Record "Vendor Audited Income Statemen";
        BidVendBankAccount: Record "Bid Vendor Bank Account";
        VendBankAccount: Record "Vendor Bank Account";
        BidKeyStaff: Record "Bid Key Staff";
        VendKeyStaff: Record "Vendor Professional Staff";
        BidKeyStaffQual: Record "Bid Key Staff Qualification";
        VendKeyStaffQual: Record "Vendor Staff Qualification";
        BidStaffExperience: Record "Bid Key Staff Experience";
        VendStaffExperience: Record "Vendor Staff Experience";
        Purch: Record "Purchase Header";
        CopyPurchDoc: Report "Copy Purchase Document";
        Purch2: Record "Purchase Header";
        PurchLines: Record "Purchase Line";
        PurchLines1: Record "Purchase Line";
        Purch3: Record "Purchase Header";
        IFS: Record "Standard Purchase Code";
        CompanyInfo: Record "Company Information";
        IFSLines: Record "Standard Purchase Line";
    begin



        Vendor.RESET;
        Vendor.SETRANGE("No.",NOA."Awarded Bidder No.");
        IF Vendor.FINDSET THEN BEGIN
          Purch.INIT;
          Purch."Document Type":=Purch."Document Type"::"Blanket Order";
          Purch."Awarded Bid No":=NOA."Awarded Bid No";
          Purch."Awarded Bid No":=NOA."Awarded Bidder No.";
          Purch."Award Tender Sum Inc Taxes":=NOA."Award Tender Sum Inc Taxes";
          Purch."Invitation For Supply No":=NOA."IFS Code";
          Purch.VALIDATE("Buy-from Vendor No.",NOA."Awarded Bidder No.");
          Purch."Building/House No":=Vendor."Building/House No";
          Purch."Plot No":=Vendor."Plot No";
          Purch.Street:=Vendor.Street;
          Purch."Nature of Business":=Vendor."Nature of Business";
          Purch."Current Trade Licence No":=Vendor."Current Trade Licence No";
          Purch."Trade Licence Expiry Date":=Vendor."Trade Licence Expiry Date";
          Purch."Max Value of Business":=Vendor."Max Value of Business";
          Purch."Preferred Bank Account Code":=Vendor."Preferred Bank Account Code";
          Purch."Business Type":=Vendor."Business Type";
          Purch."Nominal Capital LCY":=Vendor."Nominal Capital LCY";
          Purch."Issued Capital LCY":=Vendor."Issued Capital LCY";
           IFS.RESET;
        IFS.SETRANGE(Code,NOA."IFS Code");
        IF IFS.FINDSET THEN BEGIN
         //Purch.INIT;


         Purch."Bid Envelope Type":=IFS."Bid Envelop Type";
         Purch."Tender Description":=IFS."Tender Summary";
         Purch."Responsibility Center":=IFS."Responsibility Center";
         Purch.VALIDATE("Location Code",IFS."Location Code");
         Purch."Language Code":=IFS."Language Code";
         Purch.VALIDATE("Purchaser Code",IFS."Purchaser Code");
         Purch."Currency Code":=IFS."Currency Code";
        Purch."IFS Code":=NOA."IFS Code";
        Purch."Bid Charge Code":=IFS."Bid Charge Code";
        Purch."Bid Charge (LCY)":=IFS."Bid Charge (LCY)";
        Purch."Works Category":=IFS."Works Category";
        Purch."Engineer Estimate (LCY)":=IFS."Engineer Estimate (LCY)";
        Purch."Max Works Completion Duration":=IFS."Max Works Completion Duration";
        Purch."Max Works Kickoff Duration":=IFS."Max Works Kickoff Duration";
        Purch."Max Works Charter Duration":=IFS."Max Works Charter Duration";
        Purch.VALIDATE("Payment Terms Code",IFS."Payment Terms Code");
        Purch."Defects Liability Period":=IFS."Defects Liability Period";
        Purch."Daily Liquidated Dam Unit Cost":=IFS."Daily Liquidated Dam Unit Cost";
        Purch."Liquidated Damages Limit %":=IFS."Liquidated Damages Limit %";
        Purch."Payment Retention %":=IFS."Payment Retention %";
        Purch."Retention Amount Limit %":=IFS."Retention Amount Limit %";
        Purch."Min Interim Certificate Amount":=IFS."Min Interim Certificate Amount";
        END;
        CompanyInfo.GET;
        Purch."Procuring Entity (PE) Name":=CompanyInfo.Name;






        Purch.INSERT(TRUE);

            /*Purch2.RESET;
            Purch2.SETRANGE("No.",NOA."Awarded Bid No");
            IF Purch2.FINDSET THEN BEGIN
            Purch.COPY(NOA);
             //Purch.VALIDATE("Invitation For Supply No",NOA."IFS Code");
              Purch.MODIFY;
              END;*/
              PurchLines.RESET;
        PurchLines.SETRANGE("Document No.",Purch."No.");
        IF PurchLines.FINDSET THEN BEGIN
          PurchLines.DELETEALL;
          END;
            IFSLines.RESET;
        IFSLines.SETRANGE("Standard Purchase Code",NOA."IFS Code");
        IF IFSLines.FINDSET THEN BEGIN
          REPEAT

                  PurchLines.INIT;
                  PurchLines.VALIDATE("Document Type",PurchLines."Document Type"::"Blanket Order");
                  PurchLines.VALIDATE("Document No.",Purch."No.");
                  PurchLines.VALIDATE("Line No.",IFSLines."Line No.");
                  PurchLines.VALIDATE(Type,IFSLines.Type);
                  PurchLines.VALIDATE("No.",IFSLines."No.");
                  PurchLines.VALIDATE(Description,IFSLines.Description);
                  PurchLines.VALIDATE(Quantity,IFSLines.Quantity);
                  PurchLines.VALIDATE("Unit of Measure Code",IFSLines."Unit of Measure Code");
                  PurchLines.VALIDATE("Shortcut Dimension 1 Code",IFSLines."Shortcut Dimension 1 Code");
                  PurchLines.VALIDATE("Shortcut Dimension 2 Code",IFSLines."Shortcut Dimension 2 Code");
                  //PurchLines.VALIDATE("Variant Code",IFSLines."Variant Code");
                  PurchLines.VALIDATE("Dimension Set ID",IFSLines."Dimension Set ID");
                  PurchLines.VALIDATE("Item Category",IFSLines."Item Category");
                  IF PurchLines.INSERT(TRUE) THEN BEGIN
                  PurchLines.VALIDATE("No.",IFSLines."No.");
                  PurchLines.MODIFY;
        END;

         /* PurchLines.INIT;
         PurchLines."Document Type":=PurchLines."Document Type"::"Blanket Order";
          PurchLines."Document No.":=Purch."No.";
          PurchLines."Line No.":=IFSLines."Line No.";
          PurchLines."Buy-from Vendor No.":=Purch."Buy-from Vendor No.";
          PurchLines.Type:=IFSLines.Type;
          PurchLines."No.":=IFSLines."No.";
          //PurchLines."Location Code":=IFSLines.
          //PurchLines."Posting Group":=IFSLines
          PurchLines.VALIDATE(Description,IFSLines.Description);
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
          PurchLines.INSERT(TRUE);*/

          UNTIL IFSLines.NEXT=0;
          END;




          //END;

          PAGE.RUN(75284,Purch);
          END;
    end;

    procedure UnsealFinancialBid(BidOpeningRegister: Record "Bid Opening Register")
    var
        IFSDetails: Record "Standard Vendor Purchase Code";
        BidOpeningLines: Record "Bid Opening Register Line";
        Bids: Record "Purchase Header";
        BidsSecurity: Record "Bid_Contract Security Register";
    begin
        BidOpeningRegister.TESTFIELD("Opening Person 1");
        BidOpeningRegister.TESTFIELD("Opening Person 2");
        BidOpeningRegister.TESTFIELD("Opening Person 3");
        Bids.RESET;
        Bids.SETRANGE("Invitation For Supply No",BidOpeningRegister."IFS Code");
        Bids.SETRANGE("Document Type",Bids."Document Type"::Quote);
        Bids.SETRANGE("Passed Tech Evaluation",TRUE);
        IF Bids.FINDSET THEN BEGIN
          REPEAT


        BidOpeningLines.RESET;
        BidOpeningLines.SETRANGE("Bid No.",Bids."No.");
        BidOpeningLines.SETRANGE("IFS Code",BidOpeningRegister."IFS Code");
        BidOpeningLines.SETRANGE(Code,BidOpeningRegister.Code);
        IF NOT BidOpeningLines.FINDSET THEN BEGIN
          BidOpeningLines.INIT;
          BidOpeningLines.Code:=BidOpeningRegister.Code;
          BidOpeningLines."Vendor No.":=Bids."Buy-from Vendor No.";
          BidOpeningLines."IFS Code":=BidOpeningRegister."IFS Code";
          BidOpeningLines."Bidder Name":=Bids."Buy-from Vendor Name";
          BidOpeningLines."Bid No.":=Bids."No.";
          BidOpeningLines."External Bid Reference No":=BidOpeningRegister."IFS Code";
          BidsSecurity.RESET;
          BidsSecurity.SETRANGE("No.",Bids."No.");
          IF BidsSecurity.FINDSET THEN BEGIN
            IF BidsSecurity."Security Amount (LCY)">0 THEN
          BidOpeningLines."Valid Bid Security Provided":=TRUE;
          BidOpeningLines."Bid Security Issuer":=BidsSecurity."Issuer/Guarantor Name";
          BidOpeningLines."Bid Security Amount (LCY)":=BidsSecurity."Security Amount (LCY)";
          //MESSAGE('%1 %2',BidsSecurity."Security Amount (LCY)",BidsSecurity."Issuer/Guarantor Name");
          IF BidOpeningLines."Bid Security Amount (LCY)">=BidsSecurity."Security Amount (LCY)" THEN
          BidOpeningLines."Bid Security Amount Pass":=TRUE
          ELSE
          BidOpeningLines."Bid Security Amount Pass":=FALSE;
          END;
          Bids.CALCFIELDS(Bids."Amount Including VAT");
          BidOpeningLines."Total Tender Price (LCY)":=Bids."Amount Including VAT";
          //BidOpeningLines."Complete Bid Doc Submitted":=
          //BidOpeningLines."Late Bid":=
         // BidOpeningLines."Late Bid Submission Time":=
          BidOpeningLines."Bid Withdrawal Notice No.":=Bids."Withdrawal Notice No";
          //BidOpeningLines."Bid Modification Notice No.":=Bids.bid
          BidOpeningLines."Bid Withdrawal Notice No.":=Bids."Withdrawal Notice No";
          IF BidOpeningLines."Bid Modification Notice No."<>'' THEN
          BidOpeningLines."Bid Modification Exists":=TRUE
          ELSE
          BidOpeningLines."Bid Modification Exists":=FALSE;
          IF BidOpeningLines."Bid Withdrawal Notice No."<>'' THEN
          BidOpeningLines."Bid Withdrawal Exists":=TRUE
          ELSE
          BidOpeningLines."Bid Withdrawal Exists":=FALSE;
          //BidOpeningLines."Final Bid Opening Result":=
          //BidOpeningLines."Tender Opening Com Remarks":=
          BidOpeningLines.INSERT(TRUE);

          END;

        UNTIL Bids.NEXT=0;
        END;
          /*BidOpeningRegister.Posted:=TRUE;
          BidOpeningRegister."Posted By":=USERID;
          BidOpeningRegister."Posted Date":=TODAY;*/
    end;

    procedure FnSendSecretCodeOnIFSBidOpening(IFS: Record "Bid Opening Register")
    var
        SupplierReq: Record Contact;
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Company Information";
        Emp: Record Vendor;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        vend: Record Vendor;
        StartDate: Date;
        EndDAte: Date;
        EmailVerifier: Codeunit Payroll3;
        IsEmailValid: Boolean;
        PPayableSetup: Record "Procurement Setup";
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
        CompanyDetails: Text[250];
        SupplierDetails: Text[1000];
        SenderMessage: Text[1000];
        ProcNote: Text[1000];
        LoginDetails: Text[1000];
        PortalUser: Record "Dynasoft Portal User";
        Password: Text[50];
        ActivationDetails: Text[1000];
        RandomDigit: Text[50];
        IFSCommitteMembers: Record "Bid Opening Tender Committee";
        IFSTenderCommitte: Record "IFS Tender Committee";
        EvaluationRegister: Record "Bid Evaluation Register";
    begin
        ///Notifying Procurement Team on supplier Request

        IFSCommitteMembers.RESET;
        IFSCommitteMembers.SETRANGE("Document No.",IFS.Code);
        IF IFSCommitteMembers.FINDSET THEN BEGIN
          REPEAT
           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;

        /*UserSetup.RESET;
        UserSetup.SETRANGE("User ID",User1);
        IF UserSetup.FINDSET THEN*/
        RequesterEmail:=IFSCommitteMembers.Email;
        RequesterName:=IFSCommitteMembers."Member Name";

        Window.OPEN('Notifying the Sender...');

        WindowisOpen := TRUE;

        RandomDigit := CREATEGUID;
        RandomDigit := DELCHR(RandomDigit,'=','{}-01');
        RandomDigit := COPYSTR(RandomDigit,1,8);

        Counter:=Counter+1;

          Password:=RandomDigit;
          IF IFSCommitteMembers."Nominated Bid Opening"=IFSCommitteMembers."Nominated Bid Opening"::"Member 1" THEN
          IFSCommitteMembers."Opening Person 1":=Password
          ELSE IF IFSCommitteMembers."Nominated Bid Opening"=IFSCommitteMembers."Nominated Bid Opening"::"Member 2 " THEN
          IFSCommitteMembers."Opening Person 2":=Password
          ELSE IF IFSCommitteMembers."Nominated Bid Opening"=IFSCommitteMembers."Nominated Bid Opening"::"Member 3"  THEN
           IFSCommitteMembers."Opening Person 3":=Password
          ELSE IF IFSCommitteMembers."Nominated Bid Opening"=IFSCommitteMembers."Nominated Bid Opening"::"Member 4"  THEN
           IFSCommitteMembers."Opening Person 4":=Password;

        //Create message
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Default Proc Email Contact" = '' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
          CustEmail:=PPayableSetup."Default Proc Email Contact";

        CompanyDetails:='Procurement Officer,'+'<BR></BR>'+CompInfo.Name+'<BR></BR>'+CompInfo.Address+'<BR></BR>'+CompInfo."Address 2"+'<BR></BR>'+CompInfo.City;
        SenderMessage:='<BR>Please find below system Generated Bid Opening Secret code to be used in Process:</BR>'+'<BR></BR>';
        LoginDetails:='Password:'+Password;
        ActivationDetails:='<BR>Please fill the Secret Code on the Bid Opening to be able to proceed :' + FORMAT(IFSCommitteMembers."Nominated Bid Opening")  + '</BR>';

        IF CustEmail='' THEN
         EXIT;

        //MESSAGE:='This is to notify you that there has been a request for Registration ' +  SupplierRequest."No." + ' From Supplier'+ SupplierRequest.Name;
        emailhdr:='Bid Opening Activation (Bid Opening No:'+IFS.Code+')';

        cu400.Create(CustEmail, emailhdr, CompanyDetails+'<BR></BR>'+SenderMessage+SupplierDetails+LoginDetails+ActivationDetails, TRUE);

        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, RequesterEmail);

        cu400.AppendToBody(ProcNote);


        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;

         SLEEP(1000);
         Window.CLOSE;
         //IFS."Sent Cancellation Secret Code":=Password;
         IFSCommitteMembers.MODIFY(TRUE);
         UNTIL IFSCommitteMembers.NEXT=0;
         END;
    end;

    procedure SuggestPlannedPPSchedule(ProcPlan: Record "Procurement Plan")
    var
        PPPurchaseActivitySchedule: Record "PP Purchase Activity Schedule";
        PPActivities: Record "Procurement Activity Code";
        PPLines: Record "Procurement Plan Lines";
        LineNo: Integer;
    begin
        PPPurchaseActivitySchedule.RESET;
        IF PPPurchaseActivitySchedule.FINDLAST THEN
          LineNo:=PPPurchaseActivitySchedule."Line no";
        PPLines.RESET;
        PPLines.SETRANGE("Procurement Plan ID",ProcPlan.Code);
        IF PPLines.FINDSET THEN BEGIN
          REPEAT
          WITH PPActivities DO BEGIN
            PPPurchaseActivitySchedule.INIT;
            PPPurchaseActivitySchedule."Procurement Plan ID":=PPLines."Procurement Plan ID";
            PPPurchaseActivitySchedule."PP Entry":=PPLines."PP Line No";
            PPPurchaseActivitySchedule."Planning Category":=PPLines."Planning Category";
            PPPurchaseActivitySchedule."Line no":=LineNo+1;
            PPPurchaseActivitySchedule."Procurement Method":=PPLines."Procurement Method";
            PPPurchaseActivitySchedule."Activity Code":=PPActivities."Activity Code";
            PPPurchaseActivitySchedule."Solicitation Type":=PPLines."Solicitation Type";
            PPPurchaseActivitySchedule."Activity Description":=PPActivities.Description;
            PPPurchaseActivitySchedule.INSERT(TRUE);
            LineNo+=1;
            END;

        UNTIL PPLines.NEXT =0;
          END;
    end;

    procedure PostToConsolidatedPlan(Plan: Record "Procurement Plan")
    var
        PPEntry: Record "Procurement Plan Entry";
        FPPEntry: Record "Procurement Plan Entry";
        ProcurementPlanLines: Record "Procurement Plan Lines";
        LineNo: Integer;
    begin

        ProcurementPlanLines.RESET;
        IF ProcurementPlanLines.FINDLAST THEN
          LineNo:=ProcurementPlanLines."PP Line No"+1;

        FPPEntry.RESET;
        FPPEntry.SETRANGE("Procurement Plan ID",Plan.Code);
        FPPEntry.SETRANGE(Posted,FALSE);
        IF FPPEntry.FINDSET THEN BEGIN
          REPEAT
          ProcurementPlanLines.RESET;
          ProcurementPlanLines.SETRANGE("Procurement Plan ID",Plan."Consolidated Procurement Plan");
          ProcurementPlanLines.SETRANGE("Planning Category",FPPEntry."Planning Category");
          IF NOT ProcurementPlanLines.FINDSET THEN BEGIN
          ProcurementPlanLines.INIT;
          ProcurementPlanLines.VALIDATE(ProcurementPlanLines."Procurement Plan ID",FPPEntry."Procurement Plan ID");
          ProcurementPlanLines."PP Line No":=LineNo+1;
          ProcurementPlanLines.VALIDATE("Planning Category",FPPEntry."Planning Category");
          ProcurementPlanLines.VALIDATE("Procurement Type",FPPEntry."Procurement Type");
          ProcurementPlanLines.VALIDATE("Procurement Method",FPPEntry."Procurement Method");
          ProcurementPlanLines.VALIDATE("Primary Source of Funds",FPPEntry."Funding Source ID");
          ProcurementPlanLines.VALIDATE("Solicitation Type",FPPEntry."Solicitation Type");

           ProcurementPlanLines.INSERT(TRUE);
           LineNo+=1;
           END;
            PPEntry.INIT;
            PPEntry.TRANSFERFIELDS(FPPEntry);
            PPEntry."Procurement Plan ID":=Plan."Consolidated Procurement Plan";
            PPEntry.INSERT(TRUE);

          UNTIL FPPEntry.NEXT=0;
          MESSAGE('Posted Successfully');
          END;
    end;

    procedure PostDueDiligienceEvaluation(EvaluationHeader: Record "Bid Evaluation Register")
    var
        Bidevaluationscore: Record "Bid Evaluation Score Entry";
        BidSCoreGuide: Record "Bid Score Requirement";
        LineNo: Integer;
        IFSDetails: Record "Standard Vendor Purchase Code";
        ProcuremnetSetup: Record "Procurement Setup";
        IFS: Record "Standard Purchase Code";
        Bids: Record "Purchase Header";
    begin

        IF NOT ConfirmManagement.GetResponseOrDefault(Text001,TRUE) THEN
              EXIT;
        EvaluationHeader.TESTFIELD("IFS Code");
        EvaluationHeader.TESTFIELD("Bid No.");
        EvaluationHeader.TESTFIELD("Evaluation Date");
        EvaluationHeader.TESTFIELD("Evaluation Lead");
        //EvaluationHeader.TESTFIELD("Due Diligence Report ID");


        EvaluationHeader.Posted:=TRUE;
        EvaluationHeader."Posted By":=USERID;
        EvaluationHeader."Posted Date":=TODAY;
        EvaluationHeader."Due Dilgence Date":=EvaluationHeader."Evaluation Date";
        Bids.RESET;
        Bids.SETRANGE("No.",EvaluationHeader."Bid No.");
        Bids.SETRANGE("IFS Code",EvaluationHeader."IFS Code");
        IF Bids.FINDSET THEN BEGIN

          Bids."Due Dilgence Date":=EvaluationHeader."Evaluation Date";
          Bids."Due Diligence Rating":=EvaluationHeader."Due Diligence Rating";
          Bids."Due Diligence Report ID":=EvaluationHeader."Due Diligence Report ID";
          Bids."Due Diligence Voucher":=EvaluationHeader.Code;
          Bids.MODIFY;
          END;

            IFSDetails.RESET;
            IFSDetails.SETRANGE(Code,EvaluationHeader."IFS Code");
            IFSDetails.SETRANGE("Vendor No.",EvaluationHeader."Vendor No.");
            IF IFSDetails.FINDSET THEN BEGIN
              IFSDetails."Due Dilgence Date":=EvaluationHeader."Evaluation Date";
              IFSDetails."Due Diligence Rating":=EvaluationHeader."Due Diligence Rating";
              IFSDetails."Due Diligence Report ID":=EvaluationHeader."Due Diligence Report ID";
              IFSDetails."Due Diligence Voucher":=EvaluationHeader.Code;
              IFSDetails.MODIFY(TRUE);
            END;


            /*ProcuremnetSetup.GET;
            IF ProcuremnetSetup."Notify Committe Members"=TRUE THEN
            FnSendBidEvaluationNotification(EvaluationHeader);*/

           IFS.RESET;
           IFS.SETRANGE(Code,EvaluationHeader."IFS Code");
           IF IFS.FINDSET THEN BEGIN
             IFS."Document Status":=IFS."Document Status"::Evaluation;
             IFS.MODIFY;
             END;
    end;
}
