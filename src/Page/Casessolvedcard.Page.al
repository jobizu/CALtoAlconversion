page 69509 "Cases solved card"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Cases Management";
    SourceTableView = where(Status = filter(Resolved));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Enquiry Number"; "Enquiry Number")
                {
                    Editable = false;
                }
                field("Date of Complaint"; "Date of Complaint")
                {
                }
                field("Type of cases"; "Type of cases")
                {
                }
                field("Recommended Action"; "Recommended Action")
                {
                }
                field("Case Description"; "Case Description")
                {
                }
                field("Resource #2"; "Resource #2")
                {
                }
                field("Action Taken"; "Action Taken")
                {
                }
            }
            group("Case Information")
            {
                field("Date To Settle Case"; "Date To Settle Case")
                {
                }
                field("Document Link"; "Document Link")
                {
                }
                field("Solution Remarks"; "Solution Remarks")
                {
                }
                field(Comments; Comments)
                {
                }
                field("Body Handling The Complaint"; "Body Handling The Complaint")
                {
                }
                field(Recomendations; Recomendations)
                {
                }
                field("Support Documents"; "Support Documents")
                {
                }
                field(Status; Status)
                {
                }
                field("Resource Assigned"; "Resource Assigned")
                {
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                }
                field("Member No."; "Member No.")
                {
                }
                field("Account Name."; "Account Name.")
                {
                }
                field("Loan No"; "Loan No")
                {
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Print Resolved Confirmation Sheet")
            {
                Promoted = true;
                Visible = false;
                Image = PrintAcknowledgement;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    /*IF Status<>Status::Resolved THEN
                      ERROR('only resolved cases can be printed');
                    casep.RESET;
                    casep.SETRANGE(casep."Case Number","Case Number");
                     IF casep.FINDFIRST THEN BEGIN
                      REPORT.RUN(REPORT::"Case solved  confirmation",TRUE,FALSE,casep);
                     END;*/
                end;
            }
            action(Resolved)
            {
                Promoted = true;
                Visible = false;
                PromotedCategory = Category5;

                trigger OnAction()
                begin

                    IF Status= Status ::Resolved THEN BEGIN
                    ERROR('Customer query has already been %1',Status);
                    END ELSE



                    //TO ENABLE RESOLUTION OF CUSTOMER QUERIES LOGGED INTO THE SYSTEM
                    CustCare.SETRANGE(CustCare.No,"Enquiry Number");
                    IF CustCare.FIND('-') THEN BEGIN
                    CustCare.Status:=CustCare.Status::Resolved;
                    CustCare."Resolved User":=USERID;
                    CustCare."Resolved Date":= WORKDATE;
                    CustCare."Resolved Time":= TIME;
                    CustCare.MODIFY;
                    END;
                    caseCare.SETRANGE(caseCare."Enquiry Number","Enquiry Number");
                    IF caseCare.FIND('-')THEN BEGIN
                      caseCare.Status:=caseCare.Status::Resolved;
                      caseCare."Resolved User":=USERID;
                      caseCare."Resolved Date":=WORKDATE;
                      caseCare."Resolved Time":=TIME;
                      caseCare.MODIFY;
                      smsResolved();
                      MESSAGE('The case has been successfully resolved');
                      END;
                    CurrPage.EDITABLE:=FALSE;
                end;
            }
        }
    }

    var
        CustCare: Record "General Equiries.";
        AssignedReas: Record "Cases Management";
        caseCare: Record "Cases Management";
        casep: Record "Cases Management";

    local procedure sms()
    var
        iEntryNo: Integer;
    begin

        //SMS MESSAGE
            /* SMSMessages.RESET;
             IF SMSMessages.FIND('+') THEN BEGIN
             iEntryNo:=SMSMessages."Entry No";
             iEntryNo:=iEntryNo+1;
             END
             ELSE BEGIN
             iEntryNo:=1;
             END;

             SMSMessages.RESET;
             SMSMessages.INIT;
             SMSMessages."Entry No":=iEntryNo;
             SMSMessages."Account No":="Member No.";
             SMSMessages."Date Entered":=TODAY;
             SMSMessages."Time Entered":=TIME;
             SMSMessages.Source:='Cases';
             SMSMessages."Entered By":=USERID;
             SMSMessages."Sent To Server":=SMSMessages."Sent To Server"::No;
             //SMSMessages."Sent To Server":=SMSMessages."Sent To Server::No;
             SMSMessages."SMS Message":='Your case/complain has been received and assigned to.'+"Resource #2"+
                                       ' kindly contact the resource for follow ups';
             Cust.RESET;
             IF Cust.GET("Member No.") THEN
             SMSMessages."Telephone No" := Cust."Phone No.";
             SMSMessages.INSERT;*/
    end;

    local procedure smsResolved()
    var
        iEntryNo: Integer;
    begin

        //SMS MESSAGE
           /*  SMSMessages.RESET;
             IF SMSMessages.FIND('+') THEN BEGIN
             iEntryNo:=SMSMessages."Entry No";
             iEntryNo:=iEntryNo+1;
             END
             ELSE BEGIN
             iEntryNo:=1;
             END;

             SMSMessages.RESET;
             SMSMessages.INIT;
             SMSMessages."Entry No":=iEntryNo;
             SMSMessages."Account No":="Member No.";
             SMSMessages."Date Entered":=TODAY;
             SMSMessages."Time Entered":=TIME;
             SMSMessages.Source:='Cases';
             SMSMessages."Entered By":=USERID;
             SMSMessages."Sent To Server":=SMSMessages."Sent To Server"::No;
             //SMSMessages."Sent To Server":=SMSMessages."Sent To Server::No;
             SMSMessages."SMS Message":='Your case/complain has been resolved by.'+"Resolved User"+
                                       ' Thank you for your being our priority customer';
             cust.RESET;
             IF cust.GET("Member No.") THEN
             SMSMessages."Telephone No" := cust."Phone No.";
             SMSMessages.INSERT;
             */
    end;

    trigger OnInit()
    begin
        SETRANGE("Resource Assigned",USERID);
    end;

    trigger OnOpenPage()
    begin
        SETRANGE("Resource Assigned",USERID);
    end;
}
