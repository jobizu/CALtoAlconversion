codeunit 70002 "Procurement processing2"
{

    trigger OnRun()
    begin
    end;

    var
        CompInfo: Record "Company Information";
        SMTP1: Codeunit "Email Message";
        smtp1Email: Codeunit Email;
        BidOpeningRegisterLines: Record "Bid Opening Register Lines2";
        BidOpeningRegisterLine2: Record "Bid Opening Register Line";

    procedure FnSendSecretCodeOnIFSBidOpening(ProcurementRequest: Record "Procurement Request")
    var
        CommitteeMemebers: Record "Commitee Members";
        RandomDigit: Text[50];
        Password: Text[50];
        HRSetup: Record "Company Information";
        PPayableSetup: Record "Procurement Setup";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        CompanyDetails: Text[250];
        SenderMessage: Text[1000];
        LoginDetails: Text[1000];
        ActivationDetails: Text[1000];
        emailhdr: Text[100];
    begin
        CommitteeMemebers.RESET;
        CommitteeMemebers.SETRANGE("Appointment No",ProcurementRequest."Tender Committee");
        IF CommitteeMemebers.FINDSET THEN BEGIN
          REPEAT
           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;

            RandomDigit:=CREATEGUID;
            RandomDigit := DELCHR(RandomDigit,'=','{}-01');
            RandomDigit := COPYSTR(RandomDigit,1,8);

            Password:=RandomDigit;

        IF CommitteeMemebers."Nominated Bid Opening"=CommitteeMemebers."Nominated Bid Opening"::"Member 1" THEN
        CommitteeMemebers."Opening Person 1":=Password
        ELSE IF CommitteeMemebers."Nominated Bid Opening"=CommitteeMemebers."Nominated Bid Opening"::"Member 2" THEN
        CommitteeMemebers."Opening Person 2":=Password
        ELSE IF CommitteeMemebers."Nominated Bid Opening"=CommitteeMemebers."Nominated Bid Opening"::"Member 3" THEN
        CommitteeMemebers."Opening Person 3":=Password;

        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Default Proc Email Contact"='' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
        CustEmail:=PPayableSetup."Default Proc Email Contact";

        CompanyDetails:='Procurement Officer,'+'<BR></BR>'+CompInfo.Name+'<BR></BR>'+CompInfo.Address+'<BR></BR>'+CompInfo."Address 2"+'<BR></BR>'+CompInfo.City;
        SenderMessage:='<BR>Please find below system Generated Bid Opening Secret code to be used in Process:</BR>'+'<BR></BR>';
        LoginDetails:='Password:'+Password;
        ActivationDetails:='<BR>Please fill the Secret Code on the Bid Opening to be able to proceed :' + FORMAT(CommitteeMemebers."Nominated Bid Opening")  + '</BR>';
        emailhdr:='Bid Opening Activation (Bid Opening No:'+ProcurementRequest.No+')';

        SMTP1.Create(CustEmail, emailhdr, CompanyDetails+'<BR></BR>'+SenderMessage+LoginDetails+ActivationDetails, TRUE);

        if not smtp1Email.Send(SMTP1, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        CommitteeMemebers.MODIFY(TRUE);
            UNTIL CommitteeMemebers.NEXT=0;
          END
    end;

    procedure UnsealBid(ProcurementRequest: Record "Procurement Request")
    var
        TenderBids: Record "Tender Bids";
    begin
        ProcurementRequest.TESTFIELD("Opening Person 1");
        ProcurementRequest.TESTFIELD("Opening Person 2");
        ProcurementRequest.TESTFIELD("Opening Person 3");

        TenderBids.RESET;
        TenderBids.SETRANGE("Requisition No",ProcurementRequest.No);
        IF TenderBids.FINDSET THEN BEGIN
          REPEAT
            BidOpeningRegisterLines.RESET;
            BidOpeningRegisterLines.SETRANGE("Requisition No",TenderBids."Requisition No");
            BidOpeningRegisterLines.SETRANGE("Tender bid line no",TenderBids."Line No");
            IF NOT BidOpeningRegisterLines.FINDSET THEN BEGIN
              BidOpeningRegisterLines.INIT;
              BidOpeningRegisterLines."Requisition No":=TenderBids."Requisition No";
              BidOpeningRegisterLines.Type:=TenderBids.Type;
              BidOpeningRegisterLines.No:=TenderBids.No;
              BidOpeningRegisterLines.Description:=TenderBids.Description;
              BidOpeningRegisterLines."Linked vendor":=TenderBids."Linked vendor";
              BidOpeningRegisterLines."Bidder Name":=TenderBids."Bidder Name";
              BidOpeningRegisterLines."Tender bid line no":=TenderBids."Line No";
              BidOpeningRegisterLines."Unit Price":=TenderBids."Unit Price";
              BidOpeningRegisterLines.Amount:=TenderBids.Amount;
              BidOpeningRegisterLines."Amount LCY":=TenderBids."Amount LCY";
              BidOpeningRegisterLines.INSERT(TRUE);
              END;

        // BidOpeningRegisterLine2.RESET;
        // BidOpeningRegisterLine2.SETRANGE(

            UNTIL TenderBids.NEXT=0;
          END
    end;

    procedure FnSendSecretCodeOnIFSBidOpening1(ProcurementRequest: Record "Procurement Request")
    var
        CommitteeMemebers: Record "Commitee Members";
        RandomDigit: Text[50];
        Password: Text[50];
        HRSetup: Record "Company Information";
        PPayableSetup: Record "Procurement Setup";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        CompanyDetails: Text[250];
        SenderMessage: Text[1000];
        LoginDetails: Text[1000];
        ActivationDetails: Text[1000];
        emailhdr: Text[100];
    begin
        CommitteeMemebers.RESET;
        CommitteeMemebers.SETRANGE("Appointment No",ProcurementRequest."Tender Committee");
        IF CommitteeMemebers.FINDSET THEN BEGIN
          REPEAT
           CompInfo.GET;
           HRSetup.GET;
           PPayableSetup.GET;

            RandomDigit:=CREATEGUID;
            RandomDigit := DELCHR(RandomDigit,'=','{}-01');
            RandomDigit := COPYSTR(RandomDigit,1,8);

            Password:=RandomDigit;

        IF CommitteeMemebers."Nominated Bid Opening"=CommitteeMemebers."Nominated Bid Opening"::"Member 1" THEN
        CommitteeMemebers."Opening Person 1":=Password
        ELSE IF CommitteeMemebers."Nominated Bid Opening"=CommitteeMemebers."Nominated Bid Opening"::"Member 2" THEN
        CommitteeMemebers."Opening Person 2":=Password
        ELSE IF CommitteeMemebers."Nominated Bid Opening"=CommitteeMemebers."Nominated Bid Opening"::"Member 3" THEN
        CommitteeMemebers."Opening Person 3":=Password;

        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF PPayableSetup."Default Proc Email Contact"='' THEN
          ERROR('Please Contact the IT Admin to specify the Procurement Manager E-mail address under Purchases&Payable Setup page!!');
        CustEmail:=PPayableSetup."Default Proc Email Contact";

        CompanyDetails:='Procurement Officer,'+'<BR></BR>'+CompInfo.Name+'<BR></BR>'+CompInfo.Address+'<BR></BR>'+CompInfo."Address 2"+'<BR></BR>'+CompInfo.City;
        SenderMessage:='<BR>Please find below system Generated Bid Opening Secret code to be used in Process:</BR>'+'<BR></BR>';
        LoginDetails:='Password:'+Password;
        ActivationDetails:='<BR>Please fill the Secret Code on the Bid Opening to be able to proceed :' + FORMAT(CommitteeMemebers."Nominated Bid Opening")  + '</BR>';
        emailhdr:='Bid Opening Activation (Bid Opening No:'+ProcurementRequest.No+')';

        SMTP1.Create(CustEmail, emailhdr, CompanyDetails+'<BR></BR>'+SenderMessage+LoginDetails+ActivationDetails, TRUE);

        if not smtp1Email.Send(SMTP1, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        CommitteeMemebers.MODIFY(TRUE);
            UNTIL CommitteeMemebers.NEXT=0;
          END
    end;
}
