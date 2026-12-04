codeunit 50012 HRPortal
{

    trigger OnRun()
    begin
        //generatePayslip('NCIA00001',010618D);
        //generateP9('20082',CURRENTDATETIME,CURRENTDATETIME);
         //imprestGeneralDetails('DBSL' ,'','subject' ,'objective','estinationNarration',TODAY,10,'','');
    end;

    var
        Employee: Record Employee;
        objMail: Codeunit "Email Message";
        objmailEmail: Codeunit Email;
        HRPortalUsers: Record HRPortalUsers;
        leaveApplications: Record "HR Leave Application";
        HrJobsApplicants: Record "Hr Jobs Applicants";
        JobApplicantHobbies: Record "Job Applicant Hobbies";
        JobApplicantReferees: Record "Job Applicant Referees";
        JobApplicantsQualifications: Record "Job Applicants Qualifications";
        CompanyJobs: Record "Company Jobs";
        JobPositionApplications: Record "Job Position Applications";
        FILESPATH: Label '\\navtestserver\hrportal\Downloads\';
        ImprestMemo: Record "Imprest Memo";
        LegInstr: InStream;
        LegOutStr: OutStream;
        LegText: Text;
        Leg: BigText;
        obj: BigText;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        Payments: Record Payments;
        Payments1: Record Payments;
        Payments2: Record Payments;
        PurchaseHeader: Record "Purchase Header";

    procedure resetPassword("employeeNumber-idNumber": Code[20]) status: Text
    begin
        status:='danger*Account not found';
        Employee.RESET;
        Employee.SETRANGE(Employee."No.", "employeeNumber-idNumber");
        IF Employee.FINDSET THEN BEGIN
         status:= myResetPass(Employee);
          END ELSE BEGIN
            Employee.RESET;
        Employee.SETRANGE(Employee."ID Number", "employeeNumber-idNumber");
        IF Employee.FINDSET THEN BEGIN
          status:=myResetPass(Employee);
          END ELSE BEGIN
            IF HrJobsApplicants.GET("employeeNumber-idNumber") THEN BEGIN
              //reset password for external
              status:= myResetPassExternal(HrJobsApplicants);
              END ELSE BEGIN
            status:='danger*Account with the given credentials does not exist';
                END;
            END;
            END;
        /*objMail.CreateMessage('CIC Pension','life.pensionws@cic.co.ke', recipient, subject, content, TRUE);
        objMail.Send();*/
    end;

    local procedure myResetPass(Employee: Record Employee) status: Text
    var
        employeeEmail: Text;
        password: Integer;
        passwordOk: Boolean;
        SMTPMailSetup: Record "Email Account" temporary;
        smtpmailsetupScenario: Codeunit "Email Scenario";
    begin
        employeeEmail:=Employee."Company E-Mail";
        IF employeeEmail='' THEN BEGIN
          status:='danger*You have not added company email to the selected employee. Kindly update and try again';
          END ELSE BEGIN
            passwordOk:= FALSE;
            REPEAT
            password:= RANDOM(9999);
              IF password >1000 THEN
                passwordOk:=TRUE;
              UNTIL passwordOk=TRUE;
              HRPortalUsers.RESET;
              HRPortalUsers.SETRANGE(HRPortalUsers.employeeNo, Employee."No.");
              IF HRPortalUsers.FINDSET THEN BEGIN
                HRPortalUsers.password:= FORMAT(password);
                HRPortalUsers.changedPassword:= FALSE;
                HRPortalUsers.MODIFY(TRUE);
                END ELSE BEGIN
                  HRPortalUsers.INIT;
                  HRPortalUsers.employeeNo:= Employee."No.";
                  HRPortalUsers.IdNo:= Employee."ID Number";
                  HRPortalUsers.password:=FORMAT(password);
                  HRPortalUsers.changedPassword:= FALSE;
                  HRPortalUsers.INSERT(TRUE);
                  END;
                  smtpmailsetupScenario.GetDefaultEmailAccount(SMTPMailSetup);
            objMail.Create(employeeEmail, 'Password Reset', 'Your one time password is <strong>'+FORMAT(password)+'</strong>', TRUE);
            if not objmailEmail.Send(objMail, Enum::"Email Scenario"::Default) then
                Error(GetLastErrorText());
            status:='success*We have sent a one time password to your email ('+employeeEmail+'). Use it to log in to your account';
            END;
    end;

    local procedure myResetPassExternal(HrJobsApplicants: Record "Hr Jobs Applicants") status: Text
    var
        employeeEmail: Text;
        password: Integer;
        passwordOk: Boolean;
    begin
        employeeEmail:=HrJobsApplicants."E-Mail";
        IF employeeEmail='' THEN BEGIN
          status:='danger*You have not added an email to you account. ';
          END ELSE BEGIN
            passwordOk:= FALSE;
            REPEAT
            password:= RANDOM(9999);
              IF password >1000 THEN
                passwordOk:=TRUE;
              UNTIL passwordOk=TRUE;
              HRPortalUsers.RESET;
              HRPortalUsers.SETRANGE(HRPortalUsers.IdNo, HrJobsApplicants."ID Number");
              IF HRPortalUsers.FINDSET THEN BEGIN
                HRPortalUsers.password:= FORMAT(password);
                HRPortalUsers.changedPassword:= FALSE;
                HRPortalUsers.MODIFY(TRUE);
                END ELSE BEGIN
                  HRPortalUsers.INIT;
                  HRPortalUsers.employeeNo:= Employee."No.";
                  HRPortalUsers.IdNo:= Employee."ID Number";
                  HRPortalUsers.password:=FORMAT(password);
                  HRPortalUsers.changedPassword:= FALSE;
                  HRPortalUsers.INSERT(TRUE);
                  END;
            objMail.Create(employeeEmail, 'Password Reset', 'Your one time password is <strong>'+FORMAT(password)+'</strong>', TRUE);
            if not objmailEmail.Send(objMail, Enum::"Email Scenario"::Default) then
                Error(GetLastErrorText());
            status:='success*We have sent a on time password to your email ('+employeeEmail+'). Use it to log in to your account';
            END;
    end;

    procedure leaveApplication(leaveNo: Code[50]; employeeNumber: Code[20]; leaveType: Code[20]; daysApplied: Integer; lStartDate: DateTime; phoneNumber: Code[20]; emailAddress: Text; examdetails: Text; dateOfExam: DateTime; previousAttempts: Integer) status: Text
    var
        HRLeaveApplication1: Record "HR Leave Application";
    begin
        status:='danger*Your leave application failed';
        Employee.RESET;
        Employee.SETRANGE("No.", employeeNumber);
        IF Employee.FINDSET THEN BEGIN
          IF leaveNo='' THEN BEGIN //a new leave
          leaveApplications.INIT;
          leaveApplications."Employee No":= employeeNumber;
          leaveApplications.VALIDATE("Employee No");
          leaveApplications."Leave Type":= leaveType;
          leaveApplications.VALIDATE("Leave Type");
          leaveApplications."Days Applied":= daysApplied;
          leaveApplications."Start Date":= DT2DATE(lStartDate);
          leaveApplications."Cell Phone Number":= phoneNumber;
          leaveApplications."E-mail Address":= emailAddress;
          leaveApplications."Details of Examination":= examdetails;
          leaveApplications."Date of Exam":= DT2DATE(dateOfExam);
          leaveApplications."Number of Previous Attempts":= FORMAT(previousAttempts);
           leaveApplications.VALIDATE("Days Applied");
            leaveApplications.VALIDATE("Date of Exam");
          IF leaveApplications.INSERT(TRUE) THEN BEGIN
            leaveApplications."Employee No":=employeeNumber;
            leaveApplications.VALIDATE("Employee No");
            leaveApplications.VALIDATE("Start Date");
            leaveApplications.MODIFY(TRUE);
            status:= 'success*Your leave application was successfully placed *'+leaveApplications."Application Code";

            END;
            END ELSE BEGIN //existing leave application
                leaveApplications.RESET;
                leaveApplications.SETRANGE("Employee No", employeeNumber);
                leaveApplications.SETRANGE("Application Code", leaveNo);
                leaveApplications.SETRANGE(Status, leaveApplications.Status::Open);
                IF leaveApplications.FINDSET THEN BEGIN
                    leaveApplications."Employee No":= employeeNumber;
                    leaveApplications.VALIDATE("Employee No");
                    leaveApplications."Leave Type":= leaveType;
                    leaveApplications.VALIDATE("Leave Type");
                    leaveApplications."Days Applied":= daysApplied;
                    leaveApplications."Start Date":= DT2DATE(lStartDate);
                    leaveApplications."Cell Phone Number":= phoneNumber;
                    leaveApplications."E-mail Address":= emailAddress;
                    leaveApplications."Details of Examination":= examdetails;
                    leaveApplications."Date of Exam":= DT2DATE(dateOfExam);
                    leaveApplications."Number of Previous Attempts":= FORMAT(previousAttempts);
                     leaveApplications.VALIDATE("Days Applied");
                      leaveApplications.VALIDATE("Date of Exam");
                    IF leaveApplications.MODIFY(TRUE) THEN BEGIN
                      leaveApplications."Employee No":=employeeNumber;
                      leaveApplications.VALIDATE("Employee No");
                      leaveApplications.VALIDATE("Start Date");
                      leaveApplications.MODIFY(TRUE);
                      status:= 'success*Your leave application was successfully updated *'+leaveApplications."Application Code";

                      END;
                  END ELSE BEGIN
                    status:='danger*A leave application with the given code does not exist, you are not the owner or is no longer open';
                    END;
              END;
        END ELSE BEGIN
          status:='danger*The selected employee does not exist';
          END;
    end;

    procedure generatePayslip(employeeNumber: Code[20]; payPeriod: DateTime) status: Text
    begin
        /*status:='danger*could not generate your statement';
        Employee.RESET;
        Employee.SETRANGE(Employee."No.", employeeNumber);
        IF Employee.FINDSET THEN BEGIN
          Employee.RESET;
          Employee.SETRANGE(Employee."No.", employeeNumber);
          Employee.SETRANGE("Pay Period Filter", DT2DATE(payPeriod));
          IF Employee.FINDSET THEN BEGIN
            REPORT.SAVEASPDF(89028, FILESPATH+employeeNumber+'.pdf',Employee);
            IF FILE.EXISTS(FILESPATH+employeeNumber+'.pdf') THEN
              status:='success*Generated*Downloads\'+employeeNumber+'.pdf';
            END;
          END ELSE BEGIN
            status:='danger*Employee not found';
            END;
        */
    end;

    procedure generateP9(employeeNumber: Code[20]; startDate: DateTime; endDate: DateTime) status: Text
    begin
        status:='danger*could not generate your statement';
        Employee.RESET;
        Employee.SETRANGE(Employee."No.", employeeNumber);
        IF Employee.FINDSET THEN BEGIN
          Employee.RESET;
          Employee.SETRANGE(Employee."No.", employeeNumber);

          IF Employee.FINDSET THEN BEGIN
              Employee.SETFILTER("Date Filter", FORMAT(FORMAT(startDate)  +'..'+ FORMAT(endDate)));
            REPORT.SAVEASPDF(69019, FILESPATH+employeeNumber+'.pdf',Employee);
            IF FILE.EXISTS(FILESPATH+employeeNumber+'.pdf') THEN
              status:='success*Generated*Downloads\'+employeeNumber+'.pdf';
            END;
          END ELSE BEGIN
            status:='danger*Employee not found';
            END;
    end;

    procedure register("First Name": Text; "Middle Name": Text; "Last name": Text; "Email Address": Text; "Phone Number": Code[20]; "idNumber/Passport": Code[20]; citizenship: Code[20]; gender: Text) status: Text
    var
        password: Integer;
        passwordOk: Boolean;
    begin
        //check that the user does not exist by id
        //check that the user does not exist by email
        status:='danger*Your account could not be created';
        HrJobsApplicants.RESET;
        HrJobsApplicants.SETRANGE("ID Number", "idNumber/Passport");
        IF HrJobsApplicants.FINDSET THEN BEGIN
          status:= 'danger*Another user with the given id number already exists. ';
          END ELSE BEGIN
          HrJobsApplicants.RESET;
          HrJobsApplicants.SETRANGE("E-Mail", "Email Address");
          IF HrJobsApplicants.FINDSET THEN BEGIN
              status:= 'danger*Another user with the given email address already exists. ';
          END ELSE BEGIN
            //check employee
            Employee.RESET;
            Employee.SETRANGE(Employee."ID Number", "idNumber/Passport");
            IF Employee.FINDSET THEN BEGIN
                status:= 'danger*Your account could not be created since you have been registered as an employee. ';
              END ELSE BEGIN
        //create account
                HrJobsApplicants.INIT;
                HrJobsApplicants."ID Number":= "idNumber/Passport";
                HrJobsApplicants."First Name":= "First Name";
                HrJobsApplicants."Middle Name":="Middle Name";
                HrJobsApplicants."Last Name":="Last name";
                HrJobsApplicants."E-Mail":="Email Address" ;
                HrJobsApplicants."Cell Phone Number":="Phone Number";
                HrJobsApplicants.Citizenship:=citizenship;
                    HrJobsApplicants.Gender:=HrJobsApplicants.Gender::Female;
                IF gender= 'male' THEN
                HrJobsApplicants.Gender:=HrJobsApplicants.Gender::Male;
                IF HrJobsApplicants.INSERT(TRUE) THEN BEGIN
                  passwordOk:= FALSE;
                    REPEAT
                    password:= RANDOM(9999);
                      IF password >1000 THEN
                        passwordOk:=TRUE;
                UNTIL passwordOk=TRUE;
                //create account
                HRPortalUsers.INIT;
                HRPortalUsers.IdNo:= "idNumber/Passport";
                HRPortalUsers.password:= FORMAT(password);
                IF HRPortalUsers.INSERT(TRUE) THEN BEGIN
                objMail.Create("Email Address", 'One Time Password', 'Your one time password is <strong>'+FORMAT(password)+'</strong>', TRUE);
            if not objmailEmail.Send(objMail, Enum::"Email Scenario"::Default) then
                Error(GetLastErrorText());
                    status:= 'success*Your account was successfully created. Please refer to the next instructions sent via email ';
                  END ELSE BEGIN
                    HrJobsApplicants.DELETE;
                      status:= 'danger*Your account could not be created. Please try again later ';
                    END;
                  END ELSE BEGIN
                      status:= 'danger*Your account could not be created. Please try again later ';
                    END;
                END;
            END;
            END;
    end;

    procedure addHobby(idNumber: Code[20]; hobby: Text) status: Text
    begin
        status:='danger*The hobby could not be added';
        IF HrJobsApplicants.GET(idNumber) THEN BEGIN
          JobApplicantHobbies.INIT;
          JobApplicantHobbies."Id No":= idNumber;
          JobApplicantHobbies.Hobby:= hobby;
          IF JobApplicantHobbies.INSERT(TRUE) THEN BEGIN
            status:='success*The hobby was successfully added';
            END ELSE BEGIN
              status:='danger*The hobby could not be added';
              END;
          END ELSE BEGIN
            status:='danger*The selected employee does not exist';
        END;
        EXIT(status);
    end;

    procedure updateGeneralDetails(idNumber: Code[20]; firstName: Text; middleName: Text; lastName: Text; initials: Text; firstLanguage: Code[20]; firstLanguageRead: Boolean; firstLanguageWrite: Boolean; firstLanguageSpeak: Boolean; secondLanguage: Code[20]; secondLanguageRead: Boolean; secondLanguageWrite: Boolean; secondLanguageSpeak: Boolean; additionalLanguage: Code[20]; gender: Text; citizenship: Code[20]) status: Text
    begin
        IF HrJobsApplicants.GET(idNumber) THEN BEGIN
          HrJobsApplicants."First Name":=firstName;
          HrJobsApplicants."Middle Name":=middleName;
          HrJobsApplicants."Last Name":=lastName;
          HrJobsApplicants.Initials:= initials;
          HrJobsApplicants."First Language (R/W/S)":=firstLanguage;
          HrJobsApplicants."First Language Read":=firstLanguageRead;
          HrJobsApplicants."First Language Write":=firstLanguageWrite;
          HrJobsApplicants."First Language Speak":=firstLanguageSpeak;
          HrJobsApplicants."Second Language (R/W/S)":=secondLanguage;
          HrJobsApplicants."Second Language Read":=secondLanguageRead;
          HrJobsApplicants."Second Language Write":=secondLanguageWrite;
          HrJobsApplicants."Second Language Speak":=secondLanguageSpeak;
           HrJobsApplicants."Additional Language":=additionalLanguage;
           IF gender='Female' THEN
           HrJobsApplicants.Gender:=HrJobsApplicants.Gender::Female;
           IF gender='Male' THEN
           HrJobsApplicants.Gender:=HrJobsApplicants.Gender::Male;
           HrJobsApplicants.Citizenship:=citizenship;
           IF HrJobsApplicants.MODIFY(TRUE) THEN BEGIN
             status:='success*Your profile was successfully updated';
             END ELSE BEGIN
               status:='danger*Your profile could not be updated. Please try again later';
               END;

          END ELSE BEGIN
            status:='danger*A user with the given ID Number does not exist';
            END;
    end;

    procedure updatePersonalDetails(idNumber: Code[20]; maritalStatus: Text; ethnicOrigin: Text; disabled: Text; healthAssessment: Boolean; healthAssessmentDate: Date; dateOfBirth: Date) status: Text
    begin
        IF HrJobsApplicants.GET(idNumber) THEN BEGIN
          IF maritalStatus='' THEN
        HrJobsApplicants."Marital Status":= HrJobsApplicants."Marital Status"::" ";
            IF maritalStatus='Single' THEN
        HrJobsApplicants."Marital Status":= HrJobsApplicants."Marital Status"::Single;
              IF maritalStatus='Married' THEN
        HrJobsApplicants."Marital Status":= HrJobsApplicants."Marital Status"::Married;
                IF maritalStatus='Separated' THEN
        HrJobsApplicants."Marital Status":= HrJobsApplicants."Marital Status"::Separated;
                  IF maritalStatus='Divorced' THEN
        HrJobsApplicants."Marital Status":= HrJobsApplicants."Marital Status"::Divorced;
                    IF maritalStatus='Widow(er)' THEN
        HrJobsApplicants."Marital Status":= HrJobsApplicants."Marital Status"::"Widow(er)";
                      IF maritalStatus='Other' THEN
        HrJobsApplicants."Marital Status":= HrJobsApplicants."Marital Status"::Other;
            IF ethnicOrigin='African' THEN
        HrJobsApplicants."Ethnic Origin":= HrJobsApplicants."Ethnic Origin"::African;
                IF ethnicOrigin='Indian' THEN
        HrJobsApplicants."Ethnic Origin":= HrJobsApplicants."Ethnic Origin"::Indian;
                    IF ethnicOrigin='White' THEN
        HrJobsApplicants."Ethnic Origin":= HrJobsApplicants."Ethnic Origin"::White;
                        IF ethnicOrigin='Coloured' THEN
        HrJobsApplicants."Ethnic Origin":= HrJobsApplicants."Ethnic Origin"::Coloured;
                        IF disabled='' THEN
        HrJobsApplicants.Disabled:= HrJobsApplicants.Disabled::" ";
                        IF disabled='No' THEN
        HrJobsApplicants.Disabled:= HrJobsApplicants.Disabled::No;
                        IF disabled='Yes' THEN
        HrJobsApplicants.Disabled:= HrJobsApplicants.Disabled::Yes;
          HrJobsApplicants."Health Assesment?":= healthAssessment;
          HrJobsApplicants."Health Assesment Date":=healthAssessmentDate;
          HrJobsApplicants."Date Of Birth":= dateOfBirth;
           IF HrJobsApplicants.MODIFY(TRUE) THEN BEGIN
             status:='success*Your profile was successfully updated'+FORMAT(healthAssessmentDate);
             END ELSE BEGIN
               status:='danger*Your profile could not be updated. Please try again later';
               END;
          END ELSE BEGIN
            status:='danger*A user with the given ID Number does not exist';
            END;
    end;

    procedure updateCommunicationDetails(idNumber: Code[20]; homePhoneNumber: Text; postalAddress: Text; postalAddress2: Text; postalAddress3: Text; residentialAddress: Text; residentialAddress2: Text; residentialAddress3: Text; cellPhoneNumber: Text; workPhoneNumber: Text; extension: Text; fax: Text; postCode: Code[20]; postCode2: Code[20]) status: Text
    begin
        IF HrJobsApplicants.GET(idNumber) THEN BEGIN
          HrJobsApplicants."Home Phone Number":= homePhoneNumber;
          HrJobsApplicants."Postal Address":= postalAddress;
          HrJobsApplicants."Postal Address2":= postalAddress2;
          HrJobsApplicants."Postal Address3":= postalAddress3;
          HrJobsApplicants."Residential Address":= residentialAddress;
          HrJobsApplicants."Residential Address2":=residentialAddress2;
          HrJobsApplicants."Residential Address3":= residentialAddress3;
          HrJobsApplicants."Cell Phone Number":=cellPhoneNumber;
          HrJobsApplicants."Work Phone Number":=workPhoneNumber;
          HrJobsApplicants."Ext.":=extension;
          HrJobsApplicants."Fax Number":=fax;
          HrJobsApplicants."Post Code":=postCode;
          HrJobsApplicants."Post Code2":=postCode2;
        IF HrJobsApplicants.MODIFY(TRUE) THEN BEGIN
             status:='success*Your profile was successfully updated';
             END ELSE BEGIN
               status:='danger*Your profile could not be updated. Please try again later';
               END;
          END ELSE BEGIN
            status:='danger*A user with the given ID Number does not exist';
            END;
    end;

    procedure addReferee(idNumber: Code[20]; refName: Text; refDesignation: Text; refInstitution: Text; refAddress: Text; refTelephone: Text; refEmail: Text) status: Text
    begin
        //JobApplicantReferees
        IF HrJobsApplicants.GET(idNumber) THEN BEGIN
          JobApplicantReferees.INIT;
          JobApplicantReferees."Id Number":=idNumber;
          JobApplicantReferees.Names:= refName;
          JobApplicantReferees.Designation:=refDesignation;
          JobApplicantReferees.Institution:=refInstitution;
          JobApplicantReferees.Address:=refAddress;
          JobApplicantReferees."Telephone No":=refTelephone;
          JobApplicantReferees."E-Mail":=refEmail;
          IF JobApplicantReferees.INSERT(TRUE) THEN BEGIN
            status:='success*The referee was successfully added';
            END ELSE BEGIN
              status:='danger*The referee could not be added';
              END;
          END ELSE BEGIN
            status:='danger*A user with the given ID Number does not exist';
            END;
    end;

    procedure addQualification(idNumber: Code[20]; qualificationType: Text; qualificationCode: Code[20]; qualificationFrom: Date; qualificationTo: Date; institution: Text) status: Text
    begin
        IF HrJobsApplicants.GET(idNumber) THEN BEGIN
          JobApplicantsQualifications.INIT;
          JobApplicantsQualifications."Id No":= idNumber;
         JobApplicantsQualifications."Qualification Type":=qualificationType ;
          JobApplicantsQualifications."Qualification Code":= qualificationCode;
          JobApplicantsQualifications.VALIDATE("Qualification Code");
          JobApplicantsQualifications."From Date":=qualificationFrom;
          JobApplicantsQualifications."To Date":=qualificationTo;
          JobApplicantsQualifications."Institution/Company":=institution;
          IF JobApplicantsQualifications.INSERT(TRUE) THEN BEGIN
            status:='success*The qualification was successfully added';
            END ELSE BEGIN
              status:='danger*The qualification could not be added';
              END;
          END ELSE BEGIN
            status:='danger*A user with the given ID Number does not exist';
            END;
    end;

    procedure apply(idNumber: Code[20]; jobId: Code[20]) status: Text
    begin
        IF HrJobsApplicants.GET(idNumber) THEN BEGIN
          CompanyJobs.RESET;
          CompanyJobs.SETRANGE("Job ID", jobId);
          CompanyJobs.SETRANGE(Advertised, TRUE);
          IF CompanyJobs.FINDSET THEN BEGIN
            IF CompanyJobs."Vacant Positions">0 THEN BEGIN
              //apply for job
              //check if user has already applied for the job
              JobPositionApplications.RESET;
              JobPositionApplications.SETRANGE(JobPositionApplications."Job Applied For", jobId);
              JobPositionApplications.SETRANGE(JobPositionApplications."ID Number", idNumber);
              IF JobPositionApplications.FINDSET THEN BEGIN
                status:='danger*It seems you have already applied for this position. Please try another position';
                END ELSE BEGIN
                  JobPositionApplications.INIT;
                  JobPositionApplications."First Name":= HrJobsApplicants."First Name";
                  JobPositionApplications."Middle Name":= HrJobsApplicants."Middle Name";
                  JobPositionApplications."Last Name":= HrJobsApplicants."Last Name";
                  JobPositionApplications.Initials:= HrJobsApplicants.Initials;
                  JobPositionApplications."First Language (R/W/S)":= HrJobsApplicants."First Language (R/W/S)";
                  JobPositionApplications."First Language (R/W/S)":= HrJobsApplicants."First Language (R/W/S)";
                  JobPositionApplications."ID Number":= HrJobsApplicants."ID Number";
                  JobPositionApplications."Job Applied For":= jobId;
                  JobPositionApplications."Second Language (R/W/S)":= HrJobsApplicants."Second Language (R/W/S)";
                  JobPositionApplications."Second Language Read":= HrJobsApplicants."Second Language Read";
                  JobPositionApplications."Second Language Speak":= HrJobsApplicants."Second Language Speak";
                  JobPositionApplications."Second Language Write":= HrJobsApplicants."Second Language Write";
                  JobPositionApplications."Additional Language":= HrJobsApplicants."Additional Language";
                  JobPositionApplications."Applicant Type":= JobPositionApplications."Applicant Type"::External;
                  JobPositionApplications.Gender:= HrJobsApplicants.Gender;
                  JobPositionApplications.Citizenship:= HrJobsApplicants.Citizenship;
                  JobPositionApplications.VALIDATE(Citizenship);
                  JobPositionApplications."Marital Status":= HrJobsApplicants."Marital Status";
                  JobPositionApplications."Ethnic Origin":= HrJobsApplicants."Ethnic Origin";
                  JobPositionApplications.Disabled:= HrJobsApplicants.Disabled;
                  JobPositionApplications."Health Assesment?":= HrJobsApplicants."Health Assesment?";
                  JobPositionApplications."Health Assesment Date":= HrJobsApplicants."Health Assesment Date";
                  JobPositionApplications."Date Of Birth":= HrJobsApplicants."Date Of Birth";
                  JobPositionApplications.Age:= HrJobsApplicants.Age;
                  JobPositionApplications."Home Phone Number":= HrJobsApplicants."Home Phone Number";
                  JobPositionApplications."Postal Address":= HrJobsApplicants."Postal Address";
                  JobPositionApplications."Postal Address2":= HrJobsApplicants."Postal Address2";
                  JobPositionApplications."Postal Address3":= HrJobsApplicants."Postal Address3";
                  JobPositionApplications."Post Code":= HrJobsApplicants."Post Code";
                  JobPositionApplications."Post Code2":= HrJobsApplicants."Post Code2";
                  JobPositionApplications."Cell Phone Number":= HrJobsApplicants."Cell Phone Number";
                  JobPositionApplications."Work Phone Number":= HrJobsApplicants."Work Phone Number";
                  JobPositionApplications."Ext.":= HrJobsApplicants."Ext.";
                  JobPositionApplications."E-Mail":= HrJobsApplicants."E-Mail";
                  JobPositionApplications."Fax Number":= HrJobsApplicants."Fax Number";
                      IF JobPositionApplications.INSERT(TRUE) THEN BEGIN
                        status:='success*You job application was successfully captured. Thank you';
                        END ELSE BEGIN
                          status:='danger*You application could not be captured. Please try again later';
                          END;
                  END;
              END ELSE BEGIN
                status:='danger*The selected job does not have any open position';
                END;
            END ELSE BEGIN
                 status:='danger*The selected job is no longer available';
              END;
           END ELSE BEGIN
            status:='danger*A user with the given ID Number does not exist';
            END;
    end;

    procedure imprestGeneralDetails(employeeNo: Code[50]; imprestNo: Code[20]; subject: Text; objective: Text; destinationNarration: Text; travelDate: Date; numberOfDays: Decimal; job: Code[50]; jobTaskNo: Code[50]; fundCode: Code[100]) status: Text
    begin
        status:='danger*Your imprest requisition could not be captured';
        IF imprestNo='' THEN BEGIN
        ImprestMemo.INIT;
        ImprestMemo."Document Type":= ImprestMemo."Document Type"::"Imprest Memo";
        ImprestMemo.Subject:= subject;
        ImprestMemo.VALIDATE(Subject);
        //ImprestMemo.Objective:= objective;
        ImprestMemo."Imprest Naration":= destinationNarration;
        ImprestMemo.VALIDATE("Imprest Naration");
        ImprestMemo."Start Date":=travelDate;
        ImprestMemo.VALIDATE("Start Date");
        ImprestMemo."No. of days":= numberOfDays;
        //ImprestMemo.VALIDATE("No. of days");
        ImprestMemo.Job:= job;
        ImprestMemo.VALIDATE(Job);
        ImprestMemo."Job  Task":= jobTaskNo;
        ImprestMemo.VALIDATE("Job  Task");
        ImprestMemo.Requestor:=employeeNo;
        ImprestMemo.VALIDATE(Requestor);
        //
        IF ImprestMemo.INSERT(TRUE) THEN BEGIN
          ImprestMemo.VALIDATE("No. of days");
          ImprestMemo.Requestor:= employeeNo;
          ImprestMemo.VALIDATE(Requestor);
          ImprestMemo.VALIDATE("Shortcut Dimension 2 Code", fundCode);
          ImprestMemo.MODIFY(TRUE);
          //try updating the blob field
           ImprestMemo.CALCFIELDS(Objective);
                ImprestMemo.Objective.CREATEINSTREAM(LegInstr);
                Leg.READ(LegInstr);
                 LegText:= objective;
                IF LegText<>FORMAT(Leg) THEN
                BEGIN
                       CLEAR(ImprestMemo.Objective);
                       CLEAR(Leg);
                       Leg.ADDTEXT(LegText);
                      ImprestMemo.Objective.CREATEOUTSTREAM(LegOutStr);
                       Leg.WRITE(LegOutStr);
                       ImprestMemo.MODIFY;
                END;

          status:='success*Your imprest requisition was successfully created*'+ImprestMemo."No.";
          END ELSE BEGIN
            status:='danger*Your imprest requisition could not be created';
            END;
        END ELSE BEGIN
          ImprestMemo.RESET;
          ImprestMemo.SETRANGE(Requestor, employeeNo);
          ImprestMemo.SETRANGE("No.", imprestNo);
          ImprestMemo.SETRANGE("Document Type", ImprestMemo."Document Type"::"Imprest Memo");
          ImprestMemo.SETRANGE(Status, ImprestMemo.Status::Open);
          IF ImprestMemo.FINDSET THEN BEGIN
                ImprestMemo."Document Type":= ImprestMemo."Document Type"::"Imprest Memo";
                ImprestMemo.Subject:= subject;
                ImprestMemo.VALIDATE(Subject);
                //ImprestMemo.Objective:= objective;
                ImprestMemo."Imprest Naration":= destinationNarration;
                ImprestMemo.VALIDATE("Imprest Naration");
                ImprestMemo."Start Date":=travelDate;
                ImprestMemo.VALIDATE("Start Date");
                ImprestMemo."No. of days":= numberOfDays;
                //ImprestMemo.VALIDATE("No. of days");
                ImprestMemo.Job:= job;
                ImprestMemo.VALIDATE(Job);
                ImprestMemo."Job  Task":= jobTaskNo;
                ImprestMemo.VALIDATE("Job  Task");
                ImprestMemo.Requestor:=employeeNo;
                ImprestMemo.VALIDATE(Requestor);
                IF ImprestMemo.MODIFY(TRUE) THEN BEGIN
                  ImprestMemo.VALIDATE("No. of days");
                  ImprestMemo.Requestor:= employeeNo;
                  ImprestMemo.VALIDATE(Requestor);
                  ImprestMemo.VALIDATE("Shortcut Dimension 2 Code", fundCode);
                  ImprestMemo.MODIFY(TRUE);
                  //try updating the blob field
                   ImprestMemo.CALCFIELDS(Objective);
                        ImprestMemo.Objective.CREATEINSTREAM(LegInstr);
                        Leg.READ(LegInstr);
                         LegText:= objective;
                        IF LegText<>FORMAT(Leg) THEN
                        BEGIN
                               CLEAR(ImprestMemo.Objective);
                               CLEAR(Leg);
                               Leg.ADDTEXT(LegText);
                              ImprestMemo.Objective.CREATEOUTSTREAM(LegOutStr);
                               Leg.WRITE(LegOutStr);
                               ImprestMemo.MODIFY;
                        END;

                  status:='success*Your imprest requisition was successfully created*'+ImprestMemo."No.";
                  END ELSE BEGIN
                    status:='danger*Your imprest requisition could not be created';
                    END;

          END ELSE BEGIN
           status:='danger*You are not the requester of the specified imprest memo. Please create a new imprest memo';
        END;


          END;


        EXIT(status);
    end;

    procedure getImprestObjective(imprestNo: Code[50]; employeeNo: Code[50]) objective: Text
    begin
        objective:='';
        ImprestMemo.RESET;
        ImprestMemo.SETRANGE("No.", imprestNo);
        ImprestMemo.SETRANGE(Requestor, employeeNo);
        IF ImprestMemo.FINDSET THEN BEGIN
        ImprestMemo.CALCFIELDS(Objective);
        ImprestMemo.Objective.CREATEINSTREAM(LegInstr);
        Leg.READ(LegInstr);
        LegText:=FORMAT(Leg);

        //Convert Project Legectives from BLOB to TXT
        ImprestMemo.CALCFIELDS(Objective);
        ImprestMemo.Objective.CREATEINSTREAM(LegInstr);
        Leg.READ(LegInstr);

        IF LegText<>FORMAT(obj) THEN
        BEGIN
         CLEAR(ImprestMemo.Objective);
         CLEAR(Leg);
         Leg.ADDTEXT(LegText);
         ImprestMemo.Objective.CREATEOUTSTREAM(LegOutStr);
         Leg.WRITE(LegOutStr);
        END;
        objective:= FORMAT(Leg);
        END;
        EXIT(objective);
    end;

    procedure addTeamMember(employeeNo: Code[50]; imprestNo: Code[50]; destinationTown: Text; voteItem: Text; teamMember: Text; noOfDays: Decimal) status: Text
    var
        ProjectMembers: Record "Project Members";
    begin
        status:='danger*The team member could not be added';
        ImprestMemo.RESET;
        ImprestMemo.SETRANGE(Requestor, employeeNo);
        ImprestMemo.SETRANGE("No.",imprestNo);
        ImprestMemo.SETRANGE(Status, ImprestMemo.Status::Open);
        IF ImprestMemo.FINDSET THEN BEGIN
          ProjectMembers.RESET;
          ProjectMembers.SETRANGE("No.", teamMember);
          ProjectMembers.SETRANGE("Imprest Memo No.", imprestNo);
          ProjectMembers.SETRANGE("Work Type", destinationTown);
          IF ProjectMembers.FINDSET THEN BEGIN
            status:='danger*The given team member has already been added to the selected imprest';
            END ELSE BEGIN
              ProjectMembers.INIT;
              ProjectMembers.Type:= ProjectMembers.Type::Person;
              ProjectMembers."Imprest Memo No.":=imprestNo;
              ProjectMembers."Work Type":= destinationTown;
              ProjectMembers.VALIDATE("Work Type");
              ProjectMembers."Type of Expense":= voteItem;
              ProjectMembers.VALIDATE("Type of Expense");
              ProjectMembers."No.":= teamMember;
              ProjectMembers.VALIDATE("No.");
              ProjectMembers."Time Period":= noOfDays;
              ProjectMembers.VALIDATE("Time Period");
              IF ProjectMembers.INSERT(TRUE) THEN BEGIN
                status:='success*The team member was successfully added';
                END ELSE BEGIN
                  status:='danger*The team member could not be added';
                  END;
              END;
          END ELSE BEGIN
            status:='danger*An imprest with the given number does not exist, you are not the requestor or is no longer open';
            END;
        EXIT(status);
    end;

    procedure addFuel(employeeNo: Code[50]; imprestNo: Code[50]; workType: Text; resource: Text; mileage: Decimal) status: Text
    var
        ProjectMembers: Record "Project Members";
    begin
        status:='danger*The fuel could not be added';
        ImprestMemo.RESET;
        ImprestMemo.SETRANGE(Requestor, employeeNo);
        ImprestMemo.SETRANGE("No.",imprestNo);
        ImprestMemo.SETRANGE(Status, ImprestMemo.Status::Open);
        IF ImprestMemo.FINDSET THEN BEGIN
          ProjectMembers.RESET;
          ProjectMembers.SETRANGE("No.", resource);
          ProjectMembers.SETRANGE("Imprest Memo No.", imprestNo);
          ProjectMembers.SETRANGE("Work Type", workType);
          IF ProjectMembers.FINDSET THEN BEGIN
            status:='danger*The given fuel has already been added to the selected imprest';
            END ELSE BEGIN
              ProjectMembers.INIT;
              ProjectMembers.Type:= ProjectMembers.Type::Machine;
              ProjectMembers."Imprest Memo No.":=imprestNo;
              ProjectMembers."Work Type":= workType;
              ProjectMembers.VALIDATE("Work Type");
              ProjectMembers.VALIDATE("Type of Expense");
              ProjectMembers."No.":= resource;
              ProjectMembers.VALIDATE("No.");
              ProjectMembers."Time Period":= mileage;
              ProjectMembers.VALIDATE("Time Period");
              IF ProjectMembers.INSERT(TRUE) THEN BEGIN
                status:='success*The fuel was successfully added';
                END ELSE BEGIN
                  status:='danger*The fuel could not be added';
                  END;
              END;
          END ELSE BEGIN
            status:='danger*An imprest with the given number does not exist, you are not the requestor or is no longer open';
            END;
        EXIT(status);
    end;

    procedure addCasuals(employeeNo: Code[50]; imprestNo: Code[50]; type: Integer; resource: Text; workType: Text; noRequired: Decimal; noOfDays: Decimal) status: Text
    var
        Casuals: Record Casuals;
    begin
        //Casuals
        status:='danger*The casual could not be added';

        ImprestMemo.RESET;
        ImprestMemo.SETRANGE(Requestor, employeeNo);
        ImprestMemo.SETRANGE("No.",imprestNo);
        ImprestMemo.SETRANGE(Status, ImprestMemo.Status::Open);
        IF ImprestMemo.FINDSET THEN BEGIN
          Casuals.RESET;
          Casuals.SETRANGE("Imprest Memo No.", imprestNo);
          Casuals.SETRANGE(Type, type);
          Casuals.SETRANGE("Resource No.", resource);
          IF Casuals.FINDSET THEN BEGIN
            status:='danger*The casual has already been added to the selected imprest';
            END ELSE BEGIN
              //imprestNo : Code[50];type : Integer;resource : Text;workType : Text;noRequired : Decimal;noOfDays : Decimal
              Casuals.INIT;
              Casuals.Type:= type;
              Casuals."Imprest Memo No.":=imprestNo;
              Casuals."Resource No.":= resource;
              Casuals.VALIDATE("Resource No.");
              Casuals.VALIDATE("Imprest Memo No.");
              Casuals.VALIDATE(Type);

              Casuals."Work Type":= workType;
              Casuals.VALIDATE("Work Type");
              Casuals."No. Required":= noRequired;
              Casuals.VALIDATE("No. Required");
              Casuals."No. of Days":=noOfDays;
              Casuals.VALIDATE("No. of Days");
              IF Casuals.INSERT(TRUE) THEN BEGIN
                status:='success*The casual was successfully added';
                END ELSE BEGIN
                  status:='danger*The casual could not be added';
                  END;
              END;
          END ELSE BEGIN
            status:='danger*An imprest with the given number does not exist, you are not the requestor or is no longer open';
            END;
        EXIT(status);
    end;

    procedure addOtherCosts(employeeNo: Code[50]; imprestNo: Code[50]; voteItem: Text; requiredFor: Text; quantityRequired: Decimal; noOfDays: Decimal; unitCost: Decimal) status: Text
    var
        OtherCosts: Record "Other Costs";
    begin
        //Casuals
        status:='danger*The cost could not be added';

        ImprestMemo.RESET;
        ImprestMemo.SETRANGE(Requestor, employeeNo);
        ImprestMemo.SETRANGE("No.",imprestNo);
        ImprestMemo.SETRANGE(Status, ImprestMemo.Status::Open);
        IF ImprestMemo.FINDSET THEN BEGIN

              // voteItem : Text;requiredFor : Text;quantityRequired : Decimal;noOfDays : Decimal;unitCost : Decimal
              OtherCosts.INIT;
              OtherCosts."Line No.":=getLineNo(imprestNo);;
              OtherCosts."Imprest Memo No.":= imprestNo;
              OtherCosts.VALIDATE("Imprest Memo No.");
              OtherCosts."Type of Expense":= voteItem;
              OtherCosts.VALIDATE("Type of Expense");
              OtherCosts."Required For":=requiredFor;
              OtherCosts.VALIDATE("Required For");
              OtherCosts."Quantity Required":=quantityRequired;
              OtherCosts.VALIDATE("Quantity Required");
              OtherCosts."No. of Days":=noOfDays;
              OtherCosts.VALIDATE("No. of Days");
              OtherCosts."Unit Cost":=unitCost;
              OtherCosts.VALIDATE("Unit Cost");
              IF OtherCosts.INSERT(TRUE) THEN BEGIN
                status:='success*The cost was successfully added';
                END ELSE BEGIN
                  status:='danger*The cost could not be added';
                  END;

          END ELSE BEGIN
            status:='danger*An imprest with the given number does not exist, you are not the requestor or is no longer open';
            END;
        EXIT(status);
    end;

    local procedure getLineNo(imprestNo: Code[50]): Integer
    var
        OtherCosts: Record "Other Costs";
        lineNo: Integer;
    begin
        lineNo:=0;
        OtherCosts.RESET;
        OtherCosts.SETRANGE("Imprest Memo No.", imprestNo);
        IF OtherCosts.FINDSET THEN BEGIN
          REPEAT
          IF OtherCosts."Line No.">lineNo THEN BEGIN
            lineNo:=OtherCosts."Line No.";
            END;
           UNTIL OtherCosts.NEXT=0;
          END;
        EXIT(lineNo+1000);
    end;

    procedure sendImprestMemoApproval(employeeNo: Code[50]; imprestNo: Code[50]) status: Text
    var
        TEXT012: Label 'The Requestor Must Be Part Of the Project  Team on The Memo';
        ProjectTeam: Record "Project Members";
        ImprestMemo1: Record "Imprest Memo";
    begin
        status:='danger*The imprest memo could not be sent for approval';

        ImprestMemo.RESET;
        ImprestMemo.SETRANGE(Requestor, employeeNo);
        ImprestMemo.SETRANGE("No.",imprestNo);
        ImprestMemo.SETRANGE(Status, ImprestMemo.Status::Open);
        IF ImprestMemo.FINDSET THEN BEGIN

        ImprestMemo.TESTFIELD(Status,ImprestMemo.Status::Open);//status must be open.
        //TESTFIELD("User ID",USERID); //control so that only the initiator of the document can send for approval
        ImprestMemo.TESTFIELD(Objective);
        ImprestMemo.TESTFIELD(Subject);
        ImprestMemo.TESTFIELD(Date);
        ImprestMemo.TESTFIELD("Imprest Naration");
        //IF "Vote Amount"<"Total Subsistence Allowance" THEN
          //ERROR('Budgeted Amount is less than the Amount requested');

        //check if the requester is part of the team
        ProjectTeam.RESET;
        ProjectTeam.SETRANGE(ProjectTeam."No.",ImprestMemo.Requestor);
        IF ProjectTeam.FINDFIRST= FALSE THEN
          ERROR(TEXT012);

         IF CustomApprovalsMgmt.CheckImpMemoApprovalsWorkflowEnabled(ImprestMemo) THEN
          CustomApprovalsMgmt.OnSendImpMemoForApproval(ImprestMemo);

          ImprestMemo1.RESET;
          ImprestMemo1.SETRANGE(Requestor, employeeNo);
          ImprestMemo1.SETRANGE("No.",imprestNo);
          IF ImprestMemo1.FINDSET THEN BEGIN
            IF ImprestMemo1.Status= ImprestMemo1.Status::"Pending Approval" THEN BEGIN
              status:='success*The imprest memo was successfully sent for approval';
              END;
            END;

          END ELSE BEGIN
            status:='danger*An imprest with the given number does not exist, you are not the requestor or is no longer open';
            END;
        EXIT(status);
    end;

    procedure createImprestSurrender(employeeNo: Code[50]; imprestNo: Code[50]; SurrenderNo: Code[50]) status: Text
    begin
        status:='danger*Your imprest surrender could not be captured';
        IF SurrenderNo='' THEN BEGIN //new imprest surrender
          Payments.INIT;
          Payments."Document Type":= Payments."Document Type"::Surrender;
          Payments.VALIDATE("Document Type");
          Payments."Payment Type":=Payments."Payment Type"::Surrender;
          Payments.VALIDATE("Payment Type");
          Payments."Account Type":= Payments."Account Type"::Employee;
          Payments.VALIDATE("Account Type");
          Payments."Account No.":=employeeNo;
          Payments.VALIDATE("Account No.");
          Payments."Imprest Issue Doc. No":= imprestNo;
          Payments.VALIDATE("Imprest Issue Doc. No");
          IF Payments.INSERT(TRUE) THEN BEGIN
            Payments.VALIDATE("Imprest Issue Doc. No");
            Payments.MODIFY(TRUE);
            status:='success*Your imprest surrender was successfully captured*'+Payments."No.";
            END ELSE BEGIN
              status:='danger*Your imprest surrender could not be captured';
              END;

          END ELSE BEGIN //existing
            Payments.RESET;
            Payments.SETRANGE("No.", SurrenderNo);
            Payments.SETRANGE("Account No.", employeeNo);
            Payments.SETRANGE(Status, Payments.Status::Open);
            IF Payments.FINDSET THEN BEGIN
              IF NOT (Payments."Imprest Issue Doc. No"= imprestNo) THEN BEGIN
                Payments."Imprest Issue Doc. No":=imprestNo;
                Payments.VALIDATE("Imprest Issue Doc. No");
                IF Payments.MODIFY(TRUE) THEN BEGIN
                   status:='success*Your imprest surrender was successfully updated';
                  END ELSE BEGIN
                     status:='danger*Your imprest surrender could not be updated';
                    END;
                END ELSE BEGIN
                   status:='success*No changes to be done';
                  END;
              END ELSE BEGIN
                status:='danger*An imprest surrender with the given number does not exist, you are not the owner or is no longer open';
                END;

            END;
        EXIT(status);
    end;

    procedure sendImprestSurrenderApproval(employeeNo: Code[50]; imprestSurrenderNo: Code[50]) status: Text
    var
        TEXT012: Label 'The Requestor Must Be Part Of the Project  Team on The Memo';
        ProjectTeam: Record "Project Members";
        ImprestMemo1: Record "Imprest Memo";
    begin
        status:='danger*The imprest surrender could not be sent for approval';

        Payments.RESET;
        Payments.SETRANGE("Account No.", employeeNo);
        Payments.SETRANGE("No.",imprestSurrenderNo);
        Payments.SETRANGE(Status, Payments.Status::Open);
        Payments.SETRANGE("Payment Type", Payments."Payment Type"::Surrender);
        Payments.SETRANGE("Document Type", Payments."Document Type"::Surrender);
        IF Payments.FINDSET THEN BEGIN
         Payments.TESTFIELD("Shortcut Dimension 1 Code");
          Payments.TESTFIELD("Shortcut Dimension 2 Code");
        //TESTFIELD("Shortcut Dimension 3 Code");
          Payments.TESTFIELD("Imprest Issue Doc. No");
        IF CustomApprovalsMgmt.CheckPaymentsApprovalsWorkflowEnabled(Payments) THEN
          CustomApprovalsMgmt.OnSendPaymentsForApproval(Payments);
            IF Payments1.GET(Payments."Imprest Issue Doc. No") THEN BEGIN
            Payments1.Selected:=TRUE;
            Payments1.MODIFY;
            END;
            IF Payments2.GET(imprestSurrenderNo) THEN BEGIN
              IF Payments2.Status=Payments2.Status::"Pending Approval" THEN BEGIN
                status:='success*The imprest Surrender was successfully sent for approval';
                END;
              END;
          END ELSE BEGIN
            status:='danger*An imprest surrender with the given number does not exist, you are not the requestor or is no longer open';
            END;
        EXIT(status);
    end;

    procedure updateSurrenderLine(employeeNo: Code[50]; imprestSurrenderNo: Code[50]; lineNo: Integer; amountSpent: Decimal; receipt: Text) status: Text
    var
        ImprestLines: Record "Imprest Lines";
    begin
        status:='danger*The imprest line could not be updated';
        Payments.RESET;
        Payments.SETRANGE("Account No.", employeeNo);
        Payments.SETRANGE("No.",imprestSurrenderNo);
        Payments.SETRANGE(Status, Payments.Status::Open);
        Payments.SETRANGE("Payment Type", Payments."Payment Type"::Surrender);
        Payments.SETRANGE("Document Type", Payments."Document Type"::Surrender);
        IF Payments.FINDSET THEN BEGIN
              ImprestLines.RESET;
              ImprestLines.SETRANGE(No, imprestSurrenderNo);
              ImprestLines.SETRANGE("Line No", lineNo);
              IF ImprestLines.FINDSET THEN BEGIN

                 ImprestLines.VALIDATE("Actual Spent",amountSpent);
                ImprestLines.VALIDATE("Receipt No.", receipt);
                IF ImprestLines.MODIFY(TRUE) THEN BEGIN
                  status:='success*The imprest line was successfully updated';//+FORMAT(lineNo);
                  END ELSE BEGIN
                    status:='danger*The imprest line could not be updated';
                    END;
                END ELSE BEGIN
                  status:='danger*The imprest line does not exist'+FORMAT(lineNo);
                  END;
          END ELSE BEGIN
            status:='danger*An imprest surrender with the given number does not exist, you are not the requestor or is no longer open';
            END;
        EXIT(status);
    end;

    procedure createPurchaseStoreRequisition(employeeNo: Code[50]; requisitionNo: Code[50]; location: Code[50]; description: Text; type: Integer; fundCode: Code[100]; jobNo: Text; jobTask: Text) status: Text
    var
        myType: Text;
    begin
         myType:='Store Requisition';
        IF type=0 THEN
          myType:='Purchase Requisition';
        status:='danger*Your '+myType+' could not be captured';
        IF requisitionNo='' THEN BEGIN //new  requisition
          PurchaseHeader.INIT;
          PurchaseHeader."Document Type":= PurchaseHeader."Document Type"::"Store Requisition";
          IF type= 0 THEN
          PurchaseHeader."Document Type":= PurchaseHeader."Document Type"::"Purchase Requisition";
           PurchaseHeader.VALIDATE("Document Type");
            IF type= 0 THEN BEGIN
             PurchaseHeader."Requisition Type":= PurchaseHeader."Requisition Type"::Project;
           PurchaseHeader.VALIDATE("Requisition Type");
          END;
          PurchaseHeader."Requester ID":=USERID;
         PurchaseHeader."Request-By No.":=employeeNo;
         PurchaseHeader.VALIDATE("Request-By No.");
         PurchaseHeader."Location Code":=location;
         PurchaseHeader.VALIDATE("Location Code");
         PurchaseHeader.Description:= description;
         PurchaseHeader.VALIDATE(Description);
         PurchaseHeader.VALIDATE("Order Date", TODAY);

          IF PurchaseHeader.INSERT(TRUE) THEN BEGIN
        //  PurchaseHeader.VALIDATE("Request-By No.", employeeNo);
         // PurchaseHeader.VALIDATE(Description,description);
         PurchaseHeader.VALIDATE("Request-By No.");
           PurchaseHeader.VALIDATE("Location Code",location);
          PurchaseHeader.VALIDATE("Shortcut Dimension 2 Code", fundCode);
           PurchaseHeader.VALIDATE(Job, jobNo);
            PurchaseHeader.VALIDATE("Job Task No.", jobTask);
          PurchaseHeader.MODIFY(TRUE);
            status:='success*Your '+myType+' was successfully created*'+PurchaseHeader."No.";
            END ELSE BEGIN
              status:='danger*Your '+myType+' could not be captured';
              END;

          END ELSE BEGIN //existing
            PurchaseHeader.RESET;
            IF type=0 THEN BEGIN
            PurchaseHeader.SETRANGE("Document Type", PurchaseHeader."Document Type"::"Purchase Requisition");
            END ELSE BEGIN
             PurchaseHeader.SETRANGE("Document Type", PurchaseHeader."Document Type"::"Store Requisition");
            END;
            PurchaseHeader.SETRANGE("Request-By No.", employeeNo);
            PurchaseHeader.SETRANGE(Status, PurchaseHeader.Status::Open);
            PurchaseHeader.SETRANGE("No.", requisitionNo);
            IF PurchaseHeader.FINDSET THEN BEGIN

              PurchaseHeader.VALIDATE("Request-By No.");
                 PurchaseHeader.VALIDATE(Description,description);
                  PurchaseHeader.VALIDATE("Location Code",location);
                  PurchaseHeader.VALIDATE(Job, jobNo);
            PurchaseHeader.VALIDATE("Job Task No.", jobTask);
             PurchaseHeader.VALIDATE("Shortcut Dimension 2 Code", fundCode);
                IF PurchaseHeader.MODIFY(TRUE) THEN BEGIN
                   status:='success*Your '+myType+' was successfully updated';
                  END ELSE BEGIN
                     status:='danger*Your '+myType+' could not be updated';
                    END;

              END ELSE BEGIN
                status:='danger*A '+myType+' with the given number does not exist, you are not the owner or is no longer open'+requisitionNo;
                END;

            END;
        EXIT(status);
    end;

    procedure createRequisitionLine(employeeNo: Code[250]; requisitionNo: Code[250]; budget: Code[250]; procurementPlan: Code[250]; itemCategory: Code[250]; item: Code[250]; quantity: Decimal; directUnitCost: Decimal) status: Text
    var
        PurchaseLine: Record "Purchase Line";
    begin
        status:='danger*Your Requisition Line could not be added';
            PurchaseHeader.RESET;
            PurchaseHeader.SETRANGE("Request-By No.", employeeNo);
            PurchaseHeader.SETRANGE(Status, PurchaseHeader.Status::Open);
            PurchaseHeader.SETRANGE("No.", requisitionNo);
            IF PurchaseHeader.FINDSET THEN BEGIN
              IF (PurchaseHeader."Document Type"=PurchaseHeader."Document Type"::"Store Requisition") OR (PurchaseHeader."Document Type"=PurchaseHeader."Document Type"::"Purchase Requisition") THEN BEGIN
                //add line
                PurchaseLine.INIT;
                //Document Type,Document No.,Line No.
                IF PurchaseHeader."Document Type"= PurchaseHeader."Document Type"::"Store Requisition" THEN BEGIN
                PurchaseLine."Document Type":= PurchaseLine."Document Type"::"Store Requisition";
                END;
                 IF PurchaseHeader."Document Type"= PurchaseHeader."Document Type"::"Purchase Requisition" THEN BEGIN
                PurchaseLine."Document Type":= PurchaseLine."Document Type"::"Purchase Requisition";
                END;
                PurchaseLine."Document No.":=requisitionNo;
                PurchaseLine.VALIDATE("Document No.");
#pragma warning disable AL0603
                PurchaseLine."Line No.":= getPurchaseLineNo(requisitionNo, PurchaseLine."Document Type");
#pragma warning restore AL0603
                PurchaseLine.VALIDATE("Line No.");
                PurchaseLine."Procurement Plan":= budget;
                PurchaseLine.VALIDATE("Procurement Plan");
                PurchaseLine."Procurement Plan Item":=procurementPlan;
                PurchaseLine.VALIDATE("Procurement Plan Item");
                PurchaseLine."Item Category":=itemCategory;
                PurchaseLine.VALIDATE("Item Category");
                PurchaseLine."Service/Item Code":=item;
                PurchaseLine.VALIDATE("Service/Item Code");
                PurchaseLine."Qty. Requested":= quantity;
                PurchaseLine.VALIDATE("Qty. Requested");
                PurchaseLine.VALIDATE("Direct Unit Cost",directUnitCost);

                IF PurchaseLine.INSERT(TRUE) THEN BEGIN
                   PurchaseLine.VALIDATE("Qty. Requested", quantity);
                 PurchaseLine.VALIDATE("Direct Unit Cost",directUnitCost);
                 PurchaseLine.VALIDATE("Unit Cost",directUnitCost);

                PurchaseLine.MODIFY(TRUE);
                  status:='success*The Requisition Line was successfully added';//+FORMAT(directUnitCost);
                  END ELSE BEGIN
                    status:='danger*Your Requisition Line could not be added';
                    END;
                END;
              END ELSE BEGIN
                status:='danger*A Requisition with the given number does not exist, you are not the owner or is no longer open';
                END;
        EXIT(status);
    end;

    local procedure getPurchaseLineNo(requisitionNo: Code[50]; requisitionType: Option): Integer
    var
        purchaseLine: Record "Purchase Line";
        lineNo: Integer;
    begin
        lineNo:=0;
        purchaseLine.RESET;
        purchaseLine.SETRANGE("Document No.", requisitionNo);
        purchaseLine.SETRANGE("Document Type", requisitionType);
        IF purchaseLine.FINDSET THEN BEGIN
          REPEAT
          IF purchaseLine."Line No.">lineNo THEN BEGIN
            lineNo:=purchaseLine."Line No.";
            END;
           UNTIL purchaseLine.NEXT=0;
          END;
        EXIT(lineNo+1000);
    end;

    procedure sendPurchaseRequisitionApproval(employeeNo: Code[50]; requisitionNo: Code[50]) status: Text
    var
        TEXT012: Label 'The Requestor Must Be Part Of the Project  Team on The Memo';
        PurchaseHeader1: Record "Purchase Header";
    begin
        status:='danger*The Purchase Requisition could not be sent for approval';
         PurchaseHeader.RESET;
            PurchaseHeader.SETRANGE("Request-By No.", employeeNo);
            PurchaseHeader.SETRANGE(Status, PurchaseHeader.Status::Open);
            PurchaseHeader.SETRANGE("No.", requisitionNo);
            PurchaseHeader.SETRANGE("Document Type", PurchaseHeader."Document Type"::"Purchase Requisition");
            IF PurchaseHeader.FINDSET THEN BEGIN
              PurchaseHeader.TESTFIELD("Shortcut Dimension 1 Code");
              PurchaseHeader.TESTFIELD("Shortcut Dimension 2 Code");
              PurchaseHeader.TESTFIELD(Description);
        //TESTFIELD("Requester ID",USERID);
              PurchaseHeader.CALCFIELDS("Requisition Amount");
              PurchaseHeader.TESTFIELD("Requisition Amount");
            IF ApprovalsMgmt.CheckPurchaseApprovalPossible(PurchaseHeader) THEN
          ApprovalsMgmt.OnSendPurchaseDocForApproval(PurchaseHeader);

             PurchaseHeader1.RESET;
            PurchaseHeader1.SETRANGE("Request-By No.", employeeNo);
            PurchaseHeader1.SETRANGE("No.", requisitionNo);
            PurchaseHeader1.SETRANGE("Document Type", PurchaseHeader."Document Type"::"Purchase Requisition");
            IF PurchaseHeader1.FINDSET THEN BEGIN
              IF PurchaseHeader1.Status = PurchaseHeader1.Status::"Pending Approval" THEN BEGIN
                status:='success*The Purchase Requisition was successfully sent for approval';
                END;
              END;
           END ELSE BEGIN
            status:='danger*A Purchase Requisition with the given number does not exist, you are not the requestor or is no longer open';
            END;
        EXIT(status);
    end;

    procedure createFleetRequisition(employeeNo: Code[50]; requisitionNo: Code[50]; from: Text; destination: Text; dateOfTrip: Date; timeOut: DateTime; journeyRoute: Text; noOfDaysRequested: Decimal; purposeOfTrip: Text; comments: Text) status: Text
    var
        TransportRequisition: Record "Transport Requisition";
    begin
        status:='danger*Your Fleet Requisition could not be created';
        IF requisitionNo='' THEN BEGIN //a new record
          TransportRequisition.INIT;
          TransportRequisition.Commencement:= from;
          TransportRequisition.VALIDATE(Commencement);
          TransportRequisition.Destination:=destination;
          TransportRequisition.VALIDATE(Destination);
          TransportRequisition."Date of Trip":= dateOfTrip;
          TransportRequisition.VALIDATE("Date of Trip");
          TransportRequisition."Time out":= DT2TIME(timeOut);
          TransportRequisition.VALIDATE("Time out");
          TransportRequisition."Journey Route":= journeyRoute;
          TransportRequisition.VALIDATE("Journey Route");
          TransportRequisition."No of Days Requested":=noOfDaysRequested;
          TransportRequisition.VALIDATE("No of Days Requested");
          TransportRequisition."Purpose of Trip":=purposeOfTrip;
          TransportRequisition.VALIDATE("Purpose of Trip");
          TransportRequisition.Comments:= comments;
          TransportRequisition.VALIDATE(Comments);
          TransportRequisition."Employee No":= employeeNo;
          TransportRequisition.VALIDATE("Employee No");
          TransportRequisition."Date of Request":= TODAY;
          IF TransportRequisition.INSERT(TRUE) THEN BEGIN
            status:='success*Your Fleet Requisition was successfully created*'+TransportRequisition."Transport Requisition No";
            END;

        END ELSE BEGIN //update existing record
          TransportRequisition.RESET;
          TransportRequisition.SETRANGE("Transport Requisition No", requisitionNo);
          TransportRequisition.SETRANGE(Status, TransportRequisition.Status::Open);
          TransportRequisition.SETRANGE("Employee No", employeeNo);
          IF TransportRequisition.FINDSET THEN BEGIN
                TransportRequisition.Commencement:= from;
                TransportRequisition.VALIDATE(Commencement);
                TransportRequisition.Destination:=destination;
                TransportRequisition.VALIDATE(Destination);
                TransportRequisition."Date of Trip":= dateOfTrip;
                TransportRequisition.VALIDATE("Date of Trip");
                TransportRequisition."Time out":= DT2TIME(timeOut);
                TransportRequisition.VALIDATE("Time out");
                TransportRequisition."Journey Route":= journeyRoute;
                TransportRequisition.VALIDATE("Journey Route");
                TransportRequisition."No of Days Requested":=noOfDaysRequested;
                TransportRequisition.VALIDATE("No of Days Requested");
                TransportRequisition."Purpose of Trip":=purposeOfTrip;
                TransportRequisition.VALIDATE("Purpose of Trip");
                TransportRequisition.Comments:= comments;
                TransportRequisition.VALIDATE(Comments);
                IF TransportRequisition.MODIFY(TRUE) THEN BEGIN
                  status:='success*Your Fleet Requisition was successfully updated';
                  END ELSE BEGIN
                    status:='danger*Your Fleet Requisition could not be updated';
                    END;
            END ELSE BEGIN
              status:='danger*A Fleet Requisition with the given number does not exist, you are not the owner or is no longer open';
              END;

          END;
        //
        EXIT(status);
    end;

    procedure addFleetRequisitionStaff(employeeNo: Code[50]; requisitionNo: Code[50]; staffNo: Code[50]) status: Text
    var
        TransportRequisition: Record "Transport Requisition";
        TravelRequisitionStaff: Record "Travel Requisition Staff";
    begin
         status:='danger*The Staff member could not be added to your Fleet Requisition';
        TransportRequisition.RESET;
         TransportRequisition.SETRANGE("Transport Requisition No", requisitionNo);
         TransportRequisition.SETRANGE(Status, TransportRequisition.Status::Open);
         IF TransportRequisition.FINDSET THEN BEGIN
           TravelRequisitionStaff.INIT;
           TravelRequisitionStaff."Req No":= requisitionNo;
           TravelRequisitionStaff.VALIDATE("Req No");
           TravelRequisitionStaff."Employee No":=staffNo;
           TravelRequisitionStaff.VALIDATE("Employee No");
           IF TravelRequisitionStaff.INSERT(TRUE) THEN BEGIN
              status:='success*The Staff member was successfully added to your Fleet Requisition';
             END ELSE BEGIN
                status:='danger*The Staff member could not be added to your Fleet Requisition';
               END;

           END ELSE BEGIN
              status:='danger*A Fleet Requisition with the given number does not exist or is no longer open';
             END;
             EXIT(status);
    end;

    procedure sendFleetRequisitionApproval(employeeNo: Code[50]; requisitionNo: Code[50]) status: Text
    var
        TransportRequisition: Record "Transport Requisition";
    begin
        status:='danger*The fleet requisition could not be sent for approval';
        TransportRequisition.RESET;
        TransportRequisition.SETRANGE("Employee No", employeeNo);
        TransportRequisition.SETRANGE("Transport Requisition No", requisitionNo);
        IF TransportRequisition.FINDSET THEN BEGIN
          TransportRequisition.TESTFIELD(Status,TransportRequisition.Status::Open);
          TransportRequisition.TESTFIELD( Commencement);
          TransportRequisition.TESTFIELD(Destination );
          TransportRequisition.TESTFIELD("Date of Trip");
          TransportRequisition.TESTFIELD("Purpose of Trip");


        IF CustomApprovalsMgmt.CheckFleetApprovalsWorkflowEnabled(TransportRequisition) THEN
           CustomApprovalsMgmt.OnSendFleetForApproval(TransportRequisition);

          END ELSE BEGIN
          status:='danger*A fleet requisition with the given number does not exist, is no longer open or you are not the owner';
        END;
        EXIT(status);
    end;

    procedure removeStaffFromTravelRequisition(employeeNo: Code[50]; requisitionNo: Code[50]; entryNo: Integer) status: Text
    var
        TransportRequisition: Record "Transport Requisition";
        TravelRequisitionStaff: Record "Travel Requisition Staff";
    begin
        //status:='danger*The Staff member could not be removed from your Fleet Requisition';
        TransportRequisition.RESET;
         TransportRequisition.SETRANGE("Transport Requisition No", requisitionNo);
         TransportRequisition.SETRANGE(Status, TransportRequisition.Status::Open);
         IF TransportRequisition.FINDSET THEN BEGIN
           TravelRequisitionStaff.RESET;
           TravelRequisitionStaff.SETRANGE(EntryNo, entryNo);
           TravelRequisitionStaff.SETRANGE("Req No", requisitionNo);
           IF TravelRequisitionStaff.FINDSET THEN BEGIN
             IF TravelRequisitionStaff.DELETE(TRUE) THEN BEGIN
                status:='success*The Staff member was successfully removed from your Fleet Requisition';
               END;

           END;


           END ELSE BEGIN
             // status:='danger*A Fleet Requisition with the given number does not exist or is no longer open';
             END;
             EXIT(status);
    end;

    procedure removeMemberFromImprestMemo(number: Code[50]; workType: Code[50]; mEmployeeNo: Code[50]; imprestNo: Code[50]) status: Text
    var
        ProjectMembers: Record "Project Members";
    begin
        status:='danger*The team member could not be removed';
        ImprestMemo.RESET;
        ImprestMemo.SETRANGE(Requestor, mEmployeeNo);
        ImprestMemo.SETRANGE("No.",imprestNo);
        ImprestMemo.SETRANGE(Status, ImprestMemo.Status::Open);
        IF ImprestMemo.FINDSET THEN BEGIN
          ProjectMembers.RESET;
          //Imprest Memo No.,No.,Work Type
          ProjectMembers.SETRANGE("No.", number);
          ProjectMembers.SETRANGE("Imprest Memo No.", imprestNo);
          ProjectMembers.SETRANGE("Work Type", workType);
          IF ProjectMembers.FINDSET THEN BEGIN
            IF ProjectMembers.DELETE(TRUE) THEN BEGIN
            status:='success*The team member was successfully removed from the imprest memo';
              END ELSE BEGIN
                status:='danger*The team member could not be removed';
                END;
            END ELSE BEGIN
              status:='danger*The given team member has not been added to the selected imprest';
              END;
          END ELSE BEGIN
            status:='danger*An imprest with the given number does not exist, you are not the requestor or is no longer open';
            END;
        EXIT(status);
    end;

    procedure editTeamMember(employeeNo: Code[50]; imprestNo: Code[50]; destinationTown: Text; voteItem: Text; teamMember: Text; noOfDays: Decimal; originalNumber: Code[50]; originalWorkType: Code[50]) status: Text
    var
        ProjectMembers: Record "Project Members";
    begin
        status:='danger*The team member could not be edited';
        ImprestMemo.RESET;
        ImprestMemo.SETRANGE(Requestor, employeeNo);
        ImprestMemo.SETRANGE("No.",imprestNo);
        ImprestMemo.SETRANGE(Status, ImprestMemo.Status::Open);
        IF ImprestMemo.FINDSET THEN BEGIN
          //Imprest Memo No.,No.,Work Type
          ProjectMembers.RESET;
          ProjectMembers.SETRANGE("No.", originalNumber);
          ProjectMembers.SETRANGE("Imprest Memo No.", imprestNo);
          ProjectMembers.SETRANGE("Work Type", originalWorkType);
          IF ProjectMembers.FINDSET THEN BEGIN
              ProjectMembers.Type:= ProjectMembers.Type::Person;
              ProjectMembers."Imprest Memo No.":=imprestNo;
              ProjectMembers."Work Type":= destinationTown;
              ProjectMembers.VALIDATE("Work Type");
              ProjectMembers."Type of Expense":= voteItem;
              ProjectMembers.VALIDATE("Type of Expense");
              ProjectMembers."No.":= teamMember;
              ProjectMembers.VALIDATE("No.");
              ProjectMembers."Time Period":= noOfDays;
              IF ProjectMembers.MODIFY(TRUE) THEN BEGIN
                status:='success*The team member was successfully edited';
                END ELSE BEGIN
                  status:='danger*The team member could not be edited';
                  END;

            END ELSE BEGIN
              status:='danger*The given team member has not been added to the selected imprest'+originalWorkType;
              END;
          END ELSE BEGIN
            status:='danger*An imprest with the given number does not exist, you are not the requestor or is no longer open';
            END;
        EXIT(status);
    end;

    procedure removeFuelFromImprestMemo(number: Code[50]; workType: Code[50]; mEmployeeNo: Code[50]; imprestNo: Code[50]) status: Text
    var
        ProjectMembers: Record "Project Members";
    begin
        status:='danger*The fuel could not be removed';
        ImprestMemo.RESET;
        ImprestMemo.SETRANGE(Requestor, mEmployeeNo);
        ImprestMemo.SETRANGE("No.",imprestNo);
        ImprestMemo.SETRANGE(Status, ImprestMemo.Status::Open);
        IF ImprestMemo.FINDSET THEN BEGIN

          ProjectMembers.RESET;
          ProjectMembers.SETRANGE("No.", number);
          ProjectMembers.SETRANGE("Imprest Memo No.", imprestNo);
          ProjectMembers.SETRANGE("Work Type", workType);
          IF ProjectMembers.FINDSET THEN BEGIN
            IF ProjectMembers.DELETE(TRUE) THEN BEGIN
            status:='success*The fuel was successfully removed from the imprest memo';
              END ELSE BEGIN
                status:='danger*The fuel could not be removed';
                END;
            END ELSE BEGIN
              status:='danger*The given fuel has not been added to the selected imprest';
              END;
          END ELSE BEGIN
            status:='danger*An imprest with the given number does not exist, you are not the requestor or is no longer open';
            END;
        EXIT(status);
    end;

    procedure editFuel(employeeNo: Code[50]; imprestNo: Code[50]; workType: Text; resource: Text; mileage: Decimal; originalNo: Code[50]; originalWorkType: Code[50]) status: Text
    var
        ProjectMembers: Record "Project Members";
    begin
        status:='danger*The fuel could not be added';
        ImprestMemo.RESET;
        ImprestMemo.SETRANGE(Requestor, employeeNo);
        ImprestMemo.SETRANGE("No.",imprestNo);
        ImprestMemo.SETRANGE(Status, ImprestMemo.Status::Open);
        IF ImprestMemo.FINDSET THEN BEGIN
          ProjectMembers.RESET;
          ProjectMembers.SETRANGE("No.", originalNo);
          ProjectMembers.SETRANGE("Imprest Memo No.", imprestNo);
          ProjectMembers.SETRANGE("Work Type", originalWorkType);
          IF ProjectMembers.FINDSET THEN BEGIN
              ProjectMembers.Type:= ProjectMembers.Type::Machine;
              ProjectMembers."Imprest Memo No.":=imprestNo;
              ProjectMembers."Work Type":= workType;
              ProjectMembers.VALIDATE("Work Type");
              ProjectMembers.VALIDATE("Type of Expense");
              ProjectMembers."No.":= resource;
              ProjectMembers.VALIDATE("No.");
              ProjectMembers."Time Period":= mileage;
              IF ProjectMembers.MODIFY(TRUE) THEN BEGIN
                status:='success*The fuel was successfully updated';
                END ELSE BEGIN
                  status:='danger*The fuel could not be added';
                  END;

            END ELSE BEGIN
             status:='danger*The given fuel has not been added to the selected imprest';
              END;
          END ELSE BEGIN
            status:='danger*An imprest with the given number does not exist, you are not the requestor or is no longer open';
            END;
        EXIT(status);
    end;

    procedure removeCasuals(employeeNo: Code[50]; imprestNo: Code[50]; resourceType: Text; resourceNo: Code[50]) status: Text
    var
        Casuals: Record Casuals;
    begin
        //Casuals
        status:='danger*The casual could not be removed';

        ImprestMemo.RESET;
        ImprestMemo.SETRANGE(Requestor, employeeNo);
        ImprestMemo.SETRANGE("No.",imprestNo);
        ImprestMemo.SETRANGE(Status, ImprestMemo.Status::Open);
        IF ImprestMemo.FINDSET THEN BEGIN
          Casuals.RESET;
          Casuals.SETRANGE("Imprest Memo No.", imprestNo);
          IF LOWERCASE(resourceType)='skilled' THEN BEGIN
             Casuals.SETRANGE(Type, Casuals.Type::Skilled);
            END ELSE BEGIN
               Casuals.SETRANGE(Type, Casuals.Type::Unskilled);
              END;

          Casuals.SETRANGE("Resource No.", resourceNo);
          IF Casuals.FINDSET THEN BEGIN

              IF Casuals.DELETE(TRUE) THEN BEGIN
                status:='success*The casual was successfully removed from the imprest';
                END ELSE BEGIN
                  status:='danger*The casual could not be removed from the imprest';
                  END;

            END ELSE BEGIN
              //imprestNo : Code[50];type : Integer;resource : Text;workType : Text;noRequired : Decimal;noOfDays : Decimal
                 status:='danger*The casual has not been added to the selected imprest'+resourceNo;
              END;
          END ELSE BEGIN
            status:='danger*An imprest with the given number does not exist, you are not the requestor or is no longer open';
            END;
        EXIT(status);
    end;

    procedure editCasuals(employeeNo: Code[50]; imprestNo: Code[50]; type: Integer; resource: Text; workType: Text; noRequired: Decimal; noOfDays: Decimal; originalResourceType: Code[50]; originalResourceNo: Code[50]) status: Text
    var
        Casuals: Record Casuals;
    begin
        //Casuals
        status:='danger*The casual could not be edited';

        ImprestMemo.RESET;
        ImprestMemo.SETRANGE(Requestor, employeeNo);
        ImprestMemo.SETRANGE("No.",imprestNo);
        ImprestMemo.SETRANGE(Status, ImprestMemo.Status::Open);
        IF ImprestMemo.FINDSET THEN BEGIN
          Casuals.RESET;
          Casuals.SETRANGE("Imprest Memo No.", imprestNo);
          IF LOWERCASE(originalResourceType)='skilled' THEN BEGIN
          Casuals.SETRANGE(Type, Casuals.Type::Skilled);
            END ELSE BEGIN
          Casuals.SETRANGE(Type, Casuals.Type::Unskilled);
              END;
          Casuals.SETRANGE("Resource No.", originalResourceNo);
          IF Casuals.FINDSET THEN BEGIN
            Casuals.Type:= type;
              Casuals."Imprest Memo No.":=imprestNo;
              Casuals."Resource No.":= resource;
              Casuals.VALIDATE("Resource No.");
              Casuals.VALIDATE("Imprest Memo No.");
              Casuals.VALIDATE(Type);

              Casuals."Work Type":= workType;
              Casuals.VALIDATE("Work Type");
              Casuals."No. Required":= noRequired;
              Casuals.VALIDATE("No. Required");
              Casuals."No. of Days":=noOfDays;
              Casuals.VALIDATE("No. of Days");
              IF Casuals.MODIFY(TRUE) THEN BEGIN
                status:='success*The casual was successfully updated';
                END ELSE BEGIN
                  status:='danger*The casual could not be updated';
                  END;
            END ELSE BEGIN
                  status:='danger*The casual has not been added to the selected imprest';

              END;
          END ELSE BEGIN
            status:='danger*An imprest with the given number does not exist, you are not the requestor or is no longer open';
            END;
        EXIT(status);
    end;

    procedure removeOtherCosts(imprestNo: Code[50]; employeeNo: Code[50]; lineNo: Integer) status: Text
    var
        OtherCosts: Record "Other Costs";
    begin
        status:='danger*The cost could not be removed';

        ImprestMemo.RESET;
        ImprestMemo.SETRANGE(Requestor, employeeNo);
        ImprestMemo.SETRANGE("No.",imprestNo);
        ImprestMemo.SETRANGE(Status, ImprestMemo.Status::Open);
        IF ImprestMemo.FINDSET THEN BEGIN
              OtherCosts.RESET;
              OtherCosts.SETRANGE("Line No.", lineNo);
              OtherCosts.SETRANGE("Imprest Memo No.", imprestNo);
              IF OtherCosts.FINDSET THEN BEGIN
                IF OtherCosts.DELETE(TRUE) THEN BEGIN
                  status:='success*The cost was successfully removed';
                  END ELSE BEGIN
                    status:='danger*The cost could not be removed';
                    END;
                END ELSE BEGIN
                  status:='danger*The cost does not exists in the selected imprest memo';
                  END;

          END ELSE BEGIN
            status:='danger*An imprest with the given number does not exist, you are not the requestor or is no longer open';
            END;

        EXIT(status);
    end;

    procedure editOtherCosts(employeeNo: Code[50]; imprestNo: Code[50]; voteItem: Text; requiredFor: Text; quantityRequired: Decimal; noOfDays: Decimal; unitCost: Decimal; originalLineNo: Integer) status: Text
    var
        OtherCosts: Record "Other Costs";
    begin
        //Casuals
        status:='danger*The cost could not be updated';

        ImprestMemo.RESET;
        ImprestMemo.SETRANGE(Requestor, employeeNo);
        ImprestMemo.SETRANGE("No.",imprestNo);
        ImprestMemo.SETRANGE(Status, ImprestMemo.Status::Open);
        IF ImprestMemo.FINDSET THEN BEGIN
          OtherCosts.RESET;
          OtherCosts.SETRANGE("Imprest Memo No.", imprestNo);
          OtherCosts.SETRANGE("Line No.", originalLineNo);
          IF OtherCosts.FINDSET THEN BEGIN
              OtherCosts."Imprest Memo No.":= imprestNo;
              OtherCosts.VALIDATE("Imprest Memo No.");
              OtherCosts."Type of Expense":= voteItem;
              OtherCosts.VALIDATE("Type of Expense");
              OtherCosts."Required For":=requiredFor;
              OtherCosts.VALIDATE("Required For");
              OtherCosts."Quantity Required":=quantityRequired;
              OtherCosts.VALIDATE("Quantity Required");
              OtherCosts."No. of Days":=noOfDays;
              OtherCosts.VALIDATE("No. of Days");
              OtherCosts."Unit Cost":=unitCost;
              OtherCosts.VALIDATE("Unit Cost");
              IF OtherCosts.MODIFY(TRUE) THEN BEGIN
                status:='success*The cost was successfully updated';
                END ELSE BEGIN
                  status:='danger*The cost could not be updated';
                  END;
             END ELSE BEGIN
                status:='danger*The cost has not been added to the selected imprest memo';
               END;
          END ELSE BEGIN
            status:='danger*An imprest with the given number does not exist, you are not the requestor or is no longer open';
            END;
        EXIT(status);
    end;

    procedure generateLeaveForm(employeeNo: Code[50]; leaveNo: Code[50]) status: Text
    var
        leaveFileName: Text;
    begin
        status:='danger*The leave form could not be generated';
        leaveApplications.RESET;
        leaveApplications.SETRANGE("Application Code", leaveNo);
        leaveApplications.SETRANGE("Employee No", employeeNo);
        IF leaveApplications.FINDSET THEN BEGIN
          leaveFileName:=FILESPATH+'leave'+leaveNo+'.pdf';
          IF FILE.EXISTS(leaveFileName) THEN BEGIN
            FILE.ERASE(leaveFileName);
            END;
          REPORT.SAVEASPDF(69005,leaveFileName,leaveApplications);
          IF FILE.EXISTS(leaveFileName) THEN BEGIN
            status:='success*'+'Downloads\leave'+leaveNo+'.pdf';
            END;
          END ELSE BEGIN
            status:='danger*The leave does not exist or you are not the requester';
            END;
        EXIT(status);
    end;

    procedure sendRecordForApproval(employeeNo: Code[50]; recordNo: Code[50]; recordType: Text) status: Text
    var
        HRLeaveApplication1: Record "HR Leave Application";
    begin
        status:='danger*The record could not be sent for approval';
        recordType:=LOWERCASE(recordType);
        IF recordType ='leave' THEN BEGIN
        status:='danger*The leave could not be sent for approval';
        leaveApplications.RESET;
        leaveApplications.SETRANGE("Application Code", recordNo);
        leaveApplications.SETRANGE("Employee No", employeeNo);
        IF leaveApplications.FINDSET THEN BEGIN
           IF CustomApprovalsMgmt.CheckLeaveAppApprovalsWorkflowEnabled(leaveApplications) THEN
           CustomApprovalsMgmt.OnSendLeaveAppForApproval(leaveApplications);
              IF HRLeaveApplication1.GET(leaveApplications."Application Code") THEN BEGIN
                  IF HRLeaveApplication1.Status = HRLeaveApplication1.Status::Open THEN BEGIN
                    status:= 'warning*Your leave application  could not be sent for approval';
                    END ELSE BEGIN
                      status:= 'success*Your leave application was successfully  sent for approval';
                      END;
                END;
          END ELSE BEGIN
            status:='danger*The leave does not exist or you are not the requester';
            END;
            END;
        EXIT(status);
    end;

    procedure cancelRecordApproval(employeeNo: Code[50]; recordNo: Code[50]; recordType: Text) status: Text
    var
        HRLeaveApplication1: Record "HR Leave Application";
        ImprestMemo1: Record "Imprest Memo";
        Payments2: Record Payments;
        ImprestHeader: Record Payments;
        PurchaseHeader1: Record "Purchase Header";
        TransportRequisition: Record "Transport Requisition";
        TransportRequisition1: Record "Transport Requisition";
    begin
        /*status:='danger*The record approval could not be cancelled';
        recordType:= LOWERCASE(recordType);
        IF recordType='leave' THEN BEGIN
        status:='danger*The leave approval could not be cancelled';
        leaveApplications.RESET;
        leaveApplications.SETRANGE("Application Code", recordNo);
        leaveApplications.SETRANGE("Employee No", employeeNo);
        IF leaveApplications.FINDSET THEN BEGIN
           //IF CustomApprovalsMgmt.CheckLeaveAppApprovalsWorkflowEnabled(leaveApplications) THEN
           CustomApprovalsMgmt.OnCancelLeaveAppApprovalRequest(leaveApplications);
              IF HRLeaveApplication1.GET(leaveApplications."Application Code") THEN BEGIN
                  IF HRLeaveApplication1.Status = leaveApplications.Status THEN BEGIN
                    status:= 'warning*Your leave application  approval could not be cancelled';
                    END ELSE BEGIN
                      status:= 'success*Your leave application approval was successfully cancelled';
                      END;
                END;
          END ELSE BEGIN
            status:='danger*The leave does not exist or you are not the requester';

         END;
            END ELSE IF recordType='imprest memo' THEN BEGIN
        status:='danger*The imprest memo approval could not be cancelled';

        ImprestMemo.RESET;
        ImprestMemo.SETRANGE(Requestor, employeeNo);
        ImprestMemo.SETRANGE("No.",recordNo);
        ImprestMemo.SETRANGE(Status, ImprestMemo.Status::"Pending Approval");
        IF ImprestMemo.FINDSET THEN BEGIN
          CustomApprovalsMgmt.OnCancelImpMemoApprovalRequest(ImprestMemo);
          ImprestMemo1.RESET;
          ImprestMemo1.SETRANGE(Requestor, employeeNo);
          ImprestMemo1.SETRANGE("No.",recordNo);
          IF ImprestMemo1.FINDSET THEN BEGIN
            IF NOT (ImprestMemo1.Status = ImprestMemo1.Status::"Pending Approval") THEN BEGIN
              status:='success*The imprest memo approval was successfully cancelled';
            END;
          END;
        END ELSE BEGIN
          status:='danger*An imprest with the given number does not exist, you are not the requestor or has not been sent for approval';
        END;
        EXIT(status);
        END ELSE IF recordType='imprest surrender' THEN BEGIN
          status:='danger*The imprest surrender could not be sent for approval';

        Payments.RESET;
        Payments.SETRANGE("Account No.", employeeNo);
        Payments.SETRANGE("No.",recordNo);
        Payments.SETRANGE(Status, Payments.Status::"Pending Approval");
        Payments.SETRANGE("Payment Type", Payments."Payment Type"::Surrender);
        Payments.SETRANGE("Document Type", Payments."Document Type"::Surrender);
        IF Payments.FINDSET THEN BEGIN
          CustomApprovalsMgmt.OnCancelPaymentsApprovalRequest(Payments);

            IF Payments2.GET(recordNo) THEN BEGIN
              IF NOT (Payments2.Status=Payments2.Status::"Pending Approval") THEN BEGIN
                status:='success*The imprest Surrender approval was successfully cancelled';
                 IF ImprestHeader.GET(Payments2."Imprest Issue Doc. No") THEN BEGIN
                  ImprestHeader.Selected:=FALSE;
                  ImprestHeader.MODIFY;
                  END;
                END;
              END;
          END ELSE BEGIN
            status:='danger*An imprest surrender with the given number does not exist, you are not the requestor or has not been sent for approval';
            END;
        EXIT(status);
              END ELSE IF recordType='purchase requisition' THEN BEGIN
                status:='danger*The Purchase Requisition approval could not be cancelled';
         PurchaseHeader.RESET;
            PurchaseHeader.SETRANGE("Request-By No.", employeeNo);
            PurchaseHeader.SETRANGE(Status, PurchaseHeader.Status::"Pending Approval");
            PurchaseHeader.SETRANGE("No.", recordNo);
            PurchaseHeader.SETRANGE("Document Type", PurchaseHeader."Document Type"::"Purchase Requisition");
            IF PurchaseHeader.FINDSET THEN BEGIN

             ApprovalsMgmt.OnCancelPurchaseApprovalRequest(PurchaseHeader);

             PurchaseHeader1.RESET;
            PurchaseHeader1.SETRANGE("Request-By No.", employeeNo);
            PurchaseHeader1.SETRANGE("No.", recordNo);
            PurchaseHeader1.SETRANGE("Document Type", PurchaseHeader."Document Type"::"Purchase Requisition");
            IF PurchaseHeader1.FINDSET THEN BEGIN
              IF NOT (PurchaseHeader1.Status = PurchaseHeader1.Status::"Pending Approval") THEN BEGIN
                status:='success*The Purchase Requisition approval was successfully cancelled';
                END;
              END;
           END ELSE BEGIN
            status:='danger*A Purchase Requisition with the given number does not exist, you are not the requestor or has not been sent for approval';
            END;
             END ELSE IF recordType='store requisition' THEN BEGIN
                status:='danger*The Store Requisition approval could not be cancelled';
         PurchaseHeader.RESET;
            PurchaseHeader.SETRANGE("Request-By No.", employeeNo);
            PurchaseHeader.SETRANGE(Status, PurchaseHeader.Status::"Pending Approval");
            PurchaseHeader.SETRANGE("No.", recordNo);
            PurchaseHeader.SETRANGE("Document Type", PurchaseHeader."Document Type"::"Store Requisition");
            IF PurchaseHeader.FINDSET THEN BEGIN

             ApprovalsMgmt.OnCancelPurchaseApprovalRequest(PurchaseHeader);

             PurchaseHeader1.RESET;
            PurchaseHeader1.SETRANGE("Request-By No.", employeeNo);
            PurchaseHeader1.SETRANGE("No.", recordNo);
            PurchaseHeader1.SETRANGE("Document Type", PurchaseHeader."Document Type"::"Store Requisition");
            IF PurchaseHeader1.FINDSET THEN BEGIN
              IF NOT (PurchaseHeader1.Status = PurchaseHeader1.Status::"Pending Approval") THEN BEGIN
                status:='success*The Store Requisition approval was successfully cancelled';
                END;
              END;
           END ELSE BEGIN
            status:='danger*A Store Requisition with the given number does not exist, you are not the requestor or has not been sent for approval';
            END;
                END ELSE IF recordType='transport requisition' THEN BEGIN
                  status:='danger*The fleet requisition approval could not be cancelled';
                    TransportRequisition.RESET;
                    TransportRequisition.SETRANGE("Employee No", employeeNo);
                    TransportRequisition.SETRANGE("Transport Requisition No", recordNo);
                    IF TransportRequisition.FINDSET THEN BEGIN
                      TransportRequisition.TESTFIELD(Status,TransportRequisition.Status::"Pending Approval");
                       CustomApprovalsMgmt.OnCancelFleetApprovalRequest(TransportRequisition);
                        IF TransportRequisition1.GET(recordNo) THEN BEGIN
                            IF NOT (TransportRequisition1.Status= TransportRequisition1.Status::"Pending Approval") THEN BEGIN
                              status:='success*The fleet requisition approval was successfully cancelled';
                              END;
                          END;
                      END ELSE BEGIN
                      status:='danger*A fleet requisition with the given number does not exist, has not been sent for approval or you are not the owner';
                    END;
                  END ELSE IF recordType='staff claim' THEN BEGIN
              status:='danger*The Staff claim approval could not be cancelled';

        Payments.RESET;
        Payments.SETRANGE("Account No.", employeeNo);
        Payments.SETRANGE("No.",recordNo);
        Payments.SETRANGE(Status, Payments.Status::"Pending Approval");
        Payments.SETRANGE("Payment Type", Payments."Payment Type"::"Staff Claim");
        Payments.SETRANGE("Document Type", Payments."Document Type"::"Staff Claims");
        IF Payments.FINDSET THEN BEGIN
          CustomApprovalsMgmt.OnCancelPaymentsApprovalRequest(Payments);

            IF Payments2.GET(recordNo) THEN BEGIN
              IF NOT (Payments2.Status=Payments2.Status::"Pending Approval") THEN BEGIN
                status:='success*The staff claim approval was successfully cancelled';
                  END;
              END;
          END ELSE BEGIN
            status:='danger*A Staff Claim with the given number does not exist, you are not the requestor or has not been sent for approval';
            END;
            END;
        EXIT(status);
        */

        status := 'danger*The record approval could not be cancelled';
        recordType := LOWERCASE(recordType);

        IF recordType = 'leave' THEN BEGIN
            status := 'danger*The leave approval could not be cancelled';

            leaveApplications.RESET;
            leaveApplications.SETRANGE("Application Code", recordNo);
            leaveApplications.SETRANGE("Employee No", employeeNo);

            IF leaveApplications.FINDSET THEN BEGIN
                // IF CustomApprovalsMgmt.CheckLeaveAppApprovalsWorkflowEnabled(leaveApplications) THEN
                CustomApprovalsMgmt.OnCancelLeaveAppApprovalRequest(leaveApplications);

                IF HRLeaveApplication1.GET(leaveApplications."Application Code") THEN BEGIN
                    IF HRLeaveApplication1.Status = leaveApplications.Status THEN BEGIN
                        status := 'warning*Your leave application approval could not be cancelled';
                    END ELSE BEGIN
                        status := 'success*Your leave application approval was successfully cancelled';
                    END;
                END;
            END ELSE BEGIN
                status := 'danger*The leave does not exist or you are not the requester';
            END;

        END ELSE IF recordType = 'imprest memo' THEN BEGIN
            status := 'danger*The imprest memo approval could not be cancelled';

            ImprestMemo.RESET;
            ImprestMemo.SETRANGE(Requestor, employeeNo);
            ImprestMemo.SETRANGE("No.", recordNo);
            ImprestMemo.SETRANGE(Status, ImprestMemo.Status::"Pending Approval");

            IF ImprestMemo.FINDSET THEN BEGIN
                CustomApprovalsMgmt.OnCancelImpMemoApprovalRequest(ImprestMemo);

                ImprestMemo1.RESET;
                ImprestMemo1.SETRANGE(Requestor, employeeNo);
                ImprestMemo1.SETRANGE("No.", recordNo);

                IF ImprestMemo1.FINDSET THEN BEGIN
                    IF NOT (ImprestMemo1.Status = ImprestMemo1.Status::"Pending Approval") THEN BEGIN
                        status := 'success*The imprest memo approval was successfully cancelled';
                    END;
                END;
            END ELSE BEGIN
                status := 'danger*An imprest with the given number does not exist, you are not the requestor or has not been sent for approval';
            END;

            EXIT(status);

        END ELSE IF recordType = 'imprest surrender' THEN BEGIN
            status := 'danger*The imprest surrender could not be sent for approval';

            Payments.RESET;
            Payments.SETRANGE("Account No.", employeeNo);
            Payments.SETRANGE("No.", recordNo);
            Payments.SETRANGE(Status, Payments.Status::"Pending Approval");
            Payments.SETRANGE("Payment Type", Payments."Payment Type"::Surrender);
            Payments.SETRANGE("Document Type", Payments."Document Type"::Surrender);

            IF Payments.FINDSET THEN BEGIN
                CustomApprovalsMgmt.OnCancelPaymentsApprovalRequest(Payments);

                IF Payments2.GET(recordNo) THEN BEGIN
                    IF NOT (Payments2.Status = Payments2.Status::"Pending Approval") THEN BEGIN
                        status := 'success*The imprest Surrender approval was successfully cancelled';

                        IF ImprestHeader.GET(Payments2."Imprest Issue Doc. No") THEN BEGIN
                            ImprestHeader.Selected := FALSE;
                            ImprestHeader.MODIFY;
                        END;
                    END;
                END;
            END ELSE BEGIN
                status := 'danger*An imprest surrender with the given number does not exist, you are not the requestor or has not been sent for approval';
            END;

            EXIT(status);

        END ELSE IF recordType = 'purchase requisition' THEN BEGIN
            status := 'danger*The Purchase Requisition approval could not be cancelled';

            PurchaseHeader.RESET;
            PurchaseHeader.SETRANGE("Request-By No.", employeeNo);
            PurchaseHeader.SETRANGE(Status, PurchaseHeader.Status::"Pending Approval");
            PurchaseHeader.SETRANGE("No.", recordNo);
            PurchaseHeader.SETRANGE("Document Type", PurchaseHeader."Document Type"::"Purchase Requisition");

            IF PurchaseHeader.FINDSET THEN BEGIN
                ApprovalsMgmt.OnCancelPurchaseApprovalRequest(PurchaseHeader);

                PurchaseHeader1.RESET;
                PurchaseHeader1.SETRANGE("Request-By No.", employeeNo);
                PurchaseHeader1.SETRANGE("No.", recordNo);
                PurchaseHeader1.SETRANGE("Document Type", PurchaseHeader1."Document Type"::"Purchase Requisition");

                IF PurchaseHeader1.FINDSET THEN BEGIN
                    IF NOT (PurchaseHeader1.Status = PurchaseHeader1.Status::"Pending Approval") THEN BEGIN
                        status := 'success*The Purchase Requisition approval was successfully cancelled';
                    END;
                END;
            END ELSE BEGIN
                status := 'danger*A Purchase Requisition with the given number does not exist, you are not the requestor or has not been sent for approval';
            END;

        END ELSE IF recordType = 'store requisition' THEN BEGIN
            status := 'danger*The Store Requisition approval could not be cancelled';

            PurchaseHeader.RESET;
            PurchaseHeader.SETRANGE("Request-By No.", employeeNo);
            PurchaseHeader.SETRANGE(Status, PurchaseHeader.Status::"Pending Approval");
            PurchaseHeader.SETRANGE("No.", recordNo);
            PurchaseHeader.SETRANGE("Document Type", PurchaseHeader."Document Type"::"Store Requisition");

            IF PurchaseHeader.FINDSET THEN BEGIN
                ApprovalsMgmt.OnCancelPurchaseApprovalRequest(PurchaseHeader);

                PurchaseHeader1.RESET;
                PurchaseHeader1.SETRANGE("Request-By No.", employeeNo);
                PurchaseHeader1.SETRANGE("No.", recordNo);
                PurchaseHeader1.SETRANGE("Document Type", PurchaseHeader1."Document Type"::"Store Requisition");

                IF PurchaseHeader1.FINDSET THEN BEGIN
                    IF NOT (PurchaseHeader1.Status = PurchaseHeader1.Status::"Pending Approval") THEN BEGIN
                        status := 'success*The Store Requisition approval was successfully cancelled';
                    END;
                END;
            END ELSE BEGIN
                status := 'danger*A Store Requisition with the given number does not exist, you are not the requestor or has not been sent for approval';
            END;

        END ELSE IF recordType = 'transport requisition' THEN BEGIN
            status := 'danger*The fleet requisition approval could not be cancelled';

            TransportRequisition.RESET;
            TransportRequisition.SETRANGE("Employee No", employeeNo);
            TransportRequisition.SETRANGE("Transport Requisition No", recordNo);

            IF TransportRequisition.FINDSET THEN BEGIN
                TransportRequisition.TESTFIELD(Status, TransportRequisition.Status::"Pending Approval");

                CustomApprovalsMgmt.OnCancelFleetApprovalRequest(TransportRequisition);

                IF TransportRequisition1.GET(recordNo) THEN BEGIN
                    IF NOT (TransportRequisition1.Status = TransportRequisition1.Status::"Pending Approval") THEN BEGIN
                        status := 'success*The fleet requisition approval was successfully cancelled';
                    END;
                END;
            END ELSE BEGIN
                status := 'danger*A fleet requisition with the given number does not exist, has not been sent for approval or you are not the owner';
            END;

        END ELSE IF recordType = 'staff claim' THEN BEGIN
            status := 'danger*The Staff claim approval could not be cancelled';

            Payments.RESET;
            Payments.SETRANGE("Account No.", employeeNo);
            Payments.SETRANGE("No.", recordNo);
            Payments.SETRANGE(Status, Payments.Status::"Pending Approval");
            Payments.SETRANGE("Payment Type", Payments."Payment Type"::"Staff Claim");
            Payments.SETRANGE("Document Type", Payments."Document Type"::"Staff Claims");

            IF Payments.FINDSET THEN BEGIN
                CustomApprovalsMgmt.OnCancelPaymentsApprovalRequest(Payments);

                IF Payments2.GET(recordNo) THEN BEGIN
                    IF NOT (Payments2.Status = Payments2.Status::"Pending Approval") THEN BEGIN
                        status := 'success*The staff claim approval was successfully cancelled';
                    END;
                END;
            END ELSE BEGIN
                status := 'danger*A Staff Claim with the given number does not exist, you are not the requestor or has not been sent for approval';
            END;
        END;

        EXIT(status);
    end;

    procedure changePassword(employeeNo: Code[50]; currentPassword: Text; newPassword: Text; confirmPassword: Text) status: Text
    var
        HRPortalUsers: Record HRPortalUsers;
    begin
        status:='danger*Your password could not be changed. Please try again';
        HRPortalUsers.RESET;
        HRPortalUsers.SETRANGE(employeeNo, employeeNo);
        HRPortalUsers.SETRANGE(password, currentPassword);
        IF HRPortalUsers.FINDSET THEN BEGIN
           IF STRLEN(newPassword)>3 THEN BEGIN
               IF newPassword=confirmPassword THEN BEGIN
                     HRPortalUsers.password:= newPassword;
                     HRPortalUsers.changedPassword:= TRUE;
                     IF HRPortalUsers.MODIFY(TRUE) THEN BEGIN
                          status:='success*Your password was successfully updated';
                       END ELSE BEGIN
                          status:='danger*Your password could not be changed. Please try again';
                         END;
                 END ELSE BEGIN
                   status:='danger*New Password and confirm new password do not match!!!';
                   END;
             END ELSE BEGIN
               status:='danger*The password you entered as your new password is too short. It should be atleast 4 characters';
               END;
          END ELSE BEGIN
            status:='danger*The password you entered as your current password is wrong. Please try again';
            END;
        EXIT(status);
    end;

    procedure deleteRequisitionLine(employeeNo: Code[250]; requisitionNo: Code[250]; lineNo: Integer; documentType: Integer) status: Text
    var
        PurchaseLine: Record "Purchase Line";
    begin
        status:='danger*Your Requisition Line could not be deleted';
            PurchaseHeader.RESET;
            PurchaseHeader.SETRANGE("Request-By No.", employeeNo);
            PurchaseHeader.SETRANGE(Status, PurchaseHeader.Status::Open);
            PurchaseHeader.SETRANGE("No.", requisitionNo);
            IF PurchaseHeader.FINDSET THEN BEGIN
               PurchaseLine.RESET;
                PurchaseLine.SETRANGE("Document Type", documentType);
                PurchaseLine.SETRANGE("Document No.", requisitionNo);
                PurchaseLine.SETRANGE("Line No.", lineNo);
                IF PurchaseLine.FINDSET THEN BEGIN
                IF PurchaseLine.DELETE(TRUE) THEN BEGIN
                  status:='success*The Requisition Line was successfully deleted';//+FORMAT(directUnitCost);
                  END ELSE BEGIN
                    status:='danger*Your Requisition Line could not be deleted';
                    END;
                  END ELSE BEGIN
                     status:='danger*The Requisition Line does not exist'+FORMAT(lineNo);
                    END;
              END ELSE BEGIN
                status:='danger*A Requisition with the given number does not exist, you are not the owner or is no longer open';
                END;
        EXIT(status);
    end;

    procedure sendStaffClaimApproval(employeeNo: Code[50]; staffClaim: Code[50]) status: Text
    var
        TEXT012: Label 'The Requestor Must Be Part Of the Project  Team on The Memo';
        ProjectTeam: Record "Project Members";
        ImprestMemo1: Record "Imprest Memo";
    begin
        status:='danger*The staff claim could not be sent for approval';

        Payments.RESET;
        Payments.SETRANGE("Account No.", employeeNo);
        Payments.SETRANGE("No.",staffClaim);
        Payments.SETRANGE(Status, Payments.Status::Open);
        Payments.SETRANGE("Payment Type", Payments."Payment Type"::"Staff Claim");
        Payments.SETRANGE("Document Type", Payments."Document Type"::"Staff Claims");
        IF Payments.FINDSET THEN BEGIN
          Payments.TESTFIELD("Account No.");
          Payments.TESTFIELD("Account Name");
          Payments.TESTFIELD("Shortcut Dimension 1 Code");
          Payments.TESTFIELD(Job);
          Payments.TESTFIELD("Job Task No");
        IF CustomApprovalsMgmt.CheckPaymentsApprovalsWorkflowEnabled(Payments) THEN
          CustomApprovalsMgmt.OnSendPaymentsForApproval(Payments);
              IF Payments2.GET(staffClaim) THEN BEGIN
              IF Payments2.Status=Payments2.Status::"Pending Approval" THEN BEGIN
                status:='success*The staff claim was successfully sent for approval';
                END;
              END;
          END ELSE BEGIN
            status:='danger*A staff claim with the given number does not exist, you are not the requestor or is no longer open';
            END;
        EXIT(status);
    end;

    procedure createStaffClaim(employeeNo: Code[50]; claimNo: Code[50]; paymentNarration: Text; fundCode: Code[100]; job: Code[100]; jobTask: Code[100]) status: Text
    begin
        status:='danger*Your staff claim could not be captured';
        IF claimNo='' THEN BEGIN //new imprest surrender
          Payments.INIT;
          Payments."Document Type":= Payments."Document Type"::"Staff Claims";
          Payments.VALIDATE("Document Type");
          Payments."Payment Type":=Payments."Payment Type"::"Staff Claim";
          Payments.VALIDATE("Payment Type");
          Payments."Account Type":= Payments."Account Type"::Employee;
          Payments.VALIDATE("Account Type");
          Payments."Account No.":=employeeNo;
          Payments.VALIDATE("Account No.");
          Payments."Payment Narration":= paymentNarration;
          Payments.VALIDATE("Payment Narration");
          Payments."Shortcut Dimension 2 Code":= fundCode;
          Payments.VALIDATE("Shortcut Dimension 2 Code");
          Payments.Job:= job;
          Payments.VALIDATE(Job);
          Payments."Job Task No":= jobTask;
          Payments.VALIDATE("Job Task No");
          Payments."Job Task No.":=jobTask;
          Payments.VALIDATE("Job Task No.");
          IF Payments.INSERT(TRUE) THEN BEGIN
            status:='success*Your staff claim was successfully captured*'+Payments."No.";
            END ELSE BEGIN
              status:='danger*Your staff claim could not be captured';
              END;

          END ELSE BEGIN //existing
            Payments.RESET;
            Payments.SETRANGE("No.", claimNo);
            Payments.SETRANGE("Account No.", employeeNo);
            Payments.SETRANGE(Status, Payments.Status::Open);
            IF Payments.FINDSET THEN BEGIN
              Payments."Payment Narration":= paymentNarration;
              Payments.VALIDATE("Payment Narration");
              Payments."Shortcut Dimension 2 Code":= fundCode;
              Payments.VALIDATE("Shortcut Dimension 2 Code");
              Payments.Job:= job;
              Payments.VALIDATE(Job);
              Payments."Job Task No":= jobTask;
              Payments.VALIDATE("Job Task No");
              Payments."Job Task No.":=jobTask;
              Payments.VALIDATE("Job Task No.");

                IF Payments.MODIFY(TRUE) THEN BEGIN
                   status:='success*Your staff claim was successfully updated';
                  END ELSE BEGIN
                     status:='danger*Your staff claim could not be updated';
                    END;

              END ELSE BEGIN
                status:='danger*A staff claim with the given number does not exist, you are not the owner or is no longer open';
                END;

            END;
        EXIT(status);
    end;

    procedure deleteStaffClaimLine(employeeNo: Code[100]; claimNo: Code[100]; lineNo: Integer) status: Text
    var
        PVLines: Record "PV Lines";
    begin
        status:='danger*The staff claim line could not be deleted';
        Payments.RESET;
        Payments.SETRANGE("No.", claimNo);
        Payments.SETRANGE("Account No.", employeeNo);
        Payments.SETRANGE(Status, Payments.Status::Open);
        IF Payments.FINDSET THEN BEGIN
              PVLines.RESET;
              PVLines.SETRANGE(No, claimNo);
              PVLines.SETRANGE("Line No", lineNo);
              IF PVLines.FINDSET THEN BEGIN
                 IF PVLines.DELETE(TRUE) THEN BEGIN
                 status:='success*The staff claim line was successfully deleted';
                END ELSE BEGIN
                  status:='danger*The staff claim line could not be deleted'
                  END;
              END ELSE BEGIN
                status:='danger*The staff claim line could not be deleted';
                END;
          END ELSE BEGIN
            status:='danger*A staff claim with the given number does not exist, you are not the owner or is no longer open';
            END;
    end;

    procedure createStaffClaimLine(employeeNo: Code[100]; claimNo: Code[100]; voteItem: Code[100]; description: Text; amount: Decimal) status: Text
    var
        PVLines: Record "PV Lines";
    begin
        status:='danger*The staff claim line could not be deleted';
           Payments.RESET;
           Payments.SETRANGE("No.", claimNo);
           Payments.SETRANGE("Account No.", employeeNo);
           Payments.SETRANGE(Status, Payments.Status::Open);
           IF Payments.FINDSET THEN BEGIN
                 PVLines.INIT;
                 PVLines.No:=claimNo;
                 PVLines.VALIDATE(No);
                 PVLines."Type of Expense":= voteItem;
                 PVLines.VALIDATE("Type of Expense");
                 PVLines.Description:= description;
                 PVLines.VALIDATE(Description);
                 PVLines.Amount:= amount;
                 PVLines.VALIDATE(Amount);
                    IF PVLines.INSERT(TRUE) THEN BEGIN
                    status:='success*The staff claim line was successfully added';
                   END ELSE BEGIN
                     status:='danger*The staff claim line could not be added'
                     END;

             END ELSE BEGIN
               status:='danger*A staff claim with the given number does not exist, you are not the owner or is no longer open';
               END;
    end;

    procedure editStaffClaimLine(lineNo: Integer; employeeNo: Code[100]; claimNo: Code[100]; voteItem: Code[100]; description: Text; amount: Decimal) status: Text
    var
        PVLines: Record "PV Lines";
    begin
        status:='danger*The staff claim line could not be deleted';
           Payments.RESET;
           Payments.SETRANGE("No.", claimNo);
           Payments.SETRANGE("Account No.", employeeNo);
           Payments.SETRANGE(Status, Payments.Status::Open);
           IF Payments.FINDSET THEN BEGIN
                 PVLines.RESET;
                 PVLines.SETRANGE("Line No", lineNo);
                 PVLines.SETRANGE(No, claimNo);
                 IF PVLines.FINDSET THEN BEGIN
                     PVLines.VALIDATE(No);
                     PVLines."Type of Expense":= voteItem;
                     PVLines.VALIDATE("Type of Expense");
                     PVLines.Description:= description;
                     PVLines.VALIDATE(Description);
                     PVLines.Amount:= amount;
                     PVLines.VALIDATE(Amount);
                        IF PVLines.MODIFY(TRUE) THEN BEGIN
                        status:='success*The staff claim line was successfully updated';
                       END ELSE BEGIN
                         status:='danger*The staff claim line could not be updated'
                         END;
                 END ELSE BEGIN
                   status:='danger*The staff claim line does not exist';
                   END;
             END ELSE BEGIN
               status:='danger*A staff claim with the given number does not exist, you are not the owner or is no longer open';
               END;
    end;

    procedure sendStoreRequisitionApproval(employeeNo: Code[50]; requisitionNo: Code[50]) status: Text
    var
        TEXT012: Label 'The Requestor Must Be Part Of the Project  Team on The Memo';
        PurchaseHeader1: Record "Purchase Header";
    begin
        status:='danger*The Store Requisition could not be sent for approval';
         PurchaseHeader.RESET;
            PurchaseHeader.SETRANGE("Request-By No.", employeeNo);
            PurchaseHeader.SETRANGE(Status, PurchaseHeader.Status::Open);
            PurchaseHeader.SETRANGE("No.", requisitionNo);
            PurchaseHeader.SETRANGE("Document Type", PurchaseHeader."Document Type"::"Store Requisition");
            IF PurchaseHeader.FINDSET THEN BEGIN
              PurchaseHeader.TESTFIELD("Shortcut Dimension 1 Code");
              PurchaseHeader.TESTFIELD("Shortcut Dimension 2 Code");
              PurchaseHeader.TESTFIELD(Description);
        //TESTFIELD("Requester ID",USERID);
             /*
             TESTFIELD(Description);
        TESTFIELD("Shortcut Dimension 1 Code");
        TESTFIELD("Shortcut Dimension 2 Code");
        //TESTFIELD("Shortcut Dimension 3 Code");
        IF ApprovalsMgmt.CheckPurchaseApprovalPossible(Rec) THEN
          ApprovalsMgmt.OnSendPurchaseDocForApproval(Rec);*/
            IF ApprovalsMgmt.CheckPurchaseApprovalPossible(PurchaseHeader) THEN
          ApprovalsMgmt.OnSendPurchaseDocForApproval(PurchaseHeader);

             PurchaseHeader1.RESET;
            PurchaseHeader1.SETRANGE("Request-By No.", employeeNo);
            PurchaseHeader1.SETRANGE("No.", requisitionNo);
            PurchaseHeader1.SETRANGE("Document Type", PurchaseHeader."Document Type"::"Store Requisition");
            IF PurchaseHeader1.FINDSET THEN BEGIN
              IF PurchaseHeader1.Status = PurchaseHeader1.Status::"Pending Approval" THEN BEGIN
                status:='success*The Store Requisition was successfully sent for approval';
                END;
              END;
           END ELSE BEGIN
            status:='danger*A Store Requisition with the given number does not exist, you are not the requestor or is no longer open';
            END;
        EXIT(status);
    end;

    procedure createStoreRequisitionLine(employeeNo: Code[250]; requisitionNo: Code[250]; itemCategory: Code[250]; item: Code[250]; quantity: Decimal) status: Text
    var
        PurchaseLine: Record "Purchase Line";
    begin
        status:='danger*Your Requisition Line could not be added';
            PurchaseHeader.RESET;
            PurchaseHeader.SETRANGE("Request-By No.", employeeNo);
            PurchaseHeader.SETRANGE(Status, PurchaseHeader.Status::Open);
            PurchaseHeader.SETRANGE("No.", requisitionNo);
            IF PurchaseHeader.FINDSET THEN BEGIN
              IF (PurchaseHeader."Document Type"=PurchaseHeader."Document Type"::"Store Requisition") OR (PurchaseHeader."Document Type"=PurchaseHeader."Document Type"::"Purchase Requisition") THEN BEGIN
                //add line
                PurchaseLine.INIT;
                //Document Type,Document No.,Line No.
                IF PurchaseHeader."Document Type"= PurchaseHeader."Document Type"::"Store Requisition" THEN BEGIN
                PurchaseLine."Document Type":= PurchaseLine."Document Type"::"Store Requisition";
                END;
                 IF PurchaseHeader."Document Type"= PurchaseHeader."Document Type"::"Purchase Requisition" THEN BEGIN
                PurchaseLine."Document Type":= PurchaseLine."Document Type"::"Purchase Requisition";
                END;
                PurchaseLine."Document No.":=requisitionNo;
                PurchaseLine.VALIDATE("Document No.");
                PurchaseLine."Line No.":= getPurchaseLineNo(requisitionNo, PurchaseLine."Document Type");
                PurchaseLine.VALIDATE("Line No.");
                PurchaseLine."Item Category":=itemCategory;
                PurchaseLine.VALIDATE("Item Category");
                PurchaseLine."Service/Item Code":=item;
                PurchaseLine.VALIDATE("Service/Item Code");
                PurchaseLine."Qty. Requested":= quantity;
                PurchaseLine.VALIDATE("Qty. Requested");

                IF PurchaseLine.INSERT(TRUE) THEN BEGIN
                   PurchaseLine.VALIDATE("Qty. Requested", quantity);

                PurchaseLine.MODIFY(TRUE);
                  status:='success*The Requisition Line was successfully added';//+FORMAT(directUnitCost);
                  END ELSE BEGIN
                    status:='danger*Your Requisition Line could not be added';
                    END;
                END;
              END ELSE BEGIN
                status:='danger*A Requisition with the given number does not exist, you are not the owner or is no longer open';
                END;
        EXIT(status);
    end;
}
