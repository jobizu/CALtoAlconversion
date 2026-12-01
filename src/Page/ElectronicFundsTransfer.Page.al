page 57079 "Electronic Funds Transfer"
{
    DeleteAllowed = false;
    SourceTable = "EFT Header";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(Control1102760000)
            {
                Caption = 'EFT Batch';
                field(No; No)
                {
                    Editable = false;
                }
                field("Bank  No"; "Bank  No")
                {
                }
                field("Cheque No"; "Cheque No")
                {
                }
                field(Total; Total)
                {
                }
                field("Total Count"; "Total Count")
                {
                    Caption = 'Record Count';
                }
                field(Remarks; Remarks)
                {
                }
                field(Transferred; Transferred)
                {
                    Editable = false;
                }
                field("Date Transferred"; "Date Transferred")
                {
                }
                field("Time Transferred"; "Time Transferred")
                {
                }
                field("Transferred By"; "Transferred By")
                {
                }
                field(RTGS; RTGS)
                {
                }
            }
            part(Control1102760018; "EFT Details")
            {
                SubPageLink = "Header No" = field(No);
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1102760022)
            {
                Caption = 'Get';
                separator(Action1102760024)
                {
                }
                action(Action1102760025)
                {
                    Caption = 'Get Salary EFT';

                    trigger OnAction()
                    begin
                        IF Transferred = TRUE THEN
                        ERROR('EFT Batch already transfered. Please use another one.');

                        EFTHeader.RESET;
                        EFTHeader.SETRANGE(EFTHeader.No,No);
                        IF EFTHeader.FIND('-') THEN
                        REPORT.RUN(39006076,TRUE,TRUE,EFTHeader)
                    end;
                }
                separator(Action1102760027)
                {
                }
                action(Action1102760028)
                {
                    Caption = 'Re-genarate EFT Format';
                    Visible = false;

                    trigger OnAction()
                    begin
                        EFTDetails.RESET;
                        EFTDetails.SETRANGE(EFTDetails."Header No",No);
                        IF EFTDetails.FIND('-') THEN BEGIN
                        REPEAT
                        //EFTDetails.TESTFIELD(EFTDetails."Destination Account No");
                        EFTDetails.TESTFIELD(EFTDetails.Amount);
                        //EFTDetails.TESTFIELD(EFTDetails."Destination Account Name");
                        //EFTDetails.TESTFIELD(EFTDetails."Bank No");

                        //IF STRLEN(EFTDetails."Destination Account No") > 13 THEN
                        //ERROR('Destnation account %1 more than 13 characters.',EFTDetails."Destination Account No");

                        TextGen:=FORMAT(EFTDetails.Amount);


                        /*
                        IF EFTDetails.Amount <> ROUND(EFTDetails.Amount,1) THEN BEGIN
                        IF EFTDetails.Amount <> ROUND(EFTDetails.Amount,0.1) THEN BEGIN
                        EFTDetails.ExportFormat:=PADSTR('',13-STRLEN(EFTDetails."Destination Account No"),' ')+EFTDetails."Destination Account No"+
                                                 PADSTR('',6,' ')+
                                                 PADSTR('',6-STRLEN(EFTDetails."Bank No"),' ')+EFTDetails."Bank No"+' '+
                                                 EFTDetails."Destination Account Name"+PADSTR('',30-STRLEN(EFTDetails."Destination Account Name"),' ')+
                                                 PADSTR('',9-STRLEN(DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')),' ')+
                                                        DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')+
                                                 PADSTR('',8-STRLEN(EFTDetails."Staff No"),' ')+EFTDetails."Staff No";
                        END ELSE BEGIN
                        EFTDetails.ExportFormat:=PADSTR('',13-STRLEN(EFTDetails."Destination Account No"),' ')+EFTDetails."Destination Account No"+
                                                 PADSTR('',6,' ')+
                                                 PADSTR('',6-STRLEN(EFTDetails."Bank No"),' ')+EFTDetails."Bank No"+' '+
                                                 EFTDetails."Destination Account Name"+PADSTR('',30-STRLEN(EFTDetails."Destination Account Name"),' ')+
                                                 PADSTR('',8-STRLEN(DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')),' ')+
                                                        DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')+'0'+
                                                 PADSTR('',8-STRLEN(EFTDetails."Staff No"),' ')+EFTDetails."Staff No";
                        END;
                        END ELSE BEGIN
                        EFTDetails.ExportFormat:=PADSTR('',13-STRLEN(EFTDetails."Destination Account No"),' ')+EFTDetails."Destination Account No"+
                                                 PADSTR('',6,' ')+
                                                 PADSTR('',6-STRLEN(EFTDetails."Bank No"),' ')+EFTDetails."Bank No"+' '+
                                                 EFTDetails."Destination Account Name"+PADSTR('',30-STRLEN(EFTDetails."Destination Account Name"),' ')+
                                                 PADSTR('',7-STRLEN(DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')),' ')+
                                                        DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')+'00'+
                                                 PADSTR('',8-STRLEN(EFTDetails."Staff No"),' ')+EFTDetails."Staff No";
                        END;
                        */
                        IF EFTDetails.Amount <> ROUND(EFTDetails.Amount,1) THEN BEGIN
                        IF EFTDetails.Amount <> ROUND(EFTDetails.Amount,0.1) THEN BEGIN
                        EFTDetails.ExportFormat:=PADSTR('',15-STRLEN(EFTDetails."Destination Account No"),' ')+EFTDetails."Destination Account No"+
                                                 PADSTR('',4,' ')+
                                                 PADSTR('',6-STRLEN(EFTDetails."Bank No"),' ')+EFTDetails."Bank No"+' '+
                                                 EFTDetails."Destination Account Name"+PADSTR('',30-STRLEN(EFTDetails."Destination Account Name"),' ')+
                                                 PADSTR('',9-STRLEN(DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')),' ')+
                                                        DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')+
                                                 PADSTR('',8-STRLEN(EFTDetails."Staff No"),' ')+EFTDetails."Staff No";
                        END ELSE BEGIN
                        EFTDetails.ExportFormat:=PADSTR('',15-STRLEN(EFTDetails."Destination Account No"),' ')+EFTDetails."Destination Account No"+
                                                 PADSTR('',4,' ')+
                                                 PADSTR('',6-STRLEN(EFTDetails."Bank No"),' ')+EFTDetails."Bank No"+' '+
                                                 EFTDetails."Destination Account Name"+PADSTR('',30-STRLEN(EFTDetails."Destination Account Name"),' ')+
                                                 PADSTR('',8-STRLEN(DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')),' ')+
                                                        DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')+'0'+
                                                 PADSTR('',8-STRLEN(EFTDetails."Staff No"),' ')+EFTDetails."Staff No";
                        END;
                        END ELSE BEGIN
                        EFTDetails.ExportFormat:=PADSTR('',15-STRLEN(EFTDetails."Destination Account No"),' ')+EFTDetails."Destination Account No"+
                                                 PADSTR('',4,' ')+
                                                 PADSTR('',6-STRLEN(EFTDetails."Bank No"),' ')+EFTDetails."Bank No"+' '+
                                                 EFTDetails."Destination Account Name"+PADSTR('',30-STRLEN(EFTDetails."Destination Account Name"),' ')+
                                                 PADSTR('',7-STRLEN(DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')),' ')+
                                                        DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')+'00'+
                                                 PADSTR('',8-STRLEN(EFTDetails."Staff No"),' ')+EFTDetails."Staff No";
                        END;


                        //EXIT;
                        //ERROR('haha');


                        EFTDetails.Transferred:=TRUE;
                        EFTDetails.MODIFY;
                        UNTIL EFTDetails.NEXT = 0;
                        END;
                    end;
                }
                separator(Action1102760032)
                {
                }
                action(Action1102760033)
                {
                    Caption = 'Dividends EFT';

                    trigger OnAction()
                    begin
                        //IF Transferred = TRUE THEN
                        //ERROR('EFT Batch already transfered. Please use another one.');

                        EFTHeader.RESET;
                        EFTHeader.SETRANGE(EFTHeader.No,No);
                        IF EFTHeader.FIND('-') THEN
                        REPORT.RUN(39004479,TRUE,TRUE,EFTHeader)
                    end;
                }
                separator(Action1102760035)
                {
                }
                action(Action1102760037)
                {
                    Caption = 'Salary Dividends EFT';

                    trigger OnAction()
                    begin
                        IF Transferred = TRUE THEN
                        ERROR('EFT Batch already transfered. Please use another one.');

                        EFTHeader.RESET;
                        EFTHeader.SETRANGE(EFTHeader.No,No);
                        IF EFTHeader.FIND('-') THEN
                        REPORT.RUN(39004484,TRUE,TRUE,EFTHeader)
                    end;
                }
                separator(Action1102760034)
                {
                }
                action(Action1102760036)
                {
                    Caption = 'Generate Dividends EFT';

                    trigger OnAction()
                    begin

                        EFTDetails.RESET;
                        EFTDetails.SETRANGE(EFTDetails."Header No",No);
                        IF EFTDetails.FIND('-') THEN BEGIN
                        REPEAT
                        EFTDetails.TESTFIELD(EFTDetails."Destination Account No");
                        EFTDetails.TESTFIELD(EFTDetails.Amount);
                        EFTDetails.TESTFIELD(EFTDetails."Destination Account Name");
                        EFTDetails.TESTFIELD(EFTDetails."Bank No");

                        IF STRLEN(EFTDetails."Destination Account Name") > 28 THEN
                        ERROR('Destnation account name of staff no %1 more than 28 characters.',EFTDetails."Staff No");

                        IF STRLEN(EFTDetails."Destination Account No") > 14 THEN
                        ERROR('Destnation account of staff no %1 more than 14 characters.',EFTDetails."Staff No");

                        //For STIMA, replace staff No with stima
                        ReffNo:='STIMA';

                        IF EFTDetails.Amount <> ROUND(EFTDetails.Amount,1) THEN BEGIN
                        IF EFTDetails.Amount <> ROUND(EFTDetails.Amount,0.1) THEN BEGIN
                        EFTDetails.ExportFormat:=PADSTR('',14-STRLEN(EFTDetails."Destination Account No"),' ')+EFTDetails."Destination Account No"+
                                                 PADSTR('',5,' ')+
                                                 PADSTR('',6-STRLEN(EFTDetails."Bank No"),' ')+EFTDetails."Bank No"+' '+
                                                 EFTDetails."Destination Account Name"+PADSTR('',30-STRLEN(EFTDetails."Destination Account Name"),' ')+
                                                 PADSTR('',9-STRLEN(DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')),' ')+
                                                        DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')+
                                                 PADSTR('',8-STRLEN(COPYSTR(ReffNo,1,8)),' ')+ReffNo;
                        END ELSE BEGIN
                        EFTDetails.ExportFormat:=PADSTR('',14-STRLEN(EFTDetails."Destination Account No"),' ')+EFTDetails."Destination Account No"+
                                                 PADSTR('',5,' ')+
                                                 PADSTR('',6-STRLEN(EFTDetails."Bank No"),' ')+EFTDetails."Bank No"+' '+
                                                 EFTDetails."Destination Account Name"+PADSTR('',30-STRLEN(EFTDetails."Destination Account Name"),' ')+
                                                 PADSTR('',8-STRLEN(DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')),' ')+
                                                        DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')+'0'+
                                                 PADSTR('',8-STRLEN(COPYSTR(ReffNo,1,8)),' ')+ReffNo;
                        END;
                        END ELSE BEGIN
                        TextGen:=FORMAT(EFTDetails."Staff No");

                        EFTDetails.ExportFormat:=PADSTR('',14-STRLEN(EFTDetails."Destination Account No"),' ')+EFTDetails."Destination Account No"+
                                                 PADSTR('',5,' ')+
                                                 PADSTR('',6-STRLEN(EFTDetails."Bank No"),' ')+EFTDetails."Bank No"+' '+
                                                 EFTDetails."Destination Account Name"+PADSTR('',30-STRLEN(EFTDetails."Destination Account Name"),' ')+
                                                 PADSTR('',7-STRLEN(DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')),' ')+
                                                        DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')+'00'+
                                                 PADSTR('',8-STRLEN(COPYSTR(ReffNo,1,8)),' ')+ReffNo;
                        END;



                        EFTDetails.MODIFY;
                        UNTIL EFTDetails.NEXT = 0;
                        END;




                        EFTDetails.RESET;
                        EFTDetails.SETRANGE(EFTDetails."Header No",No);
                        IF EFTDetails.FIND('-') THEN ;
                        //DATAPORT.RUN(39004250,TRUE,EFTDetails)
                    end;
                }
            }
        }
        area(Processing)
        {
            action(Action1102760017)
            {
                Caption = 'View Schedule';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    EFTHeader.RESET;
                    EFTHeader.SETRANGE(EFTHeader.No,No);
                    IF EFTHeader.FIND('-') THEN
                    REPORT.RUN(39004320,TRUE,TRUE,EFTHeader)
                end;
            }
            action(Action1102760019)
            {
                Caption = 'Transfer';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    //TESTFIELD("Bank  No");

                    IF Transferred = TRUE THEN
                    ERROR('Funds transfers has already been done.');

                    IF CONFIRM('Are you absolutely sure you want to post the EFT tranfers.',FALSE) = FALSE THEN
                    EXIT;


                    GenJournalLine.RESET;
                    GenJournalLine.SETRANGE(GenJournalLine."Journal Template Name",'PURCHASES');
                    GenJournalLine.SETRANGE(GenJournalLine."Journal Batch Name",'EFT');
                    IF GenJournalLine.FIND('-') THEN
                    GenJournalLine.DELETEALL;

                    EFTDetails.RESET;
                    EFTDetails.SETRANGE(EFTDetails."Header No",No);
                    IF EFTDetails.FIND('-') THEN BEGIN
                    REPEAT
                    //EFTDetails.TESTFIELD(EFTDetails."Destination Account No");
                    EFTDetails.TESTFIELD(EFTDetails.Amount);
                    //EFTDetails.TESTFIELD(EFTDetails."Destination Account Name");
                    //EFTDetails.TESTFIELD(EFTDetails."Bank No");

                    IF STRLEN(EFTDetails."Destination Account Name") > 28 THEN
                    ERROR('Destnation account name of staff no %1 more than 28 characters.',EFTDetails."Staff No");

                    IF STRLEN(EFTDetails."Destination Account No") > 14 THEN
                    ERROR('Destnation account of staff no %1 more than 14 characters.',EFTDetails."Staff No");


                    LineNo:=LineNo+10000;

                    GenJournalLine.INIT;
                    GenJournalLine."Journal Template Name":='PURCHASES';
                    GenJournalLine."Journal Batch Name":='EFT';
                    GenJournalLine."Document No.":=No;
                    GenJournalLine."External Document No.":=COPYSTR(EFTDetails."Destination Account No",1,20);
                    GenJournalLine."Line No.":=LineNo;
                    IF EFTDetails."Standing Order No" <> '' THEN BEGIN

                    /*IF AccountType.GET(EFTDetails."Account Type") THEN BEGIN
                    AccountType.TESTFIELD(AccountType."Standing Orders Suspense");
                    GenJournalLine."Account Type":=GenJournalLine."Account Type"::"G/L Account";
                    GenJournalLine."Account No.":=AccountType."Standing Orders Suspense";
                    GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                    GenJournalLine.Description:='STO EFT - ' + EFTDetails."Standing Order No";
                    END;
                    END ELSE BEGIN*/
                    GenJournalLine."Account Type":=GenJournalLine."Account Type"::Vendor;
                    GenJournalLine."Account No.":=EFTDetails."Account No";
                    GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                    GenJournalLine.Description:='EFT to Account ' + EFTDetails."Destination Account No";
                    //END;
                    GenJournalLine."Posting Date":=TODAY;
                    GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                    GenJournalLine.Amount:=EFTDetails.Amount;
                    GenJournalLine.VALIDATE(GenJournalLine.Amount);
                    IF GenJournalLine."Shortcut Dimension 1 Code" = '' THEN BEGIN
                    GenJournalLine."Shortcut Dimension 1 Code":='FOSA';
                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    END;
                    IF GenJournalLine.Amount<>0 THEN
                    GenJournalLine.INSERT;

                    //Charges
                    IF (EFTDetails."Account No" <> '5-02-09565-00') AND
                       (EFTDetails."Account No" <> '5-02-09276-01') THEN BEGIN

                    LineNo:=LineNo+10000;

                    GenJournalLine.INIT;
                    GenJournalLine."Journal Template Name":='PURCHASES';
                    GenJournalLine."Journal Batch Name":='EFT';
                    GenJournalLine."Document No.":=No;
                    GenJournalLine."External Document No.":=COPYSTR(EFTDetails."Destination Account No",1,20);
                    GenJournalLine."Line No.":=LineNo;
                    GenJournalLine."Account Type":=GenJournalLine."Account Type"::Vendor;
                    GenJournalLine."Account No.":=EFTDetails."Account No";
                    GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                    GenJournalLine."Posting Date":=TODAY;
                    IF RTGS = TRUE THEN
                    GenJournalLine.Description:='RTGS Charges'
                    ELSE
                    GenJournalLine.Description:='EFT Charges';
                    GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                    GenJournalLine.Amount:=EFTDetails.Charges;
                    GenJournalLine.VALIDATE(GenJournalLine.Amount);
                    GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                    GenJournalLine."Bal. Account No.":=EFTDetails."EFT Charges Account";
                    GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                    IF GenJournalLine."Shortcut Dimension 1 Code" = '' THEN BEGIN
                    GenJournalLine."Shortcut Dimension 1 Code":='FOSA';
                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    END;
                    IF GenJournalLine.Amount<>0 THEN
                    GenJournalLine.INSERT;

                    END;

                    //Charges
                    /*
                    //Clear EFT
                    Transactions.RESET;
                    Transactions.SETRANGE(Transactions."Cheque No",EFTDetails.No);
                    Transactions.SETRANGE(Transactions."Transaction Type",'EFT');
                    Transactions.SETRANGE(Transactions."Account No",EFTDetails."Account No");
                    IF Transactions.FIND('-') THEN BEGIN
                    Transactions."Cheque Processed":=TRUE;
                    Transactions."Date Cleared":=TODAY;
                    Transactions.MODIFY;
                    END;
                    */
                    //Clear EFT

                    //IF STRLEN(EFTDetails."Destination Account No") > 13 THEN
                    //ERROR('Destnation account %1 more than 13 characters.',EFTDetails."Destination Account No");

                    /*
                    IF EFTDetails.Amount <> ROUND(EFTDetails.Amount,1) THEN BEGIN
                    EFTDetails.ExportFormat:=PADSTR('',13-STRLEN(EFTDetails."Destination Account No"),' ')+EFTDetails."Destination Account No"+
                                             PADSTR('',6,' ')+
                                             PADSTR('',6-STRLEN(EFTDetails."Bank No"),' ')+EFTDetails."Bank No"+' '+
                                             EFTDetails."Destination Account Name"+PADSTR('',30-STRLEN(EFTDetails."Destination Account Name"),' ')+
                                             PADSTR('',9-STRLEN(DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')),' ')+
                                                    DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')+
                                             PADSTR('',8-STRLEN(EFTDetails."Staff No"),' ')+EFTDetails."Staff No";

                    END ELSE BEGIN
                    EFTDetails.ExportFormat:=PADSTR('',13-STRLEN(EFTDetails."Destination Account No"),' ')+EFTDetails."Destination Account No"+
                                             PADSTR('',6,' ')+
                                             PADSTR('',6-STRLEN(EFTDetails."Bank No"),' ')+EFTDetails."Bank No"+' '+
                                             EFTDetails."Destination Account Name"+PADSTR('',30-STRLEN(EFTDetails."Destination Account Name"),' ')+
                                             PADSTR('',7-STRLEN(DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')),' ')+
                                                    DELCHR(DELCHR(FORMAT(EFTDetails.Amount),'=','.'),'=',',')+'00'+
                                             PADSTR('',8-STRLEN(EFTDetails."Staff No"),' ')+EFTDetails."Staff No";
                    END;
                    */

                    EFTDetails.Transferred:=TRUE;
                    EFTDetails.MODIFY;


                    /*
                    //Mark the standing order register has transfered
                    STORegister.RESET;
                    STORegister.SETRANGE(STORegister."Register No.",EFTDetails."Standing Order Register No");
                    IF STORegister.FIND('-') THEN BEGIN
                    STORegister."Transfered to EFT":=TRUE;
                    STORegister.MODIFY;
                    END;
                    */
                    END;
                    UNTIL EFTDetails.NEXT = 0;
                    END;


                    //Bank Entry
                    CALCFIELDS(Total);

                    LineNo:=LineNo+10000;

                    GenJournalLine.INIT;
                    GenJournalLine."Journal Template Name":='PURCHASES';
                    GenJournalLine."Journal Batch Name":='EFT';
                    GenJournalLine."Document No.":=No;
                    GenJournalLine."External Document No.":="Cheque No";
                    GenJournalLine."Line No.":=LineNo;
                    GenJournalLine."Account Type":=GenJournalLine."Account Type"::"Bank Account";
                    GenJournalLine."Account No.":="Bank  No";
                    GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                    GenJournalLine."Posting Date":=TODAY;
                    GenJournalLine.Description:='Electronic Funds Transfer - ' + No;
                    GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                    GenJournalLine.Amount:=-Total;
                    GenJournalLine.VALIDATE(GenJournalLine.Amount);
                    GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                    IF GenJournalLine."Shortcut Dimension 1 Code" = '' THEN BEGIN
                    GenJournalLine."Shortcut Dimension 1 Code":='FOSA';
                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    END;
                    IF GenJournalLine.Amount<>0 THEN
                    GenJournalLine.INSERT;
                    //Bank Entry

                    GenJournalLine.RESET;
                    GenJournalLine.SETRANGE("Journal Template Name",'PURCHASES');
                    GenJournalLine.SETRANGE("Journal Batch Name",'EFT');
                    IF GenJournalLine.FIND('-') THEN BEGIN
                    CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJournalLine);
                    END;


                    Transferred:=TRUE;
                    "Date Transferred":=TODAY;
                    "Time Transferred":=TIME;
                    "Transferred By":=USERID;
                    MODIFY;


                    MESSAGE('EFT Posted successfully.');
                end;
            }
        }
    }

    var
        GenJournalLine: Record "Gen. Journal Line";
        GLPosting: Codeunit "Gen. Jnl.-Post Line";
        Account: Record Vendor;
        AvailableBal: Decimal;
        LineNo: Integer;
        EFTDetails: Record "EFT Details";
        Accounts: Record Vendor;
        EFTHeader: Record "EFT Header";
        TextGen: Text[250];
        ReffNo: Code[20];
}
