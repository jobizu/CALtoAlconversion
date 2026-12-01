page 69505 "Cases Card"
{
    Caption = 'Enquiries Card';
    DeleteAllowed = false;
    SourceTable = "Cases Management";
    SourceTableView = where(Status = filter(Open));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Enquiry Number"; "Enquiry Number")
                {
                    Caption = 'Enquiry No';
                    Editable = false;
                }
                field("Date of Complaint"; "Date of Complaint")
                {
                    Caption = 'Date of Enquiry';
                }
                field("Receive Time"; "Receive Time")
                {
                    Caption = 'Enquiry Time';
                }
                field("Type of cases"; "Type of cases")
                {
                    Caption = 'Type of Inquiry';
                }
                field("Receiving Officer"; "Receiving Officer")
                {
                }
                field("Customer Type"; "Customer Type")
                {
                }
                field("Customer Group Code"; "Customer Group Code")
                {
                }
                field("Mode of Lodging Complaints Cod"; "Mode of Lodging Complaints Cod")
                {
                }
            }
            group(Control24)
            {
                Caption = 'Employment Info';
                Visible = false;
                Editable = false;
                field("Employment Info"; "Employment Info")
                {
                    Editable = false;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        IF "Employment Info"="Employment Info"::Employed THEN BEGIN
                          EmployerCodeEditable:=TRUE;
                          DepartmentEditable:=TRUE;
                          TermsofEmploymentEditable:=TRUE;
                          ContractingEditable:=FALSE;
                          EmployedEditable:=FALSE;
                          OccupationEditable:=FALSE;
                          PositionHeldEditable:=TRUE;
                          EmploymentDateEditable:=TRUE;
                          EmployerAddressEditable:=TRUE;
                          NatureofBussEditable:=FALSE;
                          IndustryEditable:=FALSE;
                          BusinessNameEditable:=FALSE;
                          PhysicalBussLocationEditable:=FALSE;
                          YearOfCommenceEditable:=FALSE;



                          END ELSE
                          IF "Employment Info"="Employment Info"::Contracting THEN BEGIN
                          ContractingEditable:=TRUE;
                          EmployerCodeEditable:=FALSE;
                          DepartmentEditable:=FALSE;
                          TermsofEmploymentEditable:=FALSE;
                          OccupationEditable:=FALSE;
                          PositionHeldEditable:=FALSE;
                          EmploymentDateEditable:=FALSE;
                          EmployerAddressEditable:=FALSE;
                          NatureofBussEditable:=FALSE;
                          IndustryEditable:=FALSE;
                          BusinessNameEditable:=FALSE;
                          PhysicalBussLocationEditable:=FALSE;
                          YearOfCommenceEditable:=FALSE;
                          END ELSE
                          IF "Employment Info"="Employment Info"::Others THEN BEGIN
                          OthersEditable:=TRUE;
                          ContractingEditable:=FALSE;
                          EmployerCodeEditable:=FALSE;
                          DepartmentEditable:=FALSE;
                          TermsofEmploymentEditable:=FALSE;
                          OccupationEditable:=FALSE;
                          PositionHeldEditable:=FALSE;
                          EmploymentDateEditable:=FALSE;
                          EmployerAddressEditable:=FALSE
                          END ELSE
                          IF "Employment Info"="Employment Info"::"Self-Employed" THEN BEGIN
                          OccupationEditable:=TRUE;
                          EmployerCodeEditable:=FALSE;
                          DepartmentEditable:=FALSE;
                          TermsofEmploymentEditable:=FALSE;
                          ContractingEditable:=FALSE;
                          EmployedEditable:=FALSE;
                          NatureofBussEditable:=TRUE;
                          IndustryEditable:=TRUE;
                          BusinessNameEditable:=TRUE;
                          PhysicalBussLocationEditable:=TRUE;
                          YearOfCommenceEditable:=TRUE;
                          PositionHeldEditable:=FALSE;
                          EmploymentDateEditable:=FALSE;
                          EmployerAddressEditable:=FALSE

                        END;




                        /*IF "Identification Document"="Identification Document"::"Nation ID Card" THEN BEGIN
                          PassportEditable:=FALSE;
                          IDNoEditable:=TRUE
                          END ELSE
                          IF "Identification Document"="Identification Document"::"Passport Card" THEN BEGIN
                          PassportEditable:=TRUE;
                          IDNoEditable:=FALSE
                          END ELSE
                          IF "Identification Document"="Identification Document"::"Aliens Card" THEN BEGIN
                          PassportEditable:=TRUE;
                          IDNoEditable:=TRUE;
                        END;*/
                    end;
                }
                // TODO: field control 22 has no SourceExpr
                field("Employer Name"; "Employer Name")
                {
                    Editable = EmployedEditable;
                }
                field("Employer Address"; "Employer Address")
                {
                    Editable = EmployerAddressEditable;
                }
                field(Department; Department)
                {
                    Caption = 'WorkStation / Depot';
                    Editable = DepartmentEditable;
                }
                field("Terms of Employment"; "Terms of Employment")
                {
                    Editable = TermsofEmploymentEditable;
                    ShowMandatory = true;
                }
                field("Date of Employment"; "Date of Employment")
                {
                    Editable = EmploymentDateEditable;
                }
                field("Position Held"; "Position Held")
                {
                    Editable = PositionHeldEditable;
                }
                field("Expected Monthly Income"; "Expected Monthly Income")
                {
                    Editable = MonthlyIncomeEditable;
                }
                field("Nature Of Business"; "Nature Of Business")
                {
                    Editable = NatureofBussEditable;
                }
                field(Industry; Industry)
                {
                    Editable = IndustryEditable;
                }
                field("Business Name"; "Business Name")
                {
                    Editable = BusinessNameEditable;
                }
                field("Physical Business Location"; "Physical Business Location")
                {
                    Editable = PhysicalBussLocationEditable;
                }
                field("Year of Commence"; "Year of Commence")
                {
                    Editable = YearOfCommenceEditable;
                }
                field(Occupation; Occupation)
                {
                    Editable = OccupationEditable;
                }
                field("Others Details"; "Others Details")
                {
                    Editable = OthersEditable;
                }
            }
            group(Control7)
            {
                Caption = 'Enquiry Details';
                field("Case Description"; "Case Description")
                {
                }
                field(Comments; Comments)
                {
                }
                field(Status; Status)
                {
                    Caption = 'Enquiry Status';
                }
                field("Recommended Action"; "Recommended Action")
                {
                    Caption = 'Recommendation';
                }
                field("Resource#1"; "Resource#1")
                {
                    Caption = 'Resource Assigned';
                }
                field("Resource #2"; "Resource #2")
                {
                    Caption = 'Alternative';
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                }
                field("Resolved Date"; "Resolved Date")
                {
                }
                field("Resolved Time"; "Resolved Time")
                {
                }
                field("Closed By"; "Closed By")
                {
                    Caption = 'Due Date';
                }
                field("Case Solved"; "Case Solved")
                {
                    Caption = 'Enquiry Closed';
                }
            }
            group("Case Information")
            {
                Visible = false;
                field("Captured By"; "Captured By")
                {
                    Editable = false;
                }
                field("Captured On"; "Captured On")
                {
                    Editable = false;
                }
                field("Date of Escalation"; "Date of Escalation")
                {
                    Editable = false;
                }
                field("Time of Escalation"; "Time of Escalation")
                {
                    Editable = false;
                }
                field("Resolved User"; "Resolved User")
                {
                    Caption = 'Resolved By';
                }
                field("Caller Reffered To"; "Caller Reffered To")
                {
                    Caption = 'Case Escalated to:';
                    Editable = false;
                }
                field("Case Received  Date"; "Case Received  Date")
                {
                }
                field(Timelines; SLA)
                {
                }
                field("Date To Settle Case"; "Date To Settle Case")
                {
                    Caption = 'Expected Date of Resolution';
                    Editable = false;
                }
                field(Recomendations; Recomendations)
                {
                }
                field("Support Documents"; "Support Documents")
                {
                }
                field("Resource Assigned"; "Resource Assigned")
                {
                }
                field("Loan No"; "Loan No")
                {
                    Editable = false;
                }
            }
            group("Member Information")
            {
                Visible = false;
                Editable = false;
                field("Member No"; "Member No")
                {
                }
                field("Member Name"; "Member Name")
                {
                    Editable = false;
                }
                field("Loan Balance"; "Loan Balance")
                {
                    Editable = false;
                }
                field("Share Capital"; "Share Capital")
                {
                    Editable = false;
                }
                field("Current Deposits"; "Current Deposits")
                {
                    Editable = false;
                }
                field("ID No"; "ID No")
                {
                    Editable = false;
                }
                field(Gender; Gender)
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Mark Closed")
            {
                Promoted = true;
                Image = Close;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    IF Status=Status::Resolved THEN
                      BEGIN
                        ERROR('Case already closed');
                        END;

                    IF CONFIRM('Are you sure you want to mark this enquiry as closed?',FALSE)=TRUE THEN
                      BEGIN
                        Status:=Status::Resolved;
                        "Date Resolved":=TODAY;
                        "Time Resolved":=TIME;
                        "Case Solved" := TRUE;
                        END;
                end;
            }
            action("Additional Case Details")
            {
                RunObject = page "HR Job Applications Card";
                RunPageLink = "Application No" = field("Enquiry Number");
                Promoted = true;
                Visible = false;
                Image = Form;
                PromotedCategory = Process;
            }
            action("Escalate Case")
            {
                Promoted = true;
                Visible = false;
                Image = SendTo;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Status:=Status::Assigned;
                    MODIFY;
                    Sendtouser();
                    SendEmailuser();
                    sms();
                    MESSAGE('Enquiry has been Assigned to %1',AssignedReas."Resource Assigned");
                end;
            }
        }
    }

    var
        CustCare: Record "General Equiries.";
        AssignedReas: Record "Cases Management";
        lineno: Integer;
        notifymail: Codeunit "Email Message";
        notifymailEmail: Codeunit Email;
        Asmember: Boolean;
        EmploymentInfoEditable: Boolean;
        EmployedEditable: Boolean;
        ContractingEditable: Boolean;
        NatureofBussEditable: Boolean;
        IndustryEditable: Boolean;
        BusinessNameEditable: Boolean;
        PhysicalBussLocationEditable: Boolean;
        YearOfCommenceEditable: Boolean;
        PositionHeldEditable: Boolean;
        EmploymentDateEditable: Boolean;
        EmployerAddressEditable: Boolean;
        EmployerCodeEditable: Boolean;
        DepartmentEditable: Boolean;
        TermsofEmploymentEditable: Boolean;
        OccupationEditable: Boolean;
        OthersEditable: Boolean;
        MonthlyIncomeEditable: Boolean;
        LoanNoVisible: Boolean;

    local procedure sms()
    var
        iEntryNo: Integer;
    begin

        //SMS MESSAGE
          /*   SMSMessages.RESET;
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
             SMSMessages."Account No":="Member No";
             SMSMessages."Date Entered":=TODAY;
             SMSMessages."Time Entered":=TIME;
             SMSMessages.Source:='Cases';
             SMSMessages."Entered By":=USERID;
             SMSMessages."Sent To Server":=SMSMessages."Sent To Server"::No;
             //SMSMessages."Sent To Server":=SMSMessages."Sent To Server::No;
             SMSMessages."SMS Message":='Your case/complain has been received and assigned to.'+"Resource#1"+
                                       ' kindly contact the resource for follow ups';
             Cust.RESET;
             IF Cust.GET("Member No") THEN
             SMSMessages."Telephone No" := Cust."Phone No.";
             SMSMessages.INSERT;*/
    end;

    local procedure smsResolved()
    var
        iEntryNo: Integer;
        Usersetup: Record User;
        phoneNo: Code[20];
        userAuthorizer: Text;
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
             SMSMessages."Account No":="Member No";
             SMSMessages."Date Entered":=TODAY;
             SMSMessages."Time Entered":=TIME;
             SMSMessages.Source:='Cases';
             SMSMessages."Entered By":=USERID;
             SMSMessages."Sent To Server":=SMSMessages."Sent To Server"::No;
             //SMSMessages."Sent To Server":=SMSMessages."Sent To Server::No;
             SMSMessages."SMS Message":='Your case/complain has been resolved by.'+"Resolved User"+
                                       ' Thank you for your being our priority customer';
             Cust.RESET;
             IF Cust.GET("Member No") THEN
             SMSMessages."Telephone No" := Cust."Phone No.";
             SMSMessages.INSERT;*/
    end;

    local procedure Sendtouser()
    var
        iEntryNo: Integer;
        Usersetup: Record User;
        phoneNo: Code[20];
        userAuthorizer: Text;
    begin
        /*Usersetup.RESET;
        Usersetup.SETRANGE(Usersetup."User Name","Resource Assigned");
        IF Usersetup.FIND('-')THEN BEGIN
        phoneNo:=Usersetup."Phone No";
        END;
            IF SMSMessage.FIND('+') THEN BEGIN
              iEntryNo:=SMSMessage."Entry No";
              iEntryNo:=iEntryNo+1;
              END
              ELSE BEGIN
              iEntryNo:=1;
              END;

              SMSMessage.RESET;
              SMSMessage.INIT;
              SMSMessage."Entry No":=iEntryNo;
              SMSMessage."Account No":=userAuthorizer;
              SMSMessage."Date Entered":=TODAY;
              SMSMessage."Time Entered":=TIME;
              SMSMessage.Source:= 'CASES';
              SMSMessage."Entered By":=USERID;
              SMSMessage."Sent To Server":=SMSMessage."Sent To Server"::No;
              SMSMessage."SMS Message":='Your have been assigned a cases of '+ "Member No"+'of '+"Case Description"+'on'+FORMAT(TODAY)+'at'+FORMAT(TIME)+'kindly give it priority' ;
              SMSMessage."Telephone No":=phoneNo;
              SMSMessage.INSERT;
              */
    end;

    local procedure SendEmailuser()
    var
        Usersetup: Record User;
        phoneNo: Code[20];
        UserEmail: Text;
    begin
        /*Usersetup.RESET;
        Usersetup.SETRANGE(Usersetup."User Name","Resource Assigned");
        IF Usersetup.FIND('-')THEN BEGIN
        UserEmail:=Usersetup."Contact Email";
        END;
        GenSetUp.GET;GenSetUp.GET;
        IF GenSetUp."Send Email Notifications" = TRUE THEN BEGIN
        notifymail.CreateMessage(USERID,GenSetUp."Sender Address",UserEmail,'Case Reported','Dear '+Usersetup."User Name"+' Your have been assigned a cases of '+' Member: '+ "Member No"+' ' +"Case Description"+' on '
        +FORMAT(TODAY)+'kindly give it priority',FALSE);



        notifymail.Send;



        END;*/
    end;

    local procedure Emailcustomer()
    var
        CustomerEmailtext: Text;
    begin
        /*IF memb.GET("Member No")THEN BEGIN
          CustomerEmailtext:=memb."E-Mail (Personal)";
          END ELSE
          CustomerEmailtext:=memb."E-Mail";
        GenSetUp.GET();
        IF GenSetUp."Send Email Notifications" = TRUE THEN BEGIN
         //notifymail.CreateMessage('Cases Reported',GenSetUp."Sender Address",UserEmail,'Your have been assigned a cases of '+ "Member No"+'of '+"Case Description"+'on'+FORMAT(TODAY)+'at'+FORMAT(TIME)+'kindly give it priority',FALSE);
        notifymail.CreateMessage(USERID,GenSetUp."Sender Address",{CustomerEmailtext}'petermwololo2@gmail.com','Case Reported','Dear '+memb.Name+' Your case/complain has been fully resolved by '+' User: '+ USERID+' ' +"Case Description"+' on '
        +FORMAT(TODAY)+'thank you  for being our customer',FALSE);


        notifymail.Send;



        END;
        */
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Enquiry := TRUE;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Enquiry := TRUE;
    end;
}
