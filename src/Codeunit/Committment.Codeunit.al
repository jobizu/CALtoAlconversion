codeunit 57001 Committment
{

    trigger OnRun()
    begin
    end;

    var
        UncommittmentDate: Date;
        Text000: Label 'The imprest is not fully approved';
        Text001: Label 'Please insert the imprest date';
        Text002: Label 'Line No %1 has been commited';
        Text003: Label 'You have Exceeded Budget for G/L Account No %1 By %2 Budget Available %3 CommittedAmount %4';
        Text004: Label 'Items Committed Successfully and the balance is %1';
        Text005: Label 'Payment Voucher No %1 has been successfully created';
        Text006: Label 'Petty Cash No %1 has been successfully created';
        Text007: Label 'Please insert the petty cash date';

    procedure LPOCommittment(var PurchHeader: Record "Purchase Header")
    var
        PurchaseLines: Record "Purchase Line";
        Committments: Record "Committment Entries";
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
        CommitmentEntries: Record "Committment Entries";
        CommittedAmount: Decimal;
        Vendor: Record Vendor;
        CashMgt: Record "Cash Management Setup";
    begin

        PurchaseLines.RESET;
        PurchaseLines.SETRANGE(PurchaseLines."Document No.",PurchHeader."No.");
        PurchaseLines.SETRANGE(PurchaseLines."Document Type",PurchaseLines."Document Type"::Order);
         IF PurchaseLines.FINDFIRST THEN BEGIN
           IF Committments.FINDLAST THEN
             EntryNo:=Committments."Entry No";
           REPEAT
             Committments.INIT;
             Committments."Commitment No":=PurchHeader."No.";
             Committments."Commitment Type":=Committments."Commitment Type"::Committed;
             PurchHeader.VALIDATE("Order Date");
             IF PurchHeader."Order Date"=0D THEN
             ERROR('Please enter the order date');
             Committments."Commitment Date":=PurchHeader."Order Date";
             Committments."Global Dimension 1":=PurchaseLines."Shortcut Dimension 1 Code";
             Committments."Global Dimension 2":=PurchaseLines."Shortcut Dimension 2 Code";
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
                   Committments.Account:=InventoryAccount;
             END;
             PurchaseLines.Type::"G/L Account":
             BEGIN
              Committments.Account:=PurchaseLines."No.";
             END;
             PurchaseLines.Type::"Fixed Asset":
             BEGIN
               IF FixedAssetPG.GET(PurchaseLines."Posting Group") THEN BEGIN
                  FixedAssetPG.TESTFIELD("Acquisition Cost Account");
               AcquisitionAccount:=FixedAssetPG."Acquisition Cost Account";
               Committments.Account:=AcquisitionAccount;
               END;
             END;
             END;
            Committments."Committed Amount":=PurchaseLines."Line Amount";
            //Confirm the Amount to be issued does not exceed the budget and amount Committed
             //Get Budget for the G/L
             CashMgt.GET;
             GLAccount.SETFILTER(GLAccount."Budget Filter",CashMgt."Current Budget");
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
            GLAccount.SETRANGE(GLAccount."Date Filter",CashMgt."Current Budget Start Date",PurchHeader."Order Date");
             IF GLAccount.FIND('-') THEN BEGIN
              GLAccount.CALCFIELDS(GLAccount."Budgeted Amount",GLAccount."Net Change");
              BudgetAmount:=GLAccount."Budgeted Amount";
              Expenses:=GLAccount."Net Change";
              BudgetAvailable:=GLAccount."Budgeted Amount"-GLAccount."Net Change";
             END;
          //Get committed Amount
          CommittedAmount:=0;
          CommitmentEntries.RESET;
          CommitmentEntries.SETCURRENTKEY(CommitmentEntries.Account);
          IF PurchaseLines.Type=PurchaseLines.Type::Item THEN
           CommitmentEntries.SETRANGE(CommitmentEntries.Account,InventoryAccount);
          IF PurchaseLines.Type=PurchaseLines.Type::"G/L Account" THEN
           CommitmentEntries.SETRANGE(CommitmentEntries.Account,PurchaseLines."No.");
          IF PurchaseLines.Type=PurchaseLines.Type::"Fixed Asset" THEN
           CommitmentEntries.SETRANGE(CommitmentEntries.Account,AcquisitionAccount);
          CommitmentEntries.SETRANGE(CommitmentEntries."Commitment Date",CashMgt."Current Budget Start Date",
                                     PurchHeader."Order Date");
          CommitmentEntries.CALCSUMS(CommitmentEntries."Committed Amount");
          CommittedAmount:=CommitmentEntries."Committed Amount";
          IF LineCommitted(PurchHeader."No.",PurchaseLines."No.",PurchaseLines."Line No.")THEN
             MESSAGE('Line No %1 has been commited',PurchaseLines."Line No.")
          ELSE

          IF CommittedAmount+PurchaseLines."Line Amount">BudgetAvailable THEN
             ERROR('You have Exceeded Budget for G/L Account No %1 By %2 Budget Available %3 CommittedAmount %4'
             ,Committments.Account,
             ABS(BudgetAvailable-(CommittedAmount+PurchaseLines."Line Amount")),BudgetAvailable,CommittedAmount);

            Committments.User:=USERID;
            Committments."Document No":=PurchHeader."No.";
            Committments.No:=PurchaseLines."No.";
            Committments."Line No.":=PurchaseLines."Line No.";
            Committments."Account Type":=Committments."Account Type"::Vendor;
            Committments."Account No.":=PurchaseLines."Buy-from Vendor No.";
            IF Vendor.GET(PurchaseLines."Buy-from Vendor No.") THEN
            Committments."Account Name":=Vendor.Name;
            Committments.Description:=PurchaseLines.Description;

            //Check whether line is committed.
           IF NOT LineCommitted(PurchHeader."No.",PurchaseLines."No.",PurchaseLines."Line No.")THEN BEGIN
                EntryNo:=EntryNo+1;
                Committments."Entry No":=EntryNo;
                Committments.INSERT;
                //PurchaseLines.Committed:=TRUE;
                PurchaseLines.MODIFY;
            END;
           UNTIL PurchaseLines.NEXT=0;
           END;
           MESSAGE('Items Committed Successfully and the balance is %1',
           ABS(BudgetAvailable-(CommittedAmount+PurchaseLines."Line Amount")));
    end;

    procedure LineCommitted(var CommittmentNo: Code[20]; var No: Code[20]; var LineNo: Integer) Exists: Boolean
    var
        Committed: Record "Committment Entries";
    begin
        Exists:=FALSE;
        Committed.RESET;
        Committed.SETRANGE(Committed."Commitment No",CommittmentNo);
        Committed.SETRANGE(Committed.No,No);
        Committed.SETRANGE(Committed."Line No.",LineNo);
        IF Committed.FIND('-') THEN
        Exists:=TRUE;
    end;

    procedure ImprestCommittment(var ImprestHeader: Record Payments)
    var
        ImprestLines: Record "Imprest Lines";
        Committments: Record "Committment Entries";
        EntryNo: Integer;
        BudgetAmount: Decimal;
        Expenses: Decimal;
        BudgetAvailable: Decimal;
        CommittedAmount: Decimal;
        CommitmentEntries: Record "Committment Entries";
        GenLedSetup: Record "General Ledger Setup";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        CashMgt: Record "Cash Management Setup";
    begin

        IF ImprestHeader.Status<>ImprestHeader.Status::Released THEN
            ERROR(Text000);
            ImprestLines.SETRANGE(ImprestLines.No,ImprestHeader."No.");
            IF ImprestLines.FINDFIRST THEN BEGIN
              IF Committments.FINDLAST THEN
                EntryNo:=Committments."Entry No";
              REPEAT
                Committments.INIT;
                Committments."Commitment No":=ImprestHeader."No.";
                Committments."Commitment Type":=Committments."Commitment Type"::Committed;
                ImprestHeader.TESTFIELD(Date);
                Committments."Commitment Date":=ImprestHeader.Date;
                Committments."Global Dimension 1":=ImprestLines."Global Dimension 1 Code";
                Committments."Global Dimension 2":=ImprestLines."Global Dimension 2 Code";
                Committments.Account:=ImprestLines."Account No.";
                Committments."Committed Amount":=ImprestLines.Amount;

               //Confirm the Amount to be issued does not exceed the budget and amount Committed
                //Get Budget for the G/L
                CashMgt.GET;
                GLAccount.SETFILTER(GLAccount."Budget Filter",CashMgt."Current Budget");
                GLAccount.SETRANGE(GLAccount."No.",ImprestLines."Account No.");
                //Get budget amount avaliable
                GLAccount.SETRANGE(GLAccount."Date Filter",CashMgt."Current Budget Start Date",ImprestHeader.Date);
                IF GLAccount.FIND('-') THEN BEGIN
                 GLAccount.CALCFIELDS(GLAccount."Budgeted Amount",GLAccount."Net Change");
                 BudgetAmount:=GLAccount."Budgeted Amount";
                 Expenses:=GLAccount."Net Change";
                 BudgetAvailable:=GLAccount."Budgeted Amount"-GLAccount."Net Change";
                END;
             //Get committed Amount
             CommittedAmount:=0;
             CommitmentEntries.RESET;
             CommitmentEntries.SETCURRENTKEY(CommitmentEntries.Account);
             CommitmentEntries.SETRANGE(CommitmentEntries.Account,ImprestLines."Account No.");
             IF ImprestHeader.Date=0D THEN
                ERROR(Text001);
             CommitmentEntries.SETRANGE(CommitmentEntries."Commitment Date",CashMgt."Current Budget Start Date",
                                        ImprestHeader.Date);
             CommitmentEntries.CALCSUMS(CommitmentEntries."Committed Amount");
             CommittedAmount:=CommitmentEntries."Committed Amount";
             IF LineCommitted(ImprestHeader."No.",ImprestLines."Account No.",ImprestLines."Line No")THEN
                MESSAGE(Text002,ImprestLines."Line No")
             ELSE BEGIN
               CashMgt.GET;
               IF CashMgt."Check for Committment" THEN
             IF CommittedAmount+ImprestLines.Amount>BudgetAvailable THEN
                ERROR(Text003
               ,Committments.Account,
                ABS(BudgetAvailable-(CommittedAmount+ImprestLines.Amount)),BudgetAvailable,CommittedAmount);
             END;
               Committments.User:=USERID;
               Committments."Document No":=ImprestHeader."No.";
               Committments.No:=ImprestLines."Account No.";
               Committments."Line No.":=ImprestLines."Line No";
               Committments."Account Type":=Committments."Account Type"::Customer;
               Committments."Account No.":=ImprestHeader."Account No.";
               IF Customer.GET(ImprestHeader."Account No.") THEN
               Committments."Account Name":=Customer.Name;
               CommitmentEntries.Description:=ImprestLines.Description;
               //Check whether line is committed.
              IF NOT LineCommitted(ImprestHeader."No.",ImprestLines."Account No.",ImprestLines."Line No")THEN BEGIN
                   EntryNo:=EntryNo+1;
                   Committments."Entry No":=EntryNo;
                   Committments.INSERT;
                   ImprestLines.Committed:=TRUE;
                   ImprestLines.MODIFY;
               END;
              UNTIL ImprestLines.NEXT=0;
              END;
              MESSAGE(Text004,
              ABS(BudgetAvailable-(CommittedAmount+ImprestLines.Amount)));
              CreatePV(ImprestHeader);
    end;

    procedure ReverseLPOCommittment(var PurchHeader: Record "Purchase Header")
    var
        Committment: Record "Committment Entries";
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
        IF CONFIRM('Are you sure you want to reverse the committed entries for Order no '+PurchHeader."No."+'?',FALSE)=TRUE THEN BEGIN
           Committment.RESET;
           Committment.SETRANGE(Committment."Commitment No",PurchHeader."No.");
           IF Committment.FIND('-') THEN BEGIN
              Committment.DELETEALL;
           END;
           PurchLine.RESET;
           PurchLine.SETRANGE(PurchLine."Document Type",PurchLine."Document Type"::Order);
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
                Committment."Commitment Type":=Committment."Commitment Type"::Reversal;
                Committment."Commitment Date":=PurchLine."Order Date";
                //Dimensions
                Committment."Global Dimension 1":=PurchLine."Shortcut Dimension 1 Code";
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
                      Committment.Account:=InventoryAccount;
                END;
                PurchLine.Type::"G/L Account":
                BEGIN
                 Committment.Account:=PurchLine."No.";
                END;
                PurchLine.Type::"Fixed Asset":
                BEGIN
                  FixedAsset.RESET;
                  FixedAsset.GET(PurchLine."No.");
                  FixedAssetPG.GET(FixedAsset."FA Posting Group");
                  AcquisitionAccount:=FixedAssetPG."Acquisition Cost Account";
                  Committment.Account:=AcquisitionAccount;
                END;
                END;
               Committment."Committed Amount":=-PurchLine."Line Amount";

               Committment.User:=USERID;
               Committment."Document No":=PurchHeader."No.";
               Committment.No:=PurchLine."No.";
               Committment."Account Type":=Committment."Account Type"::Vendor;
               Committment."Account No.":=PurchLine."Buy-from Vendor No.";
               IF Vendor.GET(PurchLine."Buy-from Vendor No.") THEN
               Committment."Account Name":=Vendor.Name;
               Committment.Description:=PurchLine.Description;

               Committment.INSERT;

            //Mark entries as uncommited
            //PurchLine.Committed:=FALSE;
            PurchLine.MODIFY;
            END;

            UNTIL PurchLine.NEXT=0;
            END;
           MESSAGE('Committed entries for Order No %1 Have been reversed Successfully',PurchHeader."No.");
        END;
    end;

    procedure ReverseImprestCommittment(var ImprestHeader: Record Payments)
    var
        Committment: Record "Committment Entries";
        ImprestLine: Record "Imprest Lines";
        EntryNo: Integer;
    begin
        IF CONFIRM('Are you sure you want to reverse the committed entries for Imprest no '+ImprestHeader."No."+'?',FALSE)=TRUE THEN BEGIN
           Committment.RESET;
           Committment.SETRANGE(Committment."Commitment No",ImprestHeader."No.");
           IF Committment.FIND('-') THEN BEGIN
              Committment.DELETEALL;
           END;
           ImprestLine.RESET;
           ImprestLine.SETRANGE(ImprestLine.No,ImprestHeader."No.");
           IF ImprestLine.FINDFIRST THEN BEGIN
              IF Committment.FINDLAST THEN
                EntryNo:=Committment."Entry No";
            REPEAT

             //Insert reversal entries into the committment table
              IF LineCommitted(ImprestHeader."No.",ImprestLine."Account No.",ImprestLine."Line No") THEN BEGIN
                Committment.INIT;
                Committment."Commitment No":=ImprestHeader."No.";
                Committment."Commitment Type":=Committment."Commitment Type"::Reversal;
                Committment."Commitment Date":=ImprestHeader.Date;
                Committment."Global Dimension 1":=ImprestLine."Global Dimension 1 Code";
                Committment."Global Dimension 2":=ImprestLine."Global Dimension 2 Code";
                Committment.Account:=ImprestLine."Account No.";
                Committment."Committed Amount":=-ImprestLine.Amount;
                Committment.User:=USERID;
                Committment."Document No":=ImprestHeader."No.";
                Committment.No:=ImprestLine."Account No.";
                Committment."Line No.":=ImprestLine."Line No";
                EntryNo:=EntryNo+1;
                Committment."Entry No":=EntryNo;
                Committment.INSERT;


             //Mark imprest lines entries as uncommited
             ImprestLine.Committed:=FALSE;
             ImprestLine.MODIFY;
             END;
             UNTIL ImprestLine.NEXT=0;
            END;
            MESSAGE('Committed entries for Imprest No %1 Have been reversed Successfully',ImprestHeader."No.");
        END;
    end;

    procedure UncommitLPO(var PurchHeader: Record "Purchase Header")
    var
        Committment: Record "Committment Entries";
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
        //Post Reversals to committment entries
           PurchLine.RESET;
           PurchLine.SETRANGE(PurchLine."Document Type",PurchLine."Document Type"::Order);
           PurchLine.SETRANGE(PurchLine."Document No.",PurchHeader."No.");
           IF PurchLine.FIND('-') THEN BEGIN
            IF Committment.FIND('+') THEN
               EntryNo:=Committment."Entry No";
               EntryNo:=EntryNo+1;

                 Committment.RESET;
                 Committment.SETRANGE(Committment."Commitment No",PurchHeader."No.");
                 Committment.SETRANGE(Committment."Commitment Type",Committment."Commitment Type"::Committed);
                 IF Committment.FIND('-') THEN
                 UncommittmentDate:=Committment."Commitment Date";

              REPEAT
              IF LineCommitted(PurchHeader."No.",PurchLine."No.",PurchLine."Line No.") THEN BEGIN
                Committment.INIT;
                Committment."Entry No":=EntryNo;
                Committment."Commitment No":=PurchHeader."No.";
                Committment."Commitment Type":=Committment."Commitment Type"::Reversal;
                //Insert the same
                Committment."Commitment Date":=UncommittmentDate;
                Committment."Uncommittment Date":=PurchLine."Order Date";
                //Dimensions
                Committment."Global Dimension 1":=PurchLine."Shortcut Dimension 1 Code";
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
                      Committment.Account:=InventoryAccount;
                END;
                PurchLine.Type::"G/L Account":
                BEGIN
                 Committment.Account:=PurchLine."No.";
                END;
                PurchLine.Type::"Fixed Asset":
                BEGIN
                  FixedAsset.RESET;
                  FixedAsset.GET(PurchLine."No.");
                  FixedAssetPG.GET(FixedAsset."FA Posting Group");
                  AcquisitionAccount:=FixedAssetPG."Acquisition Cost Account";
                  Committment.Account:=AcquisitionAccount;
                END;
                END;
               Committment."Committed Amount":=-PurchLine."Line Amount";
               Committment.User:=USERID;
               Committment."Document No":=PurchHeader."No.";
               Committment.No:=PurchLine."No.";
               Committment."Line No.":=PurchLine."Line No.";
               Committment."Account Type":=Committment."Account Type"::Vendor;
               Committment."Account No.":=PurchLine."Buy-from Vendor No.";
               IF Vendor.GET(PurchLine."Buy-from Vendor No.") THEN
               Committment."Account Name":=Vendor.Name;
               Committment.Description:=PurchLine.Description;

               Committment.INSERT;
            END;
            UNTIL PurchLine.NEXT=0;
          END;
          //End Post Reversal to Committment entries

        //Note LPO Uncommittment.
    end;

    procedure UncommitImprest(var ImprestHeader: Record Payments)
    var
        ImprestLines: Record "Imprest Lines";
        Committments: Record "Committment Entries";
        EntryNo: Integer;
        CSetup: Record "Cash Management Setup";
    begin
        ImprestLines.SETRANGE(ImprestLines.No,ImprestHeader."No.");
            IF ImprestLines.FINDFIRST THEN BEGIN
              IF Committments.FINDLAST THEN
                EntryNo:=Committments."Entry No";

                 Committments.RESET;
                 Committments.SETRANGE(Committments."Commitment No",ImprestHeader."No.");
                 Committments.SETRANGE(Committments."Commitment Type",Committments."Commitment Type"::Committed);
                 IF Committments.FIND('-') THEN
                UncommittmentDate:=Committments."Commitment Date";

             REPEAT
              IF LineCommitted(ImprestHeader."No.",ImprestLines."Account No.",ImprestLines."Line No") THEN BEGIN
                Committments.INIT;
                Committments."Commitment No":=ImprestHeader."No.";
                Committments."Commitment Type":=Committments."Commitment Type"::Reversal;
                //Insert same Commitment Date
                Committments."Commitment Date":=UncommittmentDate;
                Committments."Uncommittment Date":=ImprestHeader.Date;

                Committments."Global Dimension 1":=ImprestLines."Global Dimension 1 Code";
                Committments."Global Dimension 2":=ImprestLines."Global Dimension 2 Code";
                Committments.Account:=ImprestLines."Account No.";
                Committments."Committed Amount":=-LastCommittment(ImprestHeader."No.",ImprestLines."Account No.",ImprestLines."Line No");
                Committments.User:=USERID;
                Committments."Document No":=ImprestHeader."No.";
                Committments.No:=ImprestLines."Account No.";
                Committments."Line No.":=ImprestLines."Line No";
                EntryNo:=EntryNo+1;
                Committments."Entry No":=EntryNo;
                Committments.INSERT;
              END;
              UNTIL ImprestLines.NEXT=0;
              END;
    end;

    procedure CreatePV(var ImprestHeader: Record Payments)
    var
        ImprestLines: Record "Imprest Lines";
        PVLines: Record "PV Lines";
        LineNo: Integer;
        CSetup: Record "Cash Management Setup";
        PettyCashLines: Record "Petty Cash Lines";
    begin
           //Check whether the petty cash Limt has been exceeded or not
           CSetup.GET;
           CSetup.TESTFIELD("Imprest Limit");
           ImprestHeader.CALCFIELDS("Imprest Amount");
           IF ImprestHeader."Imprest Amount">CSetup."Imprest Limit" THEN BEGIN
           //Create a PV
           ImprestLines.SETRANGE(ImprestLines.No,ImprestHeader."No.");
           IF ImprestLines.FINDFIRST THEN BEGIN
              REPEAT
               PVLines.INIT;
               PVLines.No:=ImprestHeader."No.";
               PVLines."Line No":=ImprestLines."Line No";
               PVLines.Date:=ImprestHeader.Date;
               PVLines."Account Type":=ImprestLines."Account Type";
               PVLines."Account No":=ImprestLines."Account No.";
               PVLines."Account Name":=ImprestLines."Account Name";
               PVLines.Description:=ImprestLines.Description;
               PVLines.Amount:=ImprestLines.Amount;
               PVLines.VALIDATE(Amount);
               PVLines."Shortcut Dimension 1 Code":=ImprestLines."Global Dimension 1 Code";
               PVLines."Shortcut Dimension 2 Code":=ImprestLines."Global Dimension 2 Code";
               IF NOT PVLines.GET(PVLines.No,PVLines."Line No") THEN
               PVLines.INSERT;
              UNTIL
               ImprestLines.NEXT=0;
             END;
        ImprestHeader."Payment Type":=ImprestHeader."Payment Type"::"Payment Voucher";
        ImprestHeader."Original Document":=ImprestHeader."Original Document"::Imprest;
        ImprestHeader.Status:=ImprestHeader.Status::Released;
        ImprestHeader."PV Creation DateTime":=CREATEDATETIME(TODAY,TIME);
        ImprestHeader."PV Creator ID":=USERID;
        ImprestHeader.MODIFY(TRUE);
        MESSAGE(Text005,ImprestHeader."No.");
        END ELSE BEGIN
        //Create a petty cash
           ImprestLines.SETRANGE(ImprestLines.No,ImprestHeader."No.");
           IF ImprestLines.FINDFIRST THEN BEGIN
              REPEAT
              PettyCashLines.INIT;
              PettyCashLines.No:=ImprestHeader."No.";
              PettyCashLines."Line No":=ImprestLines."Line No";
              PettyCashLines."Account Type":=ImprestLines."Account Type";
              PettyCashLines."Account No":=ImprestLines."Account No.";
              PettyCashLines."Account Name":=ImprestLines."Account Name";
              PettyCashLines.Description:=ImprestLines.Description;
              PettyCashLines.Amount:=ImprestLines.Amount;
              PettyCashLines."Global Dimension 1 Code":=ImprestLines."Global Dimension 1 Code";
              PettyCashLines."Global Dimension 2 Code":=ImprestLines."Global Dimension 2 Code";
              IF NOT PettyCashLines.GET(PettyCashLines.No,PettyCashLines."Line No") THEN
              PettyCashLines.INSERT;
              UNTIL
               ImprestLines.NEXT=0;
           END;
        ImprestHeader."Payment Type":=ImprestHeader."Payment Type"::"Petty Cash";
        ImprestHeader."Original Document":=ImprestHeader."Original Document"::Imprest;
        ImprestHeader.Status:=ImprestHeader.Status::Released;
        ImprestHeader."PV Creation DateTime":=CREATEDATETIME(TODAY,TIME);
        ImprestHeader."PV Creator ID":=USERID;
        ImprestHeader.MODIFY(TRUE);
        MESSAGE(Text006,ImprestHeader."No.");
        END;
    end;

    procedure LastCommittment(var CommittmentNo: Code[20]; var No: Code[20]; var LineNo: Integer) CommittmentAmt: Decimal
    var
        Committed: Record "Committment Entries";
    begin
        Committed.RESET;
        Committed.SETRANGE(Committed."Commitment No",CommittmentNo);
        Committed.SETRANGE(Committed.No,No);
        Committed.SETRANGE(Committed."Line No.",LineNo);
        IF Committed.FIND('-') THEN
        EXIT(Committed."Committed Amount");
    end;

    procedure PettyCashCommittment(PettyCash: Record Payments)
    var
        PettyCashLines: Record "Petty Cash Lines";
        Committments: Record "Committment Entries";
        EntryNo: Integer;
        BudgetAmount: Decimal;
        Expenses: Decimal;
        BudgetAvailable: Decimal;
        CommittedAmount: Decimal;
        CommitmentEntries: Record "Committment Entries";
        GenLedSetup: Record "General Ledger Setup";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        CashMgt: Record "Cash Management Setup";
    begin
        /*
        IF PettyCash.Status<>PettyCash.Status::Released THEN
            ERROR('The petty cash voucher is not fully approved');
        */   PettyCashLines.RESET;
            PettyCashLines.SETRANGE(No,PettyCash."No.");
            PettyCashLines.SETRANGE("Account Type",PettyCashLines."Account Type"::"G/L Account");
            IF PettyCashLines.FINDFIRST THEN BEGIN
              IF Committments.FINDLAST THEN
                EntryNo:=Committments."Entry No";
              REPEAT
                Committments.INIT;
                Committments."Commitment No":=PettyCash."No.";
                Committments."Commitment Type":=Committments."Commitment Type"::Committed;
                PettyCash.TESTFIELD(Date);
                Committments."Commitment Date":=PettyCash.Date;
                Committments."Global Dimension 1":=PettyCashLines."Global Dimension 1 Code";
                Committments."Global Dimension 2":=PettyCashLines."Global Dimension 2 Code";
                Committments.Account:=PettyCashLines."Account No";
                Committments."Committed Amount":=PettyCashLines.Amount;

               //Confirm the Amount to be issued does not exceed the budget and amount Committed
                //Get Budget for the G/L
                CashMgt.GET;
                GLAccount.SETFILTER(GLAccount."Budget Filter",CashMgt."Current Budget");
                GLAccount.SETRANGE(GLAccount."No.",PettyCashLines."Account No");
                //Get budget amount avaliable
                GLAccount.SETRANGE(GLAccount."Date Filter",CashMgt."Current Budget Start Date",PettyCash.Date);
                IF GLAccount.FIND('-') THEN BEGIN
                 GLAccount.CALCFIELDS(GLAccount."Budgeted Amount",GLAccount."Net Change");
                 BudgetAmount:=GLAccount."Budgeted Amount";
                 Expenses:=GLAccount."Net Change";
                 BudgetAvailable:=GLAccount."Budgeted Amount"-GLAccount."Net Change";
                END;
             //Get committed Amount
             CommittedAmount:=0;
             CommitmentEntries.RESET;
             CommitmentEntries.SETCURRENTKEY(CommitmentEntries.Account);
             CommitmentEntries.SETRANGE(CommitmentEntries.Account,PettyCashLines."Account No");
             IF PettyCash.Date=0D THEN
                ERROR(Text007);
             CommitmentEntries.SETRANGE(CommitmentEntries."Commitment Date",CashMgt."Current Budget Start Date",
                                        PettyCash.Date);
             CommitmentEntries.CALCSUMS(CommitmentEntries."Committed Amount");
             CommittedAmount:=CommitmentEntries."Committed Amount";
             IF LineCommitted(PettyCash."No.",PettyCashLines."Account No",PettyCashLines."Line No")THEN
                MESSAGE(Text002,PettyCashLines."Line No")
             ELSE
             IF CommittedAmount+PettyCashLines.Amount>BudgetAvailable THEN
                ERROR(Text003
               ,Committments.Account,
                ABS(BudgetAvailable-(CommittedAmount+PettyCashLines.Amount)),BudgetAvailable,CommittedAmount);

               Committments.User:=USERID;
               Committments."Document No":=PettyCash."No.";
               Committments.No:=PettyCashLines."Account No";
               Committments."Line No.":=PettyCashLines."Line No";
               Committments."Account Type":=Committments."Account Type"::Customer;
               Committments."Account No.":=PettyCash."Account No.";
               IF GLAccount.GET(PettyCash."Account No.") THEN
               Committments."Account Name":=GLAccount.Name;
               CommitmentEntries.Description:=PettyCashLines.Description;
               //Check whether line is committed.
              IF NOT LineCommitted(PettyCash."No.",PettyCashLines."Account No",PettyCashLines."Line No")THEN BEGIN
                   EntryNo:=EntryNo+1;
                   Committments."Entry No":=EntryNo;
                   Committments.INSERT;
                   PettyCashLines.Committed:=TRUE;
                   PettyCashLines.MODIFY;
               END;
              UNTIL PettyCashLines.NEXT=0;
              END;
              MESSAGE(Text004,
              ABS(BudgetAvailable-(CommittedAmount+PettyCashLines.Amount)));
    end;

    procedure ReversePettyCashCommittment(var PettyCash: Record Payments)
    var
        Committment: Record "Committment Entries";
        PettyCashLine: Record "Petty Cash Lines";
        EntryNo: Integer;
    begin
        IF CONFIRM('Are you sure you want to reverse the committed entries for Petty Cash no '+PettyCash."No."+'?',FALSE)=TRUE THEN BEGIN
           Committment.RESET;
           Committment.SETRANGE(Committment."Commitment No",PettyCash."No.");
           IF Committment.FIND('-') THEN BEGIN
              Committment.DELETEALL;
           END;
           PettyCashLine.RESET;
           PettyCashLine.SETRANGE(No,PettyCash."No.");
           IF PettyCashLine.FINDFIRST THEN BEGIN
              IF Committment.FINDLAST THEN
                EntryNo:=Committment."Entry No";
            REPEAT

             //Insert reversal entries into the committment table
              IF LineCommitted(PettyCash."No.",PettyCashLine."Account No",PettyCashLine."Line No") THEN BEGIN
                Committment.INIT;
                Committment."Commitment No":=PettyCash."No.";
                Committment."Commitment Type":=Committment."Commitment Type"::Reversal;
                Committment."Commitment Date":=PettyCash.Date;
                Committment."Global Dimension 1":=PettyCashLine."Global Dimension 1 Code";
                Committment."Global Dimension 2":=PettyCashLine."Global Dimension 2 Code";
                Committment.Account:=PettyCashLine."Account No";
                Committment."Committed Amount":=-PettyCashLine.Amount;
                Committment.User:=USERID;
                Committment."Document No":=PettyCash."No.";
                Committment.No:=PettyCashLine."Account No";
                Committment."Line No.":=PettyCashLine."Line No";
                EntryNo:=EntryNo+1;
                Committment."Entry No":=EntryNo;
                Committment.INSERT;


             //Mark imprest lines entries as uncommited
             PettyCashLine.Committed:=FALSE;
             PettyCashLine.MODIFY;
             END;
             UNTIL PettyCashLine.NEXT=0;
            END;
            MESSAGE('Committed entries for Petty Cash No %1 Have been reversed Successfully',PettyCash."No.");
        END;
    end;

    procedure UncommitPettyCash(var PettyCash: Record Payments)
    var
        PettyCashLines: Record "Petty Cash Lines";
        Committments: Record "Committment Entries";
        EntryNo: Integer;
        CSetup: Record "Cash Management Setup";
    begin
        PettyCashLines.SETRANGE(No,PettyCash."No.");
            IF PettyCashLines.FINDFIRST THEN BEGIN
              IF Committments.FINDLAST THEN
                EntryNo:=Committments."Entry No";

                 Committments.RESET;
                 Committments.SETRANGE(Committments."Commitment No",PettyCash."No.");
                 Committments.SETRANGE(Committments."Commitment Type",Committments."Commitment Type"::Committed);
                 IF Committments.FIND('-') THEN
                UncommittmentDate:=Committments."Commitment Date";

             REPEAT
              IF LineCommitted(PettyCash."No.",PettyCashLines."Account No",PettyCashLines."Line No") THEN BEGIN
                Committments.INIT;
                Committments."Commitment No":=PettyCash."No.";
                Committments."Commitment Type":=Committments."Commitment Type"::Reversal;
                //Insert same Commitment Date
                Committments."Commitment Date":=UncommittmentDate;
                Committments."Uncommittment Date":=PettyCash.Date;

                Committments."Global Dimension 1":=PettyCashLines."Global Dimension 1 Code";
                Committments."Global Dimension 2":=PettyCashLines."Global Dimension 2 Code";
                Committments.Account:=PettyCashLines."Account No";
                Committments."Committed Amount":=-LastCommittment(PettyCash."No.",PettyCashLines."Account No",PettyCashLines."Line No");
                Committments.User:=USERID;
                Committments."Document No":=PettyCash."No.";
                Committments.No:=PettyCashLines."Account No";
                Committments."Line No.":=PettyCashLines."Line No";
                EntryNo:=EntryNo+1;
                Committments."Entry No":=EntryNo;
                Committments.INSERT;
              END;
              UNTIL PettyCashLines.NEXT=0;
              END;
    end;

    procedure CheckPVCommittment(PV: Record Payments)
    var
        PVLines: Record "PV Lines";
        Committments: Record "Committment Entries";
        EntryNo: Integer;
        BudgetAmount: Decimal;
        Expenses: Decimal;
        BudgetAvailable: Decimal;
        CommittedAmount: Decimal;
        CommitmentEntries: Record "Committment Entries";
        GenLedSetup: Record "General Ledger Setup";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        CashMgt: Record "Cash Management Setup";
    begin
        PVLines.RESET;
        PVLines.SETRANGE(No,PV."No.");
        PVLines.SETRANGE("Account Type",PVLines."Account Type"::"G/L Account");
         IF PVLines.FIND('-') THEN BEGIN
           REPEAT
            //Confirm the Amount to be issued does not exceed the budget and amount Committed
             //Get Budget for the G/L
             CashMgt.GET;
             GLAccount.SETFILTER(GLAccount."Budget Filter",CashMgt."Current Budget");
             GLAccount.SETRANGE(GLAccount."No.",PVLines."Account No");
             //Get budget amount avaliable
             GLAccount.SETRANGE(GLAccount."Date Filter",CashMgt."Current Budget Start Date",PV.Date);
             IF GLAccount.FIND('-') THEN BEGIN
              GLAccount.CALCFIELDS(GLAccount."Budgeted Amount",GLAccount."Net Change");
              BudgetAmount:=GLAccount."Budgeted Amount";
              Expenses:=GLAccount."Net Change";
              BudgetAvailable:=GLAccount."Budgeted Amount"-GLAccount."Net Change";
             END;
          //Get committed Amount
          CommittedAmount:=0;
          CommitmentEntries.RESET;
          CommitmentEntries.SETCURRENTKEY(CommitmentEntries.Account);
          CommitmentEntries.SETRANGE(CommitmentEntries.Account,PVLines."Account No");
          IF PV.Date=0D THEN
             ERROR('Please insert the payment voucher date');
          CommitmentEntries.SETRANGE(CommitmentEntries."Commitment Date",CashMgt."Current Budget Start Date",
                                     PV.Date);
          CommitmentEntries.CALCSUMS(CommitmentEntries."Committed Amount");
          CommittedAmount:=CommitmentEntries."Committed Amount";
          IF GLAccount.GET(PVLines."Account No") THEN;
          //IF GLAccount."Check Budget" THEN BEGIN
          IF CommittedAmount+PVLines.Amount>BudgetAvailable THEN
             ERROR('You have Exceeded Budget for G/L Account No %1 By %2 Budget Available %3 CommittedAmount %4'
            ,Committments.Account,
             ABS(BudgetAvailable-(CommittedAmount+PVLines.Amount)),BudgetAvailable,CommittedAmount);
          //END;
           UNTIL PVLines.NEXT=0;
           END;
    end;
}
