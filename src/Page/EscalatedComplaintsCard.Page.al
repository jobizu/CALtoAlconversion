page 56091 "Escalated Complaints Card"
{
    DeleteAllowed = false;
    SourceTable = "Cases Management";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Editable = false;
                field("Enquiry Number"; "Enquiry Number")
                {
                    Caption = 'Complaints No';
                    Editable = false;
                }
                field("Date of Complaint"; "Date of Complaint")
                {
                }
                field("Received From"; "Received From")
                {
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
                field("Customer Group"; "Customer Group")
                {
                }
                field("Mode of Lodging Complaints Cod"; "Mode of Lodging Complaints Cod")
                {
                }
                field("Mode of Lodging Complaints"; "Mode of Lodging Complaints")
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
                Caption = 'Referee Details';
                Visible = false;
                Editable = false;
                field("Referee Member No"; "Referee Member No")
                {
                }
                field("Referee Name"; "Referee Name")
                {
                    Editable = false;
                }
                field("Referee ID No"; "Referee ID No")
                {
                    Editable = false;
                }
                field("Referee Mobile Phone No"; "Referee Mobile Phone No")
                {
                    Editable = false;
                }
            }
            group("Case Information")
            {
                Caption = 'Complaints Information';
                Editable = false;
                field("Case Description"; "Case Description")
                {
                    Caption = 'Complaints Description';
                }
                field(Comments; Comments)
                {
                }
                field(Implications; Implications)
                {
                }
                field(Status; Status)
                {
                }
                field("Follow up Action"; "Follow up Action")
                {
                }
                field(Recomendations; Recomendations)
                {
                }
                field("Support Documents"; "Support Documents")
                {
                }
                field("Loan No"; "Loan No")
                {
                    Visible = false;
                    Editable = false;
                }
            }
            group("Member Information")
            {
                Caption = 'Complaints Escalation';
                Visible = true;
                Editable = false;
                field("Resource Assigned"; "Resource Assigned")
                {
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                }
                field("Date of Escalation"; "Date of Escalation")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Time of Escalation"; "Time of Escalation")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Closed By"; "Closed By")
                {
                    Caption = 'Due Date';
                }
                field(Priority; Priority)
                {
                }
            }
            group("Complaints Resolution")
            {
                Caption = 'Complaint Resolution Details';
                Visible = true;
                field("Solution Remarks"; "Solution Remarks")
                {
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Mark Resolved")
            {
                Promoted = true;
                Visible = false;
                Image = Close;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    IF Status=Status::Resolved THEN
                      BEGIN
                        ERROR('Case already resolved');
                        END;

                    IF CONFIRM('Are you sure you want to mark this case as resolved?',FALSE)=TRUE THEN
                      BEGIN
                        Status:=Status::Resolved;
                        "Date Resolved":=TODAY;
                        "Time Resolved":=TIME;
                        END;
                end;
            }
            action("Additional Case Details")
            {
                RunObject = page "HR Job Applications Card";
                Caption = 'Additional Complaints Details';
                RunPageLink = "Application No" = field("Enquiry Number");
                Promoted = true;
                Visible = false;
                Image = Form;
                PromotedCategory = Process;
            }
            action("Submit Complaint")
            {
                Caption = 'Submit Complaint';
                Promoted = true;
                Image = SendTo;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    TESTFIELD("Solution Remarks");
                    "Date Submitted":=WORKDATE;
                    "Time Submitted":=TIME;
                    "Submitted By":=USERID;

                    Status:=Status::Closed;
                    MODIFY;
                    Sendtouser();
                    SendEmailuser();
                    sms();
                    MESSAGE('Case has been resolved  and submitted to %1',"Receiving Officer");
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
        SMTSetup: Record "Email Account" temporary;
        smtsetupScenario: Codeunit "Email Scenario";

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
        Usersetup: Record "User Setup";
        phoneNo: Code[20];
        UserEmail: Text;
        EName: Text;
    begin
        Usersetup.RESET;
        Usersetup.SETRANGE(Usersetup."User ID","Receiving Officer");
        IF Usersetup.FIND('-')THEN
        BEGIN
          Usersetup.CALCFIELDS(Usersetup."E-Mail");
          UserEmail:=Usersetup."E-Mail";
          EName := Usersetup."Employee Name";
        END;

        smtsetupScenario.GetDefaultEmailAccount(SMTSetup);
        //IF GenSetUp."Send Email Notifications" = TRUE THEN BEGIN
        notifymail.Create(UserEmail, 'Case Reported', 'Dear '+EName+','+' The complaint of '+ "Received From"+' ' +"Case Description"+' has been resolved on '
        +FORMAT(TODAY)+'. Kindly proceed to close it.', FALSE);

        if not notifymailEmail.Send(notifymail, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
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
}
