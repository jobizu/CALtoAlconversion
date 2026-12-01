page 69502 "Crm log card"
{
    SourceTable = "General Equiries.";
    SourceTableView = where(Send = const(false));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(No; No)
                {
                    Editable = false;
                }
                field("[CaseEmployer:=TRUE;]"; "Calling As")
                {
                    Caption = 'Equiring As';
                    OptionCaption = ',As Member,As Employer';
                    Visible = false;
                }
                field("<Equiring For>"; "Calling For")
                {
                    Caption = 'Equiring For';
                }
                field("Contact Mode"; "Contact Mode")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Captured By"; "Captured By")
                {
                    Editable = false;
                }
                field("Captured On"; "Captured On")
                {
                    Editable = false;
                }
            }
            group("Member Information")
            {
                field("Member No"; "Member No")
                {
                }
                field("Member Name"; "Member Name")
                {
                    Caption = 'Customer Name';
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
            group(Control21)
            {
                Caption = 'Employment Info';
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
                field("Employer Code"; "Employer Code")
                {
                    Editable = false;
                    ShowMandatory = true;
                }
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
            group(Control6)
            {
                Caption = 'Referee Details';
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
                field("Type of Cases"; "Type of Cases")
                {

                    trigger OnValidate()
                    begin
                        LoanNoVisible:=FALSE;
                        IF "Type of Cases"="Type of Cases"::Loan THEN BEGIN
                          LoanNoVisible:=TRUE;
                          END;
                    end;
                }
                field("Employer Cases types"; "Employer Cases types")
                {
                    Editable = CaseEmployer;
                }
                field("Case Description"; Description)
                {
                }
                field(Source; Source)
                {
                    Editable = false;
                }
                field("Caller Reffered To"; "Caller Reffered To")
                {
                    Caption = ' Escalate Case to:';
                }
                field("Escalated User Email"; "Escalated User Email")
                {
                }
                field("Date of Escalation"; "Date of Escalation")
                {
                    Editable = false;
                }
                field("Time of Escalation"; "Time of Escalation")
                {
                    Editable = false;
                }
                field("Date Resolved"; "Date Resolved")
                {
                    Editable = false;
                }
                field("Time Resolved"; "Time Resolved")
                {
                    Editable = false;
                }
                field("Resolved User"; "Resolved User")
                {
                    Caption = 'Resolved By';
                }
            }
            group("Employer Information")
            {
                Visible = false;
                field("Company No"; "Company No")
                {
                }
                field("Company Name"; "Company Name")
                {
                }
                field("Company Address"; "Company Address")
                {
                }
                field("Company postal code"; "Company postal code")
                {
                }
                field("Company Telephone"; "Company Telephone")
                {
                }
                field("Company Email"; "Company Email")
                {
                }
                field("Company website"; "Company website")
                {
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Detailed Member Page")
            {
                Promoted = true;
                PromotedCategory = New;
            }
            action("Escalate Case")
            {
                Promoted = true;
                Image = SendTo;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    //Check if Issue already escalated
                    IF "Date of Escalation"<>0D THEN
                      BEGIN
                        ERROR('Case already Escalated to %1',"Caller Reffered To");
                        END;




                    //Get Case Information===============================================================================================
                     // IF "Calling As"="Calling As"::"As Member" THEN

                      IF CONFIRM('Create a case  for '+"Member Name"+'.The case  will be given a new case Number. Continue?',FALSE)=TRUE THEN

                         BEGIN
                          //Create Invest Account
                          IF CaseSetup.GET THEN BEGIN
                          CaseSetup.TESTFIELD(CaseSetup."Cases nos");
                             CaseNO:=NoSeriesMgt.GetNextNo(CaseSetup."Cases nos", 0D);
                             IF CaseNO<>'' THEN BEGIN
                              CASEM.INIT;
                              CASEM."Enquiry Number":=CaseNO;
                              CASEM."Member No.":="Member No";
                              CASEM."Member No":="Member No";
                              CASEM."Member Name":="Member Name";
                              CASEM."Loan Balance":="Loan Balance";
                              CASEM."Share Capital":="Share Capital";
                              CASEM."Current Deposits":="Current Deposits";
                              CASEM."ID No":="ID No";
                              CASEM.Gender:=Gender;
                              CASEM."FOSA Account.":="Fosa account";
                              CASEM."Account Name.":="Member Name";
                              CASEM."Loan No":="Loan No";
                              CASEM."Date of Complaint":=TODAY;
                              CASEM."Type of cases":="Type of Cases";
                              CASEM."Case Description":=Description;
                              CASEM."Time Sent":=TIME;
                              CASEM."Date Sent":=TODAY;
                              CASEM."Case Received  Date":=TODAY;
                              CASEM."Captured On":="Captured On";
                              CASEM."Captured By":="Captured By";
                              CASEM."Date of Escalation":="Date of Escalation";
                              CASEM."Time of Escalation":="Time of Escalation";
                              CASEM."Receive date":=TODAY;
                              CASEM."Caller Reffered To":="Caller Reffered To";
                              CASEM."Case Description":=Description;
                              CASEM."Employment Info":="Employment Info";
                              //CASEM."Employer Code":="Employer Code";
                              CASEM."Employer Name":="Employer Name";
                              CASEM."Others Details":="Others Details";
                              CASEM."Employment Terms":="Employment Terms";
                              CASEM."Employer Type":="Employer Type";
                              CASEM."Business Name":="Business Name";
                              CASEM."Nature Of Business":="Nature Of Business";
                              CASEM."Expected Monthly Income":="Expected Monthly Income";
                              CASEM.Industry:=Industry;
                              CASEM."Physical Business Location":="Physical Business Location";
                              CASEM."Date of Employment":="Date of Employment";
                              CASEM."Year of Commence":="Year of Commence";
                              CASEM."Date of Employment":="Date of Employment";
                              CASEM."Referee Member No":="Referee Member No";
                              CASEM."Referee Name":="Referee Name";
                              CASEM."Referee ID No":="Referee ID No";
                              CASEM."Referee Mobile Phone No":="Referee Mobile Phone No";
                              IF CASEM."Enquiry Number"<>'' THEN
                              Send:=TRUE;

                              //Update Case Details==============================================
                              ObjCaseDetails.RESET;
                              ObjCaseDetails.SETRANGE(ObjCaseDetails."Case No",No);
                              IF ObjCaseDetails.FINDSET THEN
                                BEGIN
                                  REPEAT
                                  ObjCaseDetails2.INIT;
                                  ObjCaseDetails2."Case No":=CaseNO;
                                  ObjCaseDetails2."Case Type":=ObjCaseDetails."Case Type";
                                  ObjCaseDetails2."Case Details":=ObjCaseDetails."Case Details";
                                  ObjCaseDetails2.INSERT;
                                  UNTIL ObjCaseDetails.NEXT=0;
                                  END;
                              //End Update Case Details==============================================
                     END;
                     CASEM.INSERT(TRUE);
                     MESSAGE('Member Case successfully Escalated ');
                     "Date of Escalation":=TODAY;
                     "Time of Escalation":=TIME;
                     FnSendEmailNotification();
                     END;
                     END;
                    //END;

                     //Company Case============================================================================================================
                     IF "Calling As"="Calling As"::"As Employer" THEN BEGIN
                      IF ("Calling For"="Calling For"::Appreciation )OR ("Calling For"="Calling For"::Criticism )OR ("Calling For"="Calling For"::Payment ) OR("Calling For"="Calling For"::" ")THEN BEGIN
                        TESTFIELD("Employer Cases types");TESTFIELD("Query Code");
                             Sure:=CONFIRM('Create a case  for '+"Member Name"+'.The case  will be given a new case Number. Continue?');
                      IF Sure THEN
                         BEGIN

                          IF CaseSetup.GET THEN BEGIN
                          CaseSetup.TESTFIELD(CaseSetup."Cases nos");
                             CaseNO:=NoSeriesMgt.GetNextNo(CaseSetup."Cases nos", 0D);
                         IF CaseNO<>'' THEN
                           BEGIN
                                 CASEM.INIT;
                                 CASEM."Enquiry Number":=CaseNO;
                                 CASEM."Company No":="Query Code";
                                 CASEM."Company Name":="Company Name";
                                 CASEM."Company Address":="Company Address";
                                 CASEM."Company Email":="Company Email";
                                 CASEM."Date of Complaint":=TODAY;
                                 CASEM."Case Received  Date":=TODAY;
                                 CASEM."Company postal code":="Company postal code";
                                 CASEM."Company Telephone":="Company Telephone";
                                 CASEM."Type of cases":="Employer Cases types";
                                 CASEM."Time Sent":=TIME;
                                 CASEM."Date Sent":=TODAY;
                                 CASEM."Receive date":=TODAY;
                                 CASEM."Caller Reffered To":="Caller Reffered To";
                                 CASEM."Case Description":=Description;
                                 IF CASEM."Enquiry Number"<>'' THEN
                                   Send:=TRUE;
                                   MESSAGE('Employer Case created ');
                             END;
                             CASEM.INSERT(TRUE);
                        END;
                        END;
                        END;
                        END;
                end;
            }
            action("Mark Resolved")
            {
                Promoted = true;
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
                RunPageLink = "Application No" = field(No);
                Promoted = true;
                Image = Form;
                PromotedCategory = Process;
            }
        }
    }

    var
        Cust: Record Customer;
        CustCare: Record "General Equiries.";
        CQuery: Record "General Equiries.";
        LeadM: Record "Lead Management";
        entry: Integer;
        vend: Record Vendor;
        CASEM: Record "Cases Management";
        AsEmployer: Boolean;
        Asmember: Boolean;
        AsNonmember: Boolean;
        Asother: Boolean;
        Ascase: Boolean;
        Leadacc: Record "Lead Management";
        LeadAcc2: Record "Lead Management";
        OK: Boolean;
        LeadSetup: Record "Crm General Setup.";
        LeadNo: Code[10];
        NoSeriesMgt: Codeunit "No. Series";
        CaseNO: Code[10];
        CaseSetup: Record "Crm General Setup.";
        Sure: Boolean;
        Yah: Boolean;
        CaseEnabled: Boolean;
        CaseEmployer: Boolean;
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
        ObjCaseDetails: Record "Case Details";
        ObjCaseDetails2: Record "Case Details";
        CaseNotification: Label '<p style="font-family:Verdana,Arial;font-size:10pt">Dear<b> %1,</b></p><p style="font-family:Verdana,Arial;font-size:9pt">Case Resolution Notification</p><p style="font-family:Verdana,Arial;font-size:9pt">You have been assigned a Member case no: %2  belonging to Member No  %3  by %4.Login to the case management module to see full details of the case,</p><p style="font-family:Verdana,Arial;font-size:9pt"> </b></p><br>Regards<p>%5</p><p><b>KINGDOM SACCO LTD</b></p>';

    local procedure FnSendEmailNotification()
    var
        SMTPSetup: Record "Email Account" temporary;
        smtpsetupScenario: Codeunit "Email Scenario";
        SMTPMail: Codeunit "Email Message";
        smtpmailEmail: Codeunit Email;
        FileName: Text[100];
        Attachment: Text[250];
        CompanyInfo: Record "Company Information";
    begin
        /*SMTPSetup.GET();

          IF "Escalated User Email"='' THEN
            BEGIN
              ERROR ('Email Address Missing for User' +'-'+ "Caller Reffered To");
            END;
          IF "Escalated User Email"<>'' THEN
            SMTPMail.CreateMessage(SMTPSetup."Email Sender Name",SMTPSetup."Email Sender Address","Escalated User Email",'Case Resolution Notification','',TRUE);
            SMTPMail.AppendBody(STRSUBSTNO(CaseNotification,"Caller Reffered To",No,"Member No",USERID,USERID));
            SMTPMail.AppendBody(SMTPSetup."Email Sender Name");
            SMTPMail.AppendBody('<br><br>');
            SMTPMail.AddAttachment(FileName,Attachment);
            SMTPMail.Send;
            MESSAGE('Email Sent');*/
    end;

    trigger OnOpenPage()
    begin
        AsEmployer:=FALSE;
        Asmember:=FALSE;
        AsNonmember:=FALSE;
        Asother:=FALSE;
        Ascase:=FALSE;
        CaseEmployer:=FALSE;
        CaseEnabled:=FALSE;

        IF "Calling As"="Calling As"::"As Member" THEN BEGIN
          Asmember:=TRUE;
          AsEmployer:=FALSE;
          Ascase:=TRUE;
          CaseEnabled:=TRUE;

            END;
        IF "Calling As"="Calling As"::"As Employer" THEN BEGIN
              AsEmployer:=TRUE;
              Ascase:=TRUE;
              CaseEmployer:=TRUE;

                   END;

        IF "Employment Info"="Employment Info"::Employed THEN BEGIN
          EmployerCodeEditable:=FALSE;
          DepartmentEditable:=FALSE;
          TermsofEmploymentEditable:=TRUE;
          ContractingEditable:=FALSE;
          EmployedEditable:=FALSE;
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
          IF "Employment Info"="Employment Info"::Contracting THEN BEGIN
          ContractingEditable:=FALSE;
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
          OthersEditable:=FALSE;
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
          OccupationEditable:=FALSE;
          EmployerCodeEditable:=FALSE;
          DepartmentEditable:=FALSE;
          TermsofEmploymentEditable:=FALSE;
          ContractingEditable:=FALSE;
          EmployedEditable:=FALSE;
          NatureofBussEditable:=FALSE;
          IndustryEditable:=FALSE;
          BusinessNameEditable:=FALSE;
          PhysicalBussLocationEditable:=TRUE;
          YearOfCommenceEditable:=FALSE;
          PositionHeldEditable:=FALSE;
          EmploymentDateEditable:=FALSE;
          EmployerAddressEditable:=FALSE

        END;

        LoanNoVisible:=FALSE;
        IF "Type of Cases"="Type of Cases"::Loan THEN BEGIN
          LoanNoVisible:=TRUE;
          END;
    end;

    trigger OnAfterGetRecord()
    begin
        AsEmployer:=FALSE;
        Asmember:=FALSE;
        AsNonmember:=FALSE;
        Asother:=FALSE;
        Ascase:=FALSE;
        CaseEmployer:=FALSE;
        CaseEnabled:=FALSE;
        IF "Calling As"="Calling As"::"As Member" THEN BEGIN
          Asmember:=TRUE;
          AsEmployer:=TRUE;
          Ascase:=TRUE;
          CaseEnabled:=TRUE;

           END;
          IF "Calling As"="Calling As"::"As Non Member" THEN BEGIN
            AsNonmember:=TRUE;
             Asother:=TRUE;
            END;
            IF "Calling As"="Calling As"::"As Employer" THEN BEGIN
              AsEmployer:=TRUE;
              Asother:=TRUE;
              Ascase:=TRUE;
              CaseEmployer:=TRUE;
                    END;

        IF "Employment Info"="Employment Info"::Employed THEN BEGIN
          EmployerCodeEditable:=FALSE;
          DepartmentEditable:=FALSE;
          TermsofEmploymentEditable:=TRUE;
          ContractingEditable:=FALSE;
          EmployedEditable:=FALSE;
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
          IF "Employment Info"="Employment Info"::Contracting THEN BEGIN
          ContractingEditable:=FALSE;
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
          OthersEditable:=FALSE;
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
          OccupationEditable:=FALSE;
          EmployerCodeEditable:=FALSE;
          DepartmentEditable:=FALSE;
          TermsofEmploymentEditable:=FALSE;
          ContractingEditable:=FALSE;
          EmployedEditable:=FALSE;
          NatureofBussEditable:=FALSE;
          IndustryEditable:=FALSE;
          BusinessNameEditable:=FALSE;
          PhysicalBussLocationEditable:=TRUE;
          YearOfCommenceEditable:=FALSE;
          PositionHeldEditable:=FALSE;
          EmploymentDateEditable:=FALSE;
          EmployerAddressEditable:=FALSE

        END;


        LoanNoVisible:=FALSE;
        IF "Type of Cases"="Type of Cases"::Loan THEN BEGIN
          LoanNoVisible:=TRUE;
          END;
    end;
}
