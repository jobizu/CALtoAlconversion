codeunit 50020 eRecruitment
{

    trigger OnRun()
    begin
        //MESSAGE(FnSubmitProfileApplication('CN018'));
        //MESSAGE(FnJobApplication('CAND0004','VACANCY0012'));
    end;

    var
        DynasoftPortalUser: Record "Dynasoft Portal User";
        ApplicationEntryNumber: Integer;
        ApplicationQualification1: Record "Application Qualification";
        SMTPMailSetup: Record "Email Account" temporary;
        smtpmailsetupScenario: Codeunit "Email Scenario";
        Email2: Text;
        Body: Text;
        FileDirectory: Text;
        FileName: Text;
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        RecordIDNumber: RecordID;

    procedure FnRegistration(idnumber: Text; firstname: Text; lastname: Text; middlename: Text; email: Text; phoneNumber: Text) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
    begin
        Contact.RESET;
              Contact.SETRANGE("E-Mail", email);
              Contact.SETRANGE(Type, Contact.Type::Person);
             Contact.SETRANGE(RecordType, Contact.RecordType::recruitment);
              Contact.SETRANGE("ID Number", idnumber);
              IF Contact.FINDSET THEN BEGIN
                  status:='found*Another Applicant with the given email address exists!';
                END ELSE BEGIN
                  MarketingSetup.GET;
                  Contact.INIT;
                  Contact."No.":=NoSeriesManagement.GetNextNo(MarketingSetup."Contact Nos.", TODAY);
                  Contact.Name := firstname+' '+lastname+' '+middlename;
                  Contact.Type:=Contact.Type::Person;
                  Contact."Phone No." :=phoneNumber;
                 Contact.RecordType := Contact.RecordType::recruitment;
                  Contact."E-Mail":= email;
                  Contact."ID Number":=idnumber;
                  IF Contact.INSERT(TRUE) THEN BEGIN
                    FnCreateApplicantAccountRequest(email, idnumber);
                    // Amos --> Disabled this temporarily to allow testing of the system. Remove the comments once the mail server is working correctly
                   FnSendEmaiNotificationOnApplicantRegRequestAcknowledge(Contact);
                   FnSendEmaiNotificationOnApplicantAccountActivation(Contact);
                    status:='success*Your Aplicant account was successfully created. Please log in to complete your profile!';
                     END ELSE BEGIN
                    status:='danger*Your Aplicant account was not created successfully.Kindly Contact System Administrator';
                  END;
                  END;
            EXIT(status);
    end;

    procedure FnResetPassword(emailaddress: Text) passChangestatus: Text
    var
        DynasoftPortalUser: Record "Dynasoft Portal User";
        RandomDigit: Text;
        Body: Text;
    begin
        DynasoftPortalUser.RESET;
        DynasoftPortalUser.SETRANGE("Authentication Email",emailaddress);
        IF DynasoftPortalUser.FINDSET THEN BEGIN
        RandomDigit := CREATEGUID;
        RandomDigit := DELCHR(RandomDigit,'=','{}-01');
        RandomDigit := COPYSTR(RandomDigit,1,8);
        DynasoftPortalUser."Password Value":=RandomDigit;
        DynasoftPortalUser."Last Modified Date":=TODAY;
        DynasoftPortalUser."Change Password":=FALSE;
        DynasoftPortalUser."Record Type":=DynasoftPortalUser."Record Type"::"Job Applicant";
        IF DynasoftPortalUser.MODIFY(TRUE) THEN BEGIN
          passChangestatus:='success*Password Reset Successfully';
         ResetSendEmail(emailaddress);
          END ELSE BEGIN
          passChangestatus:='danger*The Password was Not Modified';
          END;
          END ELSE BEGIN
          passChangestatus:='emailnotfound*Email Address is Missing';
          END;
    end;

    procedure ResetSendEmail(emailaddress: Text)
    var
        DynasoftPortalUser: Record "Dynasoft Portal User";
        SMTPMailSetup: Record "Email Account" temporary;
        smtpmailsetupScenario: Codeunit "Email Scenario";
        Email2: Text;
        Body: Text;
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
    begin
        DynasoftPortalUser.RESET;
        DynasoftPortalUser.SETRANGE("Authentication Email",emailaddress);
        IF DynasoftPortalUser.FINDSET THEN BEGIN
              smtpmailsetupScenario.GetDefaultEmailAccount(SMTPMailSetup);
              Email2:= SMTPMailSetup."Email Address";
              Body:='CANDIDATE PASSWORD RESET';
             SMTP.Create(emailaddress, 'CANDIDATE PASSWORD RESET', 'Dear '+DynasoftPortalUser."Full Name"+',<BR><BR>'+
            'Your Password for the account <b>'+' '+FORMAT(DynasoftPortalUser."Authentication Email")+' '+'</b> has been Reset Successfully.Kindly Change your Password on Login<BR>'+
            'Use the following link to acess the E-Recruitment Portl.'+' '+'<b><a href="#">E-Recruitment Portal</a></b><BR>Your New Credentials are:'
            +'<BR>'
            +'Username:'+' <b>'+DynasoftPortalUser."Authentication Email"+'</b><BR>Password:'+' <b>'+DynasoftPortalUser."Password Value"+'</b>', TRUE);
            EmailHelper.AddRecipients(SMTP, Enum::"Email Recipient Type"::Bcc, Email2);
            SMTP.AppendToBody('<BR><BR>Kind Regards,'+'<BR><BR>Human Resource <BR><BR>[THIS IS AN AUTOMATED MESSAGE - PLEASE DO NOT REPLY DIRECTLY TO THIS EMAIL]<BR>');
            if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                Error(GetLastErrorText());
        END;
    end;

    procedure FnApplicantProfileRegistration(prefix: Integer; applicantNumber: Text; surname: Text; firstname: Text; othernames: Text; gender: Integer; idnumber: Integer; passportnumber: Text; nationality: Text; religion: Option; dateofbirth: Date; countyofresidence: Text; countyoforigin: Text; ethnicity: Text; nhif: Text; nssf: Text; mobilephonenumber: Text; krapin: Text; maritalstatus: Integer; address: Code[50]; disabilitycertificate: Code[50]; disabilitysummary: Text[50]; phonenumber2: Text; isdisable: Boolean; postalcodes: Code[50]) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        Applicant: Record Applicant;
    begin
             Applicant.RESET;
             Applicant.SETRANGE("Candidate No.", applicantNumber);
             IF Applicant.FINDSET THEN BEGIN
                 Applicant.Tittles:=prefix;
                 Applicant."First Name":=firstname;
                 Applicant."Middle Name" := othernames;
                 Applicant."Last Name":=surname;
                 Applicant."Full Names":=firstname +' '+ othernames +' '+surname;
                 Applicant.Gender:=gender;
                 Applicant."ID Number":=idnumber;
                 Applicant."Passport No.":=passportnumber;
                 Applicant.Nationality:=nationality;
                 Applicant.Religion:=religion;
                 Applicant."Birth Date":=dateofbirth;
                 Applicant."County of Birth":=countyoforigin;
                 Applicant."Ethnic Group":=ethnicity;
                 Applicant.Nationality:=nationality;
                 Applicant."Mobile Phone No.":=mobilephonenumber;
                 Applicant."NHIF No":=nhif;
                 Applicant."NSSF No":=nssf;
                 Applicant."KRA Pin":=krapin;
                 Applicant."Country/Region Code":=nationality;
                 Applicant."County of Birth":=countyoforigin;
                 Applicant.Address:=address;
                 Applicant."Phone No.":=phonenumber2;
                 Applicant."Marital Status":=maritalstatus;
                 IF(isdisable= TRUE)THEN BEGIN
                   Applicant.Disabled:=TRUE;
                 END;
                 Applicant."Phone No.":=phonenumber2;
                 Applicant."Post Code":=postalcodes;
                 Applicant."Disability Certificate No":=disabilitycertificate;
                 Applicant."Disability Description":=disabilitysummary;
                 Applicant."Last Date Modified":=TODAY;
                 Applicant."Last Modified Date Time":=CURRENTDATETIME;
                 IF Applicant.MODIFY(TRUE) THEN BEGIN
                  status:='success*Your Aplicant account was successfully created. Please proceed to complete your profile!';
                    END ELSE BEGIN
                   status:='danger*Your Aplicant account was not created successfully.Kindly Contact System Administrator';
                  END;
               END ELSE BEGIN
                 Applicant.INIT;
                 Applicant.Tittles:=prefix;
                 Applicant."First Name":=firstname;
                 Applicant."Middle Name" := othernames;
                 Applicant."Last Name":=surname;
                 Applicant.Gender:=gender;
                 Applicant."ID Number":=idnumber;
                 Applicant."Passport No.":=passportnumber;
                 Applicant.Nationality:=nationality;
                 Applicant.Religion:=religion;
                 Applicant."Birth Date":=dateofbirth;
                 Applicant."County of Birth":=countyoforigin;
                 Applicant."Ethnic Group":=ethnicity;
                 Applicant.Nationality:=nationality;
                 Applicant."Mobile Phone No.":=mobilephonenumber;
                 Applicant."Country/Region Code":=nationality;
                 Applicant."County of Birth":=countyoforigin;
                 Applicant.Address:=address;
                 Applicant."Marital Status":=maritalstatus;
                 Applicant."KRA Pin":=krapin;
                 Applicant."Phone No.":=phonenumber2;
                 Applicant."Post Code":=postalcodes;
                  IF(isdisable=TRUE)THEN BEGIN
                   Applicant.Disabled:=TRUE;
                 END;
                 Applicant."Disability Certificate No":=disabilitycertificate;
                 Applicant."Disability Description":=disabilitysummary;
                 Applicant."Last Date Modified":=TODAY;
                 Applicant."Last Modified Date Time":=CURRENTDATETIME;
                 IF Applicant.INSERT(TRUE) THEN BEGIN
                  status:='success*Your Aplicant account was successfully created. Please proceed to complete your profile!';
                    END ELSE BEGIN
                   status:='danger*Your Aplicant account was not created successfully.Kindly Contact System Administrator';
                 END;
               END;
        EXIT(status);
    end;

    procedure FnAcademicQualifications(applicantNumber: Text; educationlevel: Integer; institutionname: Text; country: Text; qualificationtitle: Text; specializationarea: Text; attainedscore: Integer; graduationyear: Text; startdate: Date; enddate: Date) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
    begin

              JobApplicantsQualification.INIT;
              JobApplicantsQualification."Candidate No.":=applicantNumber;
              JobApplicantsQualification."Education Level":=educationlevel;
              JobApplicantsQualification.Country:=country;
              JobApplicantsQualification."Qualification Category":=JobApplicantsQualification."Qualification Category"::Academic;
              JobApplicantsQualification."Qualification Code":=qualificationtitle;
              JobApplicantsQualification."Specialized Domain Area":=specializationarea;
              JobApplicantsQualification."Attained Score":=attainedscore;
              JobApplicantsQualification."Graduation Year":=graduationyear;
              JobApplicantsQualification."Institution/Company":=institutionname;
              JobApplicantsQualification.Type:=JobApplicantsQualification.Type::External;
              JobApplicantsQualification."From Date":=startdate;
              JobApplicantsQualification."To Date":=enddate;
              JobApplicantsQualification.Description:=qualificationtitle;
              IF JobApplicantsQualification.INSERT(TRUE) THEN BEGIN
                status:='success*Details were successfully submitted';
              END ELSE BEGIN
             status:='danger*Details Could not be Submitted';

           END;
        EXIT(status);
    end;

    procedure FnUpdateAcademicQualifications(applicantNumber: Text; EntryNumber: Integer; educationlevel: Integer; institutionname: Text; country: Text; qualificationtitle: Text; specializationarea: Text; attainedscore: Integer; graduationyear: Text; startdate: Date; enddate: Date) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
    begin
              JobApplicantsQualification.RESET;
              JobApplicantsQualification.SETRANGE("Line No.",EntryNumber);
              JobApplicantsQualification.SETRANGE("Candidate No.", applicantNumber);
              IF JobApplicantsQualification.FINDSET THEN BEGIN
              JobApplicantsQualification."Candidate No.":=applicantNumber;
              JobApplicantsQualification."Education Level":=educationlevel;
              JobApplicantsQualification.Country:=country;
              JobApplicantsQualification."Qualification Category":=JobApplicantsQualification."Qualification Category"::Academic;
              JobApplicantsQualification."Qualification Code":=qualificationtitle;
              JobApplicantsQualification."Specialized Domain Area":=specializationarea;
              JobApplicantsQualification."Attained Score":=attainedscore;
              JobApplicantsQualification."Graduation Year":=graduationyear;
              JobApplicantsQualification."Institution/Company":=institutionname;
              JobApplicantsQualification.Type:=JobApplicantsQualification.Type::External;
              JobApplicantsQualification."From Date":=startdate;
              JobApplicantsQualification."To Date":=enddate;
              JobApplicantsQualification.Description:=qualificationtitle;
              IF JobApplicantsQualification.MODIFY(TRUE) THEN BEGIN
              status:='success*The Academic Details were successfully Saved';
              END ELSE BEGIN
              status:='danger*The Academic Details Could not be Saved';
           END;
           END ELSE BEGIN
           status:='success*The Academic Details could not be found';
          END;
        EXIT(status);
    end;

    procedure FnApplicationAcademicQualifications(applicantNumber: Text; jobApplicationNo: Text; educationlevel: Integer; institutionname: Text; country: Text; qualificationtitle: Text; specializationarea: Text; attainedscore: Integer; graduationyear: Text; startdate: Date; enddate: Date) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
        ApplicationQualification: Record "Application Qualification";
    begin

              ApplicationQualification.INIT;
              ApplicationQualification."Candidate No.":=applicantNumber;
              ApplicationQualification."Application No.":=jobApplicationNo;;
              ApplicationQualification."Education Level":=educationlevel;
              ApplicationQualification.Country:=country;
              ApplicationQualification."Qualification Category":=ApplicationQualification."Qualification Category"::Academic;
              ApplicationQualification."Qualification Code":=qualificationtitle;
              ApplicationQualification."Specialized Domain Area":=specializationarea;
              ApplicationQualification."Attained Score":=attainedscore;
              ApplicationQualification."Graduation Year":=graduationyear;
              ApplicationQualification."Institution/Company":=institutionname;
              ApplicationQualification."From Date":=startdate;
              ApplicationQualification."To Date":=enddate;
              ApplicationQualification.Description:=qualificationtitle;
              IF ApplicationQualification.INSERT(TRUE) THEN BEGIN
                status:='success*Details were successfully submitted';
              END ELSE BEGIN
             status:='danger*Details Could not be Submitted';

           END;
        EXIT(status);
    end;

    procedure FnUpdateApplicationAcademicQualifications(applicantNumber: Text; EntryNumber: Integer; jobApplicationNo: Text; educationlevel: Integer; institutionname: Text; country: Text; qualificationtitle: Text; specializationarea: Text; attainedscore: Integer; graduationyear: Text; startdate: Date; enddate: Date) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
        ApplicationQualification: Record "Application Qualification";
    begin
              ApplicationQualification.RESET;
              ApplicationQualification.SETRANGE("Line No.",EntryNumber);

              IF ApplicationQualification.FINDSET THEN BEGIN
              ApplicationQualification."Candidate No.":=applicantNumber;
              ApplicationQualification."Application No.":=jobApplicationNo;;
              ApplicationQualification."Education Level":=educationlevel;
              ApplicationQualification.Country:=country;
              ApplicationQualification."Qualification Category":=ApplicationQualification."Qualification Category"::Academic;
              ApplicationQualification."Qualification Code":=qualificationtitle;
              ApplicationQualification."Specialized Domain Area":=specializationarea;
              ApplicationQualification."Attained Score":=attainedscore;
              ApplicationQualification."Graduation Year":=graduationyear;
              ApplicationQualification."Institution/Company":=institutionname;
              ApplicationQualification."From Date":=startdate;
              ApplicationQualification."To Date":=enddate;
              ApplicationQualification.Description:=qualificationtitle;
              IF ApplicationQualification.MODIFY(TRUE) THEN BEGIN
                status:='success*The Academic Details were successfully saved';
              END ELSE BEGIN
             status:='danger*The Academic Details could not be saved';
           END;
           END ELSE BEGIN
           status:='danger*The Academic Details could not be saved';
          END;
        EXIT(status);
    end;

    procedure FnProffessionalQualifications(applicantNumber: Text; educationlevel: Text; institutionname: Text; country: Text; qualificationtitle: Text; specializationarea: Text; attainedscore: Integer; graduationyear: Text; startdate: Date; enddate: Date) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
    begin
              JobApplicantsQualification.INIT;
              JobApplicantsQualification."Candidate No.":=applicantNumber;
              JobApplicantsQualification."Proffessional Qualifications":=educationlevel;
              JobApplicantsQualification.Country:=country;
              JobApplicantsQualification."Qualification Category":=JobApplicantsQualification."Qualification Category"::Professional;
              JobApplicantsQualification."Qualification Code":=qualificationtitle;
              JobApplicantsQualification."Specialized Domain Area":=specializationarea;
              JobApplicantsQualification."Attained Score":=attainedscore;
              JobApplicantsQualification."Graduation Year":=graduationyear;
              JobApplicantsQualification.Type:=JobApplicantsQualification.Type::External;
              JobApplicantsQualification."Institution/Company":=institutionname;
              JobApplicantsQualification."From Date":=startdate;
              JobApplicantsQualification."To Date":=enddate;
              JobApplicantsQualification.Description:=qualificationtitle;
              IF JobApplicantsQualification.INSERT(TRUE) THEN BEGIN
                status:='success*Details were successfully submitted';
              END ELSE BEGIN
             status:='danger*Details Could not be Submitted';

           END;
        EXIT(status);
    end;

    procedure FnUpdateProffessionalQualifications(EntryNo: Integer; applicantNumber: Text; educationlevel: Text; institutionname: Text; country: Text; qualificationtitle: Text; specializationarea: Text; attainedscore: Integer; graduationyear: Text; startdate: Date; enddate: Date) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
    begin
              JobApplicantsQualification.RESET;
              JobApplicantsQualification.SETRANGE("Line No.",EntryNo);
              JobApplicantsQualification.SETRANGE("Candidate No.", applicantNumber);
              IF JobApplicantsQualification.FINDSET THEN BEGIN
              JobApplicantsQualification."Candidate No.":=applicantNumber;
              JobApplicantsQualification."Proffessional Qualifications":=educationlevel;
              JobApplicantsQualification.Country:=country;
              JobApplicantsQualification."Qualification Category":=JobApplicantsQualification."Qualification Category"::Professional;
              JobApplicantsQualification."Qualification Code":=qualificationtitle;
              JobApplicantsQualification."Specialized Domain Area":=specializationarea;
              JobApplicantsQualification."Attained Score":=attainedscore;
              JobApplicantsQualification."Graduation Year":=graduationyear;
              JobApplicantsQualification.Type:=JobApplicantsQualification.Type::External;
              JobApplicantsQualification."Institution/Company":=institutionname;
              JobApplicantsQualification."From Date":=startdate;
              JobApplicantsQualification."To Date":=enddate;
              JobApplicantsQualification.Description:=qualificationtitle;
              IF JobApplicantsQualification.MODIFY(TRUE) THEN BEGIN
                status:='success*Details were successfully submitted';
              END ELSE BEGIN
             status:='danger*Details Could not be Submitted';
             END;
           END;
        EXIT(status);
    end;

    procedure FnApplicationProffessionalQualifications(applicantNumber: Text; JobApplicationNo: Text; proffesionalQualification: Text; institutionname: Text; country: Text; qualificationtitle: Text; specializationarea: Text; attainedscore: Integer; graduationyear: Text; startdate: Date; enddate: Date) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
        ApplicationQualification: Record "Application Qualification";
    begin

              ApplicationQualification.INIT;
              ApplicationQualification."Candidate No.":=applicantNumber;
              ApplicationQualification."Application No.":=JobApplicationNo;
              ApplicationQualification."Proffessional Qualification":=proffesionalQualification;
              ApplicationQualification.Country:=country;
              ApplicationQualification."Qualification Category":=ApplicationQualification."Qualification Category"::Professional;
              ApplicationQualification."Qualification Code":=qualificationtitle;
              ApplicationQualification."Specialized Domain Area":=specializationarea;
              ApplicationQualification."Attained Score":=attainedscore;
              ApplicationQualification."Graduation Year":=graduationyear;
              ApplicationQualification."Institution/Company":=institutionname;
              ApplicationQualification."From Date":=startdate;
              ApplicationQualification."To Date":=enddate;
              ApplicationQualification.Description:=qualificationtitle;
              IF ApplicationQualification.INSERT(TRUE) THEN BEGIN
                status:='success*Details were successfully submitted';
              END ELSE BEGIN
             status:='danger*Details Could not be Submitted';
           END;
        EXIT(status);
    end;

    procedure FnProffessionaBodies(applicantNumber: Text; professionalbody: Text; registrationNumber: Text; MembershipType: Text; RenewalDate: Date; licensingNumber: Text; LicenseRenewalDate: Date) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
    begin
              JobApplicantsQualification.INIT;
              JobApplicantsQualification."Candidate No.":=applicantNumber;
              JobApplicantsQualification."Institution/Company":=professionalbody;
              JobApplicantsQualification."Qualification Category":=JobApplicantsQualification."Qualification Category"::"Proffessional Bodies";
              JobApplicantsQualification."Member Renewal Date":=RenewalDate;
              JobApplicantsQualification."Membership Registration No":=registrationNumber;;
              JobApplicantsQualification."Membership Type":=MembershipType;
              JobApplicantsQualification."Licensing Number":=licensingNumber;
              JobApplicantsQualification."Licensing Renewal Date":=LicenseRenewalDate;
              IF JobApplicantsQualification.INSERT(TRUE) THEN BEGIN
                status:='success*Details were successfully submitted';
              END ELSE BEGIN
             status:='danger*Details Could not be Submitted';

           END;
        EXIT(status);

    end;

    procedure FnUpdateProffessionaBodies(EntryNumber: Integer; applicantNumber: Text; professionalbody: Text; registrationNumber: Text; MembershipType: Text; RenewalDate: Date; licensingNumber: Text; LicenseRenewalDate: Date) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
    begin
             JobApplicantsQualification.RESET;
             JobApplicantsQualification.SETRANGE("Line No.",EntryNumber);
             IF JobApplicantsQualification.FINDSET THEN BEGIN
              JobApplicantsQualification."Candidate No.":=applicantNumber;
              JobApplicantsQualification."Institution/Company":=professionalbody;
              JobApplicantsQualification."Qualification Category":=JobApplicantsQualification."Qualification Category"::"Proffessional Bodies";
              JobApplicantsQualification."Member Renewal Date":=RenewalDate;
              JobApplicantsQualification."Membership Registration No":=registrationNumber;;
              JobApplicantsQualification."Membership Type":=MembershipType;
              JobApplicantsQualification."Licensing Number":=licensingNumber;
              JobApplicantsQualification."Licensing Renewal Date":=LicenseRenewalDate;
              IF JobApplicantsQualification.MODIFY(TRUE) THEN BEGIN
                status:='success*Details were successfully submitted';
              END ELSE BEGIN
             status:='danger*Details Could not be Submitted';
            END;
           END;
        EXIT(status);

    end;

    procedure FnApplicationProffessionaBodies(applicantNumber: Text; JobApplicationNo: Text; professionalbody: Text; registrationNumber: Text; MembershipType: Text; RenewalDate: Date; licensingNumber: Text; LicenseRenewalDate: Date) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
        ApplicationQualification: Record "Application Qualification";
    begin

              ApplicationQualification.INIT;
              ApplicationQualification."Candidate No.":=applicantNumber;
              ApplicationQualification."Application No.":=JobApplicationNo;
              ApplicationQualification."Institution/Company":=professionalbody;
              ApplicationQualification."Qualification Category":=ApplicationQualification."Qualification Category"::"Proffessional Bodies";
              ApplicationQualification."Member Renewal Date":=RenewalDate;
              ApplicationQualification."Membership Registration No":=registrationNumber;;
              ApplicationQualification."Membership Type":=MembershipType;
              ApplicationQualification."Licensing Number":=licensingNumber;
              ApplicationQualification."Licensing Renewal Date":=LicenseRenewalDate;
              IF ApplicationQualification.INSERT(TRUE) THEN BEGIN
                status:='success*Details were successfully submitted';
              END ELSE BEGIN
             status:='danger*Details Could not be Submitted';
           END;
        EXIT(status);

    end;

    procedure FnWorkExperience(applicantNumber: Text; employerName: Text; jobdesignation: Text; employmentstartdate: Date; employmentenddate: Date; termsofservice: Integer; experienceyears: Text; dutiesresponsibilities: Text) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
    begin
              JobApplicantsQualification.INIT;
              JobApplicantsQualification."Candidate No.":=applicantNumber;
              JobApplicantsQualification."Job Description/Designation":=jobdesignation;
              JobApplicantsQualification."Institution/Company":=employerName;
              JobApplicantsQualification."Qualification Category":=JobApplicantsQualification."Qualification Category"::Experience;
              JobApplicantsQualification."From Date":=employmentstartdate;
              JobApplicantsQualification."To Date":=employmentenddate;;
              JobApplicantsQualification."Terms of Service":=termsofservice;
              JobApplicantsQualification."Experience Years":=experienceyears;
              JobApplicantsQualification."Duties and Resposibilities":=dutiesresponsibilities;
              IF JobApplicantsQualification.INSERT(TRUE) THEN BEGIN
                status:='success*Details were successfully submitted';
              END ELSE BEGIN
             status:='danger*Details Could not be Submitted';
           END;
        EXIT(status);

    end;

    procedure FnUpdateWorkExperience(EntryNumber: Integer; applicantNumber: Text; employerName: Text; jobdesignation: Text; employmentstartdate: Date; employmentenddate: Date; termsofservice: Integer; experienceyears: Text; dutiesresponsibilities: Text) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
    begin
             JobApplicantsQualification.RESET;
             JobApplicantsQualification.SETRANGE("Line No.",EntryNumber);
             IF JobApplicantsQualification.FINDSET THEN BEGIN
              JobApplicantsQualification."Candidate No.":=applicantNumber;
              JobApplicantsQualification."Job Description/Designation":=jobdesignation;
              JobApplicantsQualification."Institution/Company":=employerName;
              JobApplicantsQualification."Qualification Category":=JobApplicantsQualification."Qualification Category"::Experience;
              JobApplicantsQualification."From Date":=employmentstartdate;
              JobApplicantsQualification."To Date":=employmentenddate;;
              JobApplicantsQualification."Terms of Service":=termsofservice;
              JobApplicantsQualification."Experience Years":=experienceyears;
              JobApplicantsQualification."Duties and Resposibilities":=dutiesresponsibilities;
              IF JobApplicantsQualification.MODIFY(TRUE) THEN BEGIN
                status:='success*Details were successfully submitted';
              END ELSE BEGIN
             status:='danger*Details Could not be Submitted';
           END;
           END;
        EXIT(status);

    end;

    procedure FnApplicationWorkExperience(applicantNumber: Text; JobApplicationNo: Text; employerName: Text; jobdesignation: Text; employmentstartdate: Date; employmentenddate: Date; termsofservice: Integer; experienceyears: Text; dutiesresponsibilities: Text) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
        ApplicationQualification: Record "Application Qualification";
    begin

              ApplicationQualification.INIT;
              ApplicationQualification."Candidate No.":=applicantNumber;
              ApplicationQualification."Application No.":=JobApplicationNo;
              ApplicationQualification."Job Description/Designation":=jobdesignation;
              ApplicationQualification."Institution/Company":=employerName;
              ApplicationQualification."Qualification Category":=ApplicationQualification."Qualification Category"::Experience;
              ApplicationQualification."From Date":=employmentstartdate;
              ApplicationQualification."To Date":=employmentenddate;;
              ApplicationQualification."Terms of Service":=termsofservice;
              ApplicationQualification."Experience Years":=experienceyears;
              ApplicationQualification."Duties and Resposibilities":=dutiesresponsibilities;
              IF ApplicationQualification.INSERT(TRUE) THEN BEGIN
                status:='success*Details were successfully submitted';
              END ELSE BEGIN
             status:='danger*Details Could not be Submitted';
           END;
        EXIT(status);

    end;

    procedure FnCandidateReferees(appplicantNumber: Text; refereetype: Integer; title: Text; surname: Text; firtsname: Text; otherNames: Text; contactdesignations: Text; emailaddress: Text; phonenumber: Text; relationship: Text; country: Text; periodknown: Integer; institution: Text) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
        Employee_ApplicantReferees: Record "Employee_Applicant Referees";
    begin


              Employee_ApplicantReferees.INIT;
              Employee_ApplicantReferees."No.":=appplicantNumber;
              Employee_ApplicantReferees."Document Type":=Employee_ApplicantReferees."Document Type"::"Job Applicant";
              Employee_ApplicantReferees."Rererence Type":=refereetype;
              Employee_ApplicantReferees.Name:=surname+' '+firtsname+' '+otherNames;
              Employee_ApplicantReferees."Designation/Title":=contactdesignations;
              Employee_ApplicantReferees.Institution:=institution;;
              Employee_ApplicantReferees."Phone No.":=phonenumber;
              Employee_ApplicantReferees."Country/Region Code":=country;
              Employee_ApplicantReferees."E-Mail":=emailaddress;
              Employee_ApplicantReferees.Relationship:=relationship;
              Employee_ApplicantReferees."Years Known":=periodknown;
              IF Employee_ApplicantReferees.INSERT(TRUE) THEN BEGIN
                status:='success*Details were successfully submitted';
              END ELSE BEGIN
             status:='danger*Details Could not be Submitted';
           END;
        EXIT(status);
    end;

    procedure FnApplicationCandidateReferees(appplicantNumber: Text; JobApplicationNo: Text; title: Text; surname: Text; firtsname: Text; otherNames: Text; contactdesignations: Text; emailaddress: Text; phonenumber: Text; periodknown: Text; institution: Text) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
        Employee_ApplicantReferees: Record "Employee_Applicant Referees";
        ApplicationReferees: Record "Application Referees";
    begin
              ApplicationReferees.INIT;
              ApplicationReferees."Candidate No.":=appplicantNumber;
              ApplicationReferees."Application No.":=JobApplicationNo;
              //ApplicationReferees."Rererence Type":=refereetype;
              ApplicationReferees."E-Mail":=emailaddress;
              //ApplicationReferees.Relationship:=relationship;
              ApplicationReferees.Name:=surname+' '+firtsname+' '+otherNames;
              ApplicationReferees."Designation/Title":=contactdesignations;
              ApplicationReferees.Institution:=institution;;
              ApplicationReferees."Phone No.":=phonenumber;
              //ApplicationReferees."Country/Region Code":=country;
              IF ApplicationReferees.INSERT(TRUE) THEN BEGIN
                status:='success*Details were successfully submitted';
              END ELSE BEGIN
             status:='danger*Details Could not be Submitted';
           END;
        EXIT(status);
    end;

    procedure FnJobApplication(ApplicantNumber: Text; VacancyId: Text) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
        JobApplications: Record "Job Applications";
        JobApplicationRequirements: Record "Job Application Requirements";
        Applicant: Record Applicant;
    begin
             Applicant.RESET;
             Applicant.SETRANGE("Candidate No.",ApplicantNumber);

            Applicant.SETRANGE("Profile Completed",TRUE);

             IF Applicant.FINDSET THEN BEGIN
             JobApplications.RESET;
             JobApplications.SETRANGE("Vacancy Id",VacancyId);
             JobApplications.SETRANGE("Candidate No.",ApplicantNumber);
             IF JobApplications.FINDSET THEN BEGIN
             JobApplications."Candidate No.":=ApplicantNumber;
             JobApplications.VALIDATE("Candidate No.");
             JobApplications."Vacancy Id":=VacancyId;
             JobApplications.VALIDATE("Vacancy Id");
             IF JobApplications.MODIFY(TRUE) THEN BEGIN
               FnPrepopulateApplicantProfile(ApplicantNumber,JobApplications."Application No.",VacancyId);
               status:='success*Job Application Process was Successfully Submitted*'+JobApplications."Application No."
               END ELSE BEGIN
              status:='danger*Job Application Process was not successfully';
              END;
              END ELSE BEGIN
             JobApplications.INIT;
             JobApplications."Application No.":='';
             JobApplications."Candidate No.":=ApplicantNumber;
             JobApplications.VALIDATE("Candidate No.");
             JobApplications."Vacancy Id":=VacancyId;
             JobApplications.VALIDATE("Vacancy Id");
             IF JobApplications.INSERT(TRUE) THEN BEGIN
               FnPrepopulateApplicantProfile(ApplicantNumber,JobApplications."Application No.",VacancyId);
               status:='success*Job Application Process was Successfully Submitted*'+JobApplications."Application No.";
               END ELSE BEGIN
              status:='danger*Job Application Process was not successfully';
               END;
          END;
        END ELSE BEGIN
        status:='profileincomplete*Candidate profile was not successfully completed';
        END;
    end;

    procedure FnPrepopulateApplicantProfile(CandindateNo: Code[50]; ApplicationNo: Code[50]; VacancyId: Code[50]) status: Text
    var
        Applicant: Record Applicant;
        JobApplicantsQualification: Record "Job Applicants Qualification";
        Employee_ApplicantReferees: Record "Employee_Applicant Referees";
        Applicant_EmployeeHobby: Record "Applicant_Employee Hobby";
        ApplicationQualification: Record "Application Qualification";
        ApplicationReferees: Record "Application Referees";
        ApplicationReferees1: Record "Application Referees";
        RecruitmentReqRequirement: Record "Recruitment Req Requirement";
        JobApplicationRequirements: Record "Job Application Requirements";
        JobApplicationRequirements1: Record "Job Application Requirements";
        VacancyDeclaration: Record "Vacancy Declaration";
        ApplicationDeclaration: Record "Application Declaration";
        ApplicationDeclaration1: Record "Application Declaration";
    begin
        JobApplicantsQualification.RESET;
        JobApplicantsQualification.SETRANGE("Candidate No.",CandindateNo);
        IF JobApplicantsQualification.FINDSET THEN BEGIN
          ApplicationQualification1.RESET;
          ApplicationQualification1.SETRANGE("Application No.",ApplicationNo);
          ApplicationQualification1.SETRANGE("Candidate No.",CandindateNo);
          IF NOT ApplicationQualification1.FINDSET THEN BEGIN
          REPEAT
          ApplicationQualification.INIT;
          ApplicationQualification."Line No.":=JobApplicantsQualification."Line No.";
          ApplicationQualification."Application No.":=ApplicationNo;
          ApplicationQualification."Candidate No.":=CandindateNo;
          ApplicationQualification."Qualification Code":=JobApplicantsQualification."Qualification Code";
          ApplicationQualification."Qualification Category":=JobApplicantsQualification."Qualification Category";
          ApplicationQualification."From Date":=JobApplicantsQualification."From Date";
          ApplicationQualification."To Date":=JobApplicantsQualification."To Date";
          ApplicationQualification.Type:=JobApplicantsQualification.Type;
          ApplicationQualification."Job Description/Designation":=JobApplicantsQualification."Job Description/Designation";
          ApplicationQualification.Description:=JobApplicantsQualification.Description;
          ApplicationQualification."Institution/Company":=JobApplicantsQualification."Institution/Company";
          ApplicationQualification."Course Grade":=JobApplicantsQualification."Course Grade";
          ApplicationQualification."Applicant Status":=JobApplicantsQualification."Job Applicant Status";
          ApplicationQualification."Expiration Date":=JobApplicantsQualification."Expiration Date";
          ApplicationQualification.Specialization:=JobApplicantsQualification."Specialized Domain Area";
          ApplicationQualification."Specialized Domain Area":=JobApplicantsQualification."Specialized Domain Area";
          ApplicationQualification."Education Level":=JobApplicantsQualification."Education Level";
          ApplicationQualification.Country:=JobApplicantsQualification.Country;
          ApplicationQualification."Attained Score":=JobApplicantsQualification."Attained Score";
          ApplicationQualification."Graduation Year":=JobApplicantsQualification."Graduation Year";
          ApplicationQualification."Membership Registration No":=JobApplicantsQualification."Membership Registration No";
          ApplicationQualification."Membership Type":=JobApplicantsQualification."Membership Type";
          ApplicationQualification."Member Renewal Date":=JobApplicantsQualification."Member Renewal Date";
          ApplicationQualification."Licensing Number":=JobApplicantsQualification."Licensing Number";
          ApplicationQualification."Licensing Renewal Date":=JobApplicantsQualification."Licensing Renewal Date";
          ApplicationQualification."Terms of Service":=JobApplicantsQualification."Terms of Service";
          ApplicationQualification."Experience Years":=JobApplicantsQualification."Experience Years";
          ApplicationQualification."Duties and Resposibilities":=JobApplicantsQualification."Duties and Resposibilities";
          IF ApplicationQualification.INSERT(TRUE) THEN BEGIN
          status:='success*The Applicant Details was succesffully Populated';
           END ELSE BEGIN
           status:='danger*The Applicant Details wcould not be Populated';
           END;
          UNTIL JobApplicantsQualification.NEXT=0;
         END ELSE BEGIN
           ApplicationQualification1.RESET;
          ApplicationQualification1.SETRANGE("Candidate No.",CandindateNo);
          ApplicationQualification1.SETRANGE("Application No.",ApplicationNo);
          IF ApplicationQualification1.FINDSET THEN BEGIN
           REPEAT
          ApplicationQualification."Line No.":=JobApplicantsQualification."Line No.";
          ApplicationQualification."Application No.":=ApplicationNo;
          ApplicationQualification."Candidate No.":=CandindateNo;
          ApplicationQualification."Qualification Code":=JobApplicantsQualification."Qualification Code";
          ApplicationQualification."Qualification Category":=JobApplicantsQualification."Qualification Category";
          ApplicationQualification."From Date":=JobApplicantsQualification."From Date";
          ApplicationQualification."To Date":=JobApplicantsQualification."To Date";
          ApplicationQualification.Type:=JobApplicantsQualification.Type;
          ApplicationQualification.Description:=JobApplicantsQualification.Description;
          ApplicationQualification."Institution/Company":=JobApplicantsQualification."Institution/Company";
          ApplicationQualification."Course Grade":=JobApplicantsQualification."Course Grade";
          ApplicationQualification."Applicant Status":=JobApplicantsQualification."Job Applicant Status";
          ApplicationQualification."Expiration Date":=JobApplicantsQualification."Expiration Date";
          ApplicationQualification.Specialization:=JobApplicantsQualification."Specialized Domain Area";
          ApplicationQualification."Specialized Domain Area":=JobApplicantsQualification."Specialized Domain Area";
          ApplicationQualification."Education Level":=JobApplicantsQualification."Education Level";
          ApplicationQualification.Country:=JobApplicantsQualification.Country;
          ApplicationQualification."Attained Score":=JobApplicantsQualification."Attained Score";
          ApplicationQualification."Graduation Year":=JobApplicantsQualification."Graduation Year";
          ApplicationQualification."Member Renewal Date":=JobApplicantsQualification."Member Renewal Date";
          ApplicationQualification."Licensing Number":=JobApplicantsQualification."Licensing Number";
          ApplicationQualification."Licensing Renewal Date":=JobApplicantsQualification."Licensing Renewal Date";
          ApplicationQualification."Terms of Service":=JobApplicantsQualification."Terms of Service";
          ApplicationQualification."Experience Years":=JobApplicantsQualification."Experience Years";
          ApplicationQualification."Duties and Resposibilities":=JobApplicantsQualification."Duties and Resposibilities";
          IF ApplicationQualification.MODIFY(TRUE) THEN BEGIN
           status:='success*The Applicant Details was succesffully Populated';
           END ELSE BEGIN
           status:='danger*The Applicant Details wcould not be Populated';
           END;
          UNTIL JobApplicantsQualification.NEXT=0;
          END;
         END;
          BEGIN
          RecruitmentReqRequirement.RESET;
          RecruitmentReqRequirement.SETRANGE("Document No.",VacancyId);
          IF RecruitmentReqRequirement.FINDSET THEN BEGIN
            JobApplicationRequirements.RESET;
            JobApplicationRequirements.SETRANGE("Application No.",ApplicationNo);
            JobApplicationRequirements.SETRANGE("Vacancy No.",VacancyId);
            IF NOT JobApplicationRequirements.FINDSET THEN BEGIN
              REPEAT
              JobApplicationRequirements1.INIT;
              JobApplicationRequirements1."Application No.":=ApplicationNo;
              JobApplicationRequirements1."Vacancy No.":=VacancyId;
              JobApplicationRequirements1."Requirement ID":=RecruitmentReqRequirement."Requirement ID";
              JobApplicationRequirements1."Line No.":=RecruitmentReqRequirement."Line No.";
              JobApplicationRequirements1."Requirement ID":=RecruitmentReqRequirement."Requirement ID";
              JobApplicationRequirements1."Qualification Category":=RecruitmentReqRequirement."Qualification Category";
              JobApplicationRequirements1."Qualification Code":=RecruitmentReqRequirement."Qualification Code";
              JobApplicationRequirements1.Description:=RecruitmentReqRequirement.Description;
              JobApplicationRequirements1."Requirement Type":=RecruitmentReqRequirement."Requirement Type";
            IF JobApplicationRequirements1.INSERT(TRUE) THEN BEGIN
             status:='success*The Applicant Details was succesffully Populated';
           END ELSE BEGIN
           status:='danger*The Applicant Details wcould not be Populated';
            END;
          UNTIL JobApplicationRequirements.NEXT=0;
          END;
          END;
          END;
           BEGIN
          VacancyDeclaration.RESET;
          VacancyDeclaration.SETRANGE("Vacancy No.",VacancyId);
          IF VacancyDeclaration.FINDSET THEN BEGIN
             ApplicationDeclaration.RESET;
            ApplicationDeclaration.SETRANGE("Application No.",ApplicationNo);
            IF NOT ApplicationDeclaration.FINDSET THEN BEGIN
              REPEAT
              ApplicationDeclaration1.INIT;
              ApplicationDeclaration1."Application No.":=ApplicationNo;
              ApplicationDeclaration1."Line No.":=ApplicationDeclaration."Line No.";
              ApplicationDeclaration1."Declaration Statement":=ApplicationDeclaration."Declaration Statement";
            IF ApplicationDeclaration1.INSERT(TRUE) THEN BEGIN
             status:='success*The Applicant Declaration Details was succesffully Populated';
           END ELSE BEGIN
           status:='danger*The Applicant Declaration Details wcould not be Populated';
            END;
          UNTIL ApplicationDeclaration.NEXT=0;
          END;
          END;
          END;
          BEGIN
          Employee_ApplicantReferees.RESET;
          Employee_ApplicantReferees.SETRANGE("No.",CandindateNo);
          IF Employee_ApplicantReferees.FINDSET THEN BEGIN
            ApplicationReferees.RESET;
            ApplicationReferees.SETRANGE("Application No.",ApplicationNo);
            ApplicationReferees.SETRANGE("Candidate No.",ApplicationNo);
            IF NOT ApplicationReferees.FINDSET THEN BEGIN
              REPEAT
              ApplicationReferees1.INIT;
              ApplicationReferees1."Application No.":=ApplicationNo;
              ApplicationReferees1."Candidate No.":=CandindateNo;
              ApplicationReferees1.Relationship:=Employee_ApplicantReferees.Relationship;
              ApplicationReferees1."Line No.":=Employee_ApplicantReferees."Line No.";
              ApplicationReferees1."Rererence Type":=Employee_ApplicantReferees."Rererence Type";
              ApplicationReferees1.Name:=Employee_ApplicantReferees.Name;
              ApplicationReferees1."Designation/Title":=Employee_ApplicantReferees."Designation/Title";
              ApplicationReferees1.Institution:=Employee_ApplicantReferees."Designation/Title";
              ApplicationReferees1.Address:=Employee_ApplicantReferees.Address;
              ApplicationReferees1."Address 2":=Employee_ApplicantReferees."Address 2";
              ApplicationReferees1.City:=Employee_ApplicantReferees.City;
              ApplicationReferees1."Post Code":=Employee_ApplicantReferees."Post Code";
              ApplicationReferees1."Country/Region Code":=Employee_ApplicantReferees."Country/Region Code";
              ApplicationReferees1."Phone No.":=Employee_ApplicantReferees."Phone No.";
              ApplicationReferees1."E-Mail":=Employee_ApplicantReferees."E-Mail";
              ApplicationReferees1."Years Known":=Employee_ApplicantReferees."Years Known";
            IF ApplicationReferees1.INSERT(TRUE) THEN BEGIN
             status:='success*The Applicant Details was succesffully Populated';
           END ELSE BEGIN
           status:='danger*The Applicant Details wcould not be Populated';
            END;
            UNTIL Employee_ApplicantReferees.NEXT=0;
           END ELSE BEGIN
            ApplicationReferees.RESET;
            ApplicationReferees.SETRANGE("Application No.",ApplicationNo);
            ApplicationReferees.SETRANGE("Candidate No.",ApplicationNo);
            IF ApplicationReferees.FINDSET THEN BEGIN
              REPEAT
              ApplicationReferees1.INIT;
              ApplicationReferees1."Application No.":=ApplicationNo;
              ApplicationReferees1."Candidate No.":=CandindateNo;
              ApplicationReferees1."Line No.":=Employee_ApplicantReferees."Line No.";
              ApplicationReferees1."Rererence Type":=Employee_ApplicantReferees."Rererence Type";
              ApplicationReferees1.Name:=Employee_ApplicantReferees.Name;
              ApplicationReferees1."Designation/Title":=Employee_ApplicantReferees."Designation/Title";
              ApplicationReferees1.Institution:=Employee_ApplicantReferees."Designation/Title";
              ApplicationReferees1.Address:=Employee_ApplicantReferees.Address;
              ApplicationReferees1."Address 2":=Employee_ApplicantReferees."Address 2";
              ApplicationReferees1.City:=Employee_ApplicantReferees.City;
              ApplicationReferees1."Post Code":=Employee_ApplicantReferees."Post Code";
              ApplicationReferees1."Country/Region Code":=Employee_ApplicantReferees."Country/Region Code";
              ApplicationReferees1."Phone No.":=Employee_ApplicantReferees."Phone No.";
              ApplicationReferees1."E-Mail":=Employee_ApplicantReferees."E-Mail";
              ApplicationReferees1."Years Known":=Employee_ApplicantReferees."Years Known";
            IF ApplicationReferees1.MODIFY(TRUE) THEN BEGIN
             status:='success*The Applicant Details was succesffully Populated';
           END ELSE BEGIN
           status:='danger*The Applicant Details wcould not be Populated';
            END;
            UNTIL Employee_ApplicantReferees.NEXT=0;
         END;
         END;
         END;
         END;
         END;
    end;

    procedure FnSubmitApplication(ApplicantNumber: Code[100]; JobAppplicationNumber: Code[100]) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
        JobApplications: Record "Job Applications";
    begin
          JobApplications.RESET;
          JobApplications.SETRANGE("Application No.",JobAppplicationNumber);
          JobApplications.SETRANGE("Candidate No.",ApplicantNumber);
        IF JobApplications.FINDSET THEN BEGIN
          FileDirectory :=  'C:\DOCS\';
          FileName := 'JobApplication_'+JobAppplicationNumber+'.pdf';
           REPORT.SAVEASPDF(69608,FileDirectory+FileName,JobApplications);
           smtpmailsetupScenario.GetDefaultEmailAccount(SMTPMailSetup);
           Email2:= SMTPMailSetup."Email Address";
           Body:='JOB VACANCY APPLICATION';
           SMTP.Create(JobApplications."E-Mail", 'JOB VACANCY APPLICATION', 'Dear '+JobApplications."First Name"+',<BR><BR>'+
          'We are pleased to inform you that your application for the post'+' '+JobApplications."Job Title/Designation"+ ' has been Received Successfully <b>'+'</b><BR>'+
          'Use the following link to acess the E-Recruitment Portl.'+' '+'<b><a href="http://careers.kemri.org">E-Recruitment Portal</a></b><BR>'
          +'<BR>', TRUE);
            EmailHelper.AddFileAttachment(SMTP, FileDirectory+FileName, FileName);
            SMTP.AppendToBody('<BR><BR>Kind Regards,'+'<BR><BR>Human Resource <BR><BR>[THIS IS AN AUTOMATED MESSAGE - PLEASE DO NOT REPLY DIRECTLY TO THIS EMAIL]<BR>');
            if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                Error(GetLastErrorText());
           status:='success*The Job Application has been Received Successfully';
           END ELSE BEGIN
          status:='danger*The Job Application was not sent Successfully';
          END;

    end;

    procedure FnSubmitProfileApplication(ApplicantNumber: Code[100]) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
        JobApplications: Record "Job Applications";
        Applicant: Record Applicant;
    begin
          Applicant.RESET;
          Applicant.SETRANGE("Candidate No.",ApplicantNumber);
        IF Applicant.FINDSET THEN BEGIN
         Applicant."Profile Completed":=TRUE;
          Applicant.MODIFY(TRUE);
          FileDirectory :=  'C:\DOCS\';
          FileName := 'CandidateCV'+ApplicantNumber+'.pdf';
           REPORT.SAVEASPDF(69604,FileDirectory+FileName,Applicant);
           smtpmailsetupScenario.GetDefaultEmailAccount(SMTPMailSetup);
           Email2:= SMTPMailSetup."Email Address";
           Body:='CANDIDATE RESUME';
           SMTP.Create(Applicant."E-Mail", 'CANDIDATE RESUME', 'Dear '+Applicant."First Name"+',<BR><BR>'+
          'We are pleased to inform you that your profile has been received Successfully <b>'+'</b><BR>'+
          'Use the following link to acess the E-Recruitment Portl.'+' '+'<b><a href="http://careers.kemri.org">E-Recruitment Portal</a></b><BR>'
          +'<BR>', TRUE);
            EmailHelper.AddFileAttachment(SMTP, FileDirectory+FileName, FileName);
            SMTP.AppendToBody('<BR><BR>Kind Regards,'+'<BR><BR>Human Resource <BR><BR>[THIS IS AN AUTOMATED MESSAGE - PLEASE DO NOT REPLY DIRECTLY TO THIS EMAIL]<BR>');
            if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                Error(GetLastErrorText());
           status:='success*The Candidate Profile has been Received Successfully';
           END ELSE BEGIN
          status:='danger*The Candidate Profile has been Received Successfully';
          END;

    end;

    procedure FnChangeCandidatePassword(emailaddress: Text; currentPassword: Text; newPassword: Text; confirmNewPassword: Text) status: Text
    var
        DynasoftPortalUser: Record "Dynasoft Portal User";
    begin

        DynasoftPortalUser.RESET;
        DynasoftPortalUser.SETRANGE("Authentication Email",emailaddress);
        IF DynasoftPortalUser.FINDSET THEN BEGIN
          IF DynasoftPortalUser."Password Value" = currentPassword THEN BEGIN
            IF newPassword = confirmNewPassword THEN BEGIN
              DynasoftPortalUser."Password Value":= newPassword;
              DynasoftPortalUser."Change Password":=TRUE;
              DynasoftPortalUser."Last Modified Date":=TODAY;
             IF DynasoftPortalUser.MODIFY(TRUE) THEN  BEGIN
               status:='success*Your password was successfully changed';
               END ELSE BEGIN
                 status:='danger*Your password could not be reset';
                 END;
              END ELSE BEGIN
                status:='passwordmismatch*New password and Confirmed new password do not match';
                END;
            END ELSE BEGIN
              status:='worngcurrentpassword*Wrong current password.Kindly Ensure that the Current Password is Correct';
              END;
          END ELSE BEGIN
            status:='novendorfound*The specified Email Address does not exist';
            END;
    end;

    procedure SendAccountActivationLink(emailaddress: Text) status: Text
    var
        DynasoftPortalUser: Record "Dynasoft Portal User";
        SMTPMailSetup: Record "Email Account" temporary;
        smtpmailsetupScenario: Codeunit "Email Scenario";
        Email2: Text;
        Body: Text;
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        Contact: Record Contact;
    begin
        Contact.RESET;
        Contact.SETRANGE("E-Mail",emailaddress);
        IF Contact.FINDSET THEN BEGIN
             smtpmailsetupScenario.GetDefaultEmailAccount(SMTPMailSetup);
             Email2:= SMTPMailSetup."Email Address";
             Body:='CANDIDATE ACCOUNT ACTIVATION';
             SMTP.Create(emailaddress, 'CANDIDATE ACCOUNT ACTIVATION', 'Dear '+Contact.Name+',<BR><BR>'+
            'Your Account Creation Request has been successfully Received with Email Address<b>'+' '+FORMAT(Contact."E-Mail")+' '+'</b> .Kindly Click on the Link Below to activate your Account<BR>'+
            'Click on the Link to Activate your Account'+' '+'<b><a href="http://192.168.1.181:8090/Home/Register">Click here to activate your Account</a></b><BR>'
            +'<BR>'
            +'On Activation of the Account, You will Receive Login Credentials'+' <b>', TRUE);
            EmailHelper.AddRecipients(SMTP, Enum::"Email Recipient Type"::Bcc, Email2);
            SMTP.AppendToBody('<BR><BR>Kind Regards,'+'<BR><BR>Human Resource <BR><BR>[THIS IS AN AUTOMATED MESSAGE - PLEASE DO NOT REPLY DIRECTLY TO THIS EMAIL]<BR>');
            if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                Error(GetLastErrorText());
            MESSAGE('Notification successfully sent to %1',Contact."E-Mail");
        END;
    end;

    procedure FnCreateApplicantAccountRequest(emailaddress: Text; idNumber: Text) status: Text
    var
        PortalUSer: Record "Dynasoft Portal User";
        RandomDigit: Text[50];
        entryno: Integer;
        ApplicantProfile: Record Applicant;
        HumanResourcesSetup: Record "Human Resources Setup";
        Contact: Record Contact;
        NoSeriesMgt: Codeunit "No. Series";
    begin
         Contact.RESET;
         Contact.SETRANGE("E-Mail",emailaddress);
         Contact.SETRANGE(Type, Contact.Type::Person);
         Contact.SETRANGE(RecordType, Contact.RecordType::recruitment);
          Contact.SETRANGE("ID Number", idNumber);
         IF Contact.FINDSET THEN BEGIN
         HumanResourcesSetup.GET;
        ApplicantProfile.RESET;
        ApplicantProfile.SETRANGE("E-Mail",emailaddress);
        IF NOT ApplicantProfile.FINDSET THEN BEGIN
         ApplicantProfile.INIT;
        ApplicantProfile."Candidate No.":=NoSeriesMgt.GetNextNo(HumanResourcesSetup."Candidate No.", TODAY);
         ApplicantProfile."Full Names":=Contact.Name;
         ApplicantProfile."E-Mail":=Contact."E-Mail";
         ApplicantProfile."Phone No.":=Contact."Phone No.";
         IF ApplicantProfile.INSERT(TRUE) THEN BEGIN
        // Update Dynasoft Portal user;
        PortalUSer.RESET;
        PortalUSer.SETRANGE("Authentication Email",emailaddress);
        PortalUSer.SETRANGE("Record Type", PortalUSer."Record Type"::"Job Applicant");
        IF NOT PortalUSer.FINDSET THEN BEGIN
          PortalUSer.INIT;
          PortalUSer."User Name":=Contact.Name;
          PortalUSer."Full Name":=Contact.Name;
          PortalUSer."Authentication Email":=Contact."E-Mail";
          PortalUSer."Mobile Phone No.":=Contact."Phone No.";
          PortalUSer.State:=PortalUSer.State::Enabled;
          PortalUSer."Record Type":=PortalUSer."Record Type"::"Job Applicant";
          PortalUSer."Record ID":=ApplicantProfile."Candidate No.";
          RandomDigit := CREATEGUID;
          RandomDigit := DELCHR(RandomDigit,'=','{}-01');
          RandomDigit := COPYSTR(RandomDigit,1,8);
          PortalUSer."Password Value":=RandomDigit;
          PortalUSer."Last Modified Date":=TODAY;
          IF PortalUSer.INSERT(TRUE) THEN BEGIN;
          END;
          END;
          END;
          END;
          END;
    end;

    procedure FnSendEmaiNotificationOnApplicantRegRequest(ApplicantRequest: Record Contact)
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
        RequesterName: Text[100];
        RequesterEmail: Text[100];
        emailhdr: Text[100];
        CompanyDetails: Text[250];
        SupplierDetails: Text[250];
        SenderMessage: Text[250];
        HRSetupNew: Record "Human Resources Setup";
    begin

        CompInfo.GET;
        HRSetup.GET;
        HRSetupNew.GET;
        RequesterEmail:=ApplicantRequest."E-Mail";
        RequesterName:=ApplicantRequest.Name;
        Counter:=Counter+1;
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";

        IF HRSetupNew."HR E-mail Address" = ''  THEN
          ERROR('Please Contact the IT Admin to specify the HR Manager E-mail address under Human Resource Setup page!!');
          CustEmail:=HRSetupNew."HR E-mail Address";
        CompanyDetails:='HR Officer,'+'<BR></BR>'+CompInfo.Name+'<BR></BR>'+CompInfo.Address+'<BR></BR>'+CompInfo."Address 2"+'<BR></BR>'+CompInfo.City;
        SenderMessage:='<BR>This is to notify you that there has been a request for Registration via e-Recruitment for your action</BR>';
        SupplierDetails:='Request Reference No:'+ApplicantRequest."No."+'<BR></BR>'+'Company Name:'+ApplicantRequest.Name+'<BR></BR>'+
        'Tax Registration (PIN) No:'+ApplicantRequest."VAT Registration No."+'<BR></BR>'+'Primary Email:'+ApplicantRequest."E-Mail"+'<BR></BR>'+
        'Mobile Phone No:'+ApplicantRequest."Phone No."+'<BR></BR>';
        IF CustEmail='' THEN
         EXIT;

        //MESSAGE:='This is to notify you that there has been a request for Registration ' +  SupplierRequest."No." + ' From Supplier'+ SupplierRequest.Name;
        emailhdr:='Applicant e-Registration Request Reference No:'+ApplicantRequest."No.";

        cu400.Create(CustEmail, emailhdr, 'HR Officer,'+'<BR></BR>'+SenderMessage+SupplierDetails, TRUE);

        EmailHelper.AddRecipients(cu400, Enum::"Email Recipient Type"::Cc, RequesterEmail);

        cu400.AppendToBody(CompanyDetails);


        if not cu400Email.Send(cu400, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
        SendingDate:=TODAY;
        SendingTime:=TIME;

         SLEEP(1000);
         Window.CLOSE;
    end;

    procedure FnSendEmaiNotificationOnApplicantRegRequestAcknowledge(ApplicantRequest: Record Contact)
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
        HRSetupNew: Record "Human Resources Setup";
    begin
        CompInfo.GET;
        HRSetup.GET;
        HRSetupNew.GET;
        RequesterEmail:=ApplicantRequest."E-Mail";
        RequesterName:=ApplicantRequest.Name;
        Counter:=Counter+1;
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";
        IF HRSetupNew."HR E-mail Address" = '' THEN
        ERROR('Please Contact the IT Admin to specify the HR Manager E-mail address under Human Resource Setup page!!');
        CustEmail:=HRSetupNew."HR E-mail Address";
        CompanyDetails:='Dear,'+ ' '+ ApplicantRequest.Name;
        SenderMessage:='<BR>Thank you for using our e-Recruitment Portal provided for easy access to our online HR services.'+ ' ' +
        'This email is to acknowledge that your request for registration, done on:' + ' '+FORMAT(ApplicantRequest."Last Date Modified")+ ' '+
        'has been received:'+'<BR></BR><BR></BR>';
        SupplierDetails:='<b>Request Reference No:</b>'+ ' '+ ApplicantRequest."No."+'<BR></BR>'+'<b>Full Names:</b>'+ '' +ApplicantRequest.Name+'<BR></BR>'+
        '<b>Primary Email Address</b>:'+ ' ' +ApplicantRequest."E-Mail"+'<BR></BR>'+
        '<b>Mobile Phone No:</b>'+ ' ' + ApplicantRequest."Phone No."+'<BR></BR><BR></BR>'+ ' ' + 'Human Resource DEPT';
        IF CustEmail='' THEN
         EXIT;
        emailhdr:='e-Recruitment Acknowledgment (Reference No:'+ApplicantRequest."No."+')';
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

    procedure FnSendEmaiNotificationOnApplicantAccountActivation(ApplicantRequest: Record Contact)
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
        HRSetupNew: Record "Human Resources Setup";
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
        CompInfo.GET;
        HRSetup.GET;
        HRSetupNew.GET;
        RequesterEmail:=ApplicantRequest."E-Mail";
        RequesterName:=ApplicantRequest.Name;
        Counter:=Counter+1;
        PortalUser.RESET;
        PortalUser.SETRANGE("Authentication Email",ApplicantRequest."E-Mail");
        IF PortalUser.FINDSET THEN
          Password:=PortalUser."Password Value";
        IF HRSetup."E-Mail"='' THEN
          ERROR('Please Contact the IT Admin to specify the E-mail address under Company Information Setup page!!');
        SenderAddress:=HRSetup."E-Mail";
        IF HRSetupNew."HR E-mail Address" = '' THEN
          ERROR('Please Contact the IT Admin to specify the HR Manager E-mail address under Human Resource Setup page!!');
          CustEmail:=HRSetupNew."HR E-mail Address";
        CompanyDetails:='Dear,'+' '+ApplicantRequest.Name;
        SenderMessage:='<BR>Please note that your account has been created with the following login details:</BR><BR>';
        /*
        SupplierDetails:='<BR><b>Registration Request Reference No:</b>'+ApplicantRequest."No."+'</BR>'+'<BR><b> Name:</>'+ApplicantRequest.Name+'</BR>'+
        '<BR><b>Mobile Phone No:<b>'+ApplicantRequest."Phone No."+'</BR>';
        */
        //LoginDetails:='We have also created your portal access account with the following login credentials:'+'<BR></BR>'+
        LoginDetails:='<b>UserName:</b>'+ ' '+ApplicantRequest."E-Mail"+'<BR></BR>'+'<b>Password:</b>'+' '+Password+'<BR>';
        ActivationDetails:='<BR>Once you access our portal, you shall be able to complete your application with the following listed Confidential sections of information:</BR>'+
        '<BR> ┼ Personal Information'+
        '<BR> ┼ Communication/contact details'+
        '<BR> ┼ Academic Qualifications'+
        '<BR> ┼ Proffesional Qualifications'+
        '<BR> ┼ Hobbies'+
        '<BR> ┼ Employment History'+
        '<BR> ┼ Refferees'+
        '<BR> ┼ Document Attachments'+ '<BR></BR>'+
        '<BR> <b><a href="#">E-Recruitment Portal Link</a></b></BR>';
        IF CustEmail='' THEN
         EXIT;
        emailhdr:='e-Recruitment Account Activation (Applicant Account No:'+ApplicantRequest."No."+')';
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

    procedure FnDeleteAacademicDetails(EntryNumber: Integer; CandidateNumber: Code[100]) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
    begin

          JobApplicantsQualification.RESET;
          JobApplicantsQualification.SETRANGE("Candidate No.",CandidateNumber);
          JobApplicantsQualification.SETRANGE("Line No.",EntryNumber);
        IF JobApplicantsQualification.FINDSET THEN BEGIN
          IF JobApplicantsQualification.DELETE(TRUE) THEN BEGIN
             status:='success*Your Academic Details was successfully Deleted';
            END ELSE BEGIN
            status:='danger*Your Academic Details was not successfully Deleted';
          END;
          END;

    end;

    procedure FnDeleteJobAcademicDetails(EntryNumber: Integer; CandidateNumber: Code[100]) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
        ApplicationQualification: Record "Application Qualification";
    begin
          ApplicationQualification.RESET;
          ApplicationQualification.SETRANGE("Candidate No.",CandidateNumber);
          ApplicationQualification.SETRANGE("Line No.",EntryNumber);
        IF ApplicationQualification.FINDSET THEN BEGIN
          IF ApplicationQualification.DELETE(TRUE) THEN BEGIN
             status:='success*Your Academic Details was successfully Deleted';
            END ELSE BEGIN
            status:='danger*Your Academic Details was not successfully Deleted';
          END;
          END;

    end;

    procedure FnDeleteProffessionalQualificationDetails(EntryNumber: Integer; CandidateNumber: Code[100]) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
    begin

          JobApplicantsQualification.RESET;
          JobApplicantsQualification.SETRANGE("Candidate No.",CandidateNumber);
          JobApplicantsQualification.SETRANGE("Line No.",EntryNumber);
        IF JobApplicantsQualification.FINDSET THEN BEGIN
          IF JobApplicantsQualification.DELETE(TRUE) THEN BEGIN
             status:='success*Your Proffesional Details was successfully Deleted';
            END ELSE BEGIN
            status:='danger*Your Proffesional Details was not successfully Deleted';
          END;
          END;

    end;

    procedure FnDeleteProffessionalQualificationBodiesDetails(EntryNumber: Integer; CandidateNumber: Code[100]) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
    begin

          JobApplicantsQualification.RESET;
          JobApplicantsQualification.SETRANGE("Candidate No.",CandidateNumber);
          JobApplicantsQualification.SETRANGE("Line No.",EntryNumber);
        IF JobApplicantsQualification.FINDSET THEN BEGIN
          IF JobApplicantsQualification.DELETE(TRUE) THEN BEGIN
             status:='success*Your Proffesional Bodies Details was successfully Deleted';
            END ELSE BEGIN
            status:='danger*Your Proffesional Bodies Details was not successfully Deleted';
          END;
          END;

    end;

    procedure FnDeleteWorkExperienceDetails(EntryNumber: Integer; CandidateNumber: Code[100]) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
    begin

          JobApplicantsQualification.RESET;
          JobApplicantsQualification.SETRANGE("Candidate No.",CandidateNumber);
          JobApplicantsQualification.SETRANGE("Line No.",EntryNumber);
        IF JobApplicantsQualification.FINDSET THEN BEGIN
          IF JobApplicantsQualification.DELETE(TRUE) THEN BEGIN
             status:='success*Your Academic Details was successfully Deleted';
            END ELSE BEGIN
            status:='danger*Your Academic Details was not successfully Deleted';
          END;
          END;

    end;

    procedure FnDeleteRefereeDetails(EntryNumber: Integer; CandidateNumber: Code[100]) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
        EmployeeApplicantReferees: Record "Employee_Applicant Referees";
    begin

          EmployeeApplicantReferees.RESET;
          EmployeeApplicantReferees.SETRANGE("No.",CandidateNumber);
          EmployeeApplicantReferees.SETRANGE("Line No.",EntryNumber);
        IF EmployeeApplicantReferees.FINDSET THEN BEGIN
          IF EmployeeApplicantReferees.DELETE(TRUE) THEN BEGIN
             status:='success*Your Referree Details was successfully Deleted';
            END ELSE BEGIN
            status:='danger*Your Referree Details was not successfully Deleted';
          END;
          END;

    end;

    procedure FnDeleteJobProffesionalQualificationDetails(EntryNumber: Integer; CandidateNumber: Code[100]) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
        ApplicationQualification: Record "Application Qualification";
    begin
          ApplicationQualification.RESET;
          ApplicationQualification.SETRANGE("Candidate No.",CandidateNumber);
          ApplicationQualification.SETRANGE("Line No.",EntryNumber);
        IF ApplicationQualification.FINDSET THEN BEGIN
          IF ApplicationQualification.DELETE(TRUE) THEN BEGIN
             status:='success*Your Proffesional Qualifications Details was successfully Deleted';
            END ELSE BEGIN
            status:='danger*Your Proffesional Qualifications Details was not successfully Deleted';
          END;
          END;

    end;

    procedure FnDeleteJobProffesionalBodiesDetails(EntryNumber: Integer; CandidateNumber: Code[100]) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
        ApplicationQualification: Record "Application Qualification";
    begin
          ApplicationQualification.RESET;
          ApplicationQualification.SETRANGE("Candidate No.",CandidateNumber);
          ApplicationQualification.SETRANGE("Line No.",EntryNumber);
        IF ApplicationQualification.FINDSET THEN BEGIN
          IF ApplicationQualification.DELETE(TRUE) THEN BEGIN
             status:='success*Your Proffesional Qualifications Details was successfully Deleted';
            END ELSE BEGIN
            status:='danger*Your Proffesional Qualifications Details was not successfully Deleted';
          END;
          END;

    end;

    procedure FnDeleteJobApplicationRefereeDetails(EntryNumber: Integer; CandidateNumber: Code[100]) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
        EmployeeApplicantReferees: Record "Employee_Applicant Referees";
        ApplicationReferees: Record "Application Referees";
    begin

         ApplicationReferees.RESET;
         ApplicationReferees.SETRANGE("Candidate No.",CandidateNumber);
         ApplicationReferees.SETRANGE("Line No.",EntryNumber);
         //ApplicationReferees.SETRANGE("Application No.",JobApplicationNumber);
        IF ApplicationReferees.FINDSET THEN BEGIN
        IF ApplicationReferees.DELETE(TRUE) THEN BEGIN
           status:='success*Your Referree Details was successfully Deleted';
          END ELSE BEGIN
          status:='danger*Your Referree Details was not successfully Deleted';
        END;
        END;

    end;

    procedure FnCreateCandidateDocumentsLink(applicantNo: Code[50]; ApplicationNo: Code[50]; FileName: Text; FileLink: Text) status: Text
    var
        JobApplications: Record "Job Applications";
        DocumentAttachment: Record "Document Attachment";
        RecordLink: Record "Record Link";
    begin
        // Record Links Attachment on the Applications -Obadiah Korir
        IF RecordLink."Link ID"=0 THEN BEGIN
        RecordLink.URL1:=FileLink;
        RecordLink.Description:=FileName;
        RecordLink.Type:=RecordLink.Type::Link;
        RecordLink.Company:=COMPANYNAME;
        RecordLink."User ID":=USERID;
        RecordLink.Created:=CREATEDATETIME(TODAY,TIME);
        JobApplications.RESET;
        JobApplications."Application No.":=ApplicationNo;
        JobApplications."Candidate No.":=applicantNo;
        IF JobApplications.FIND('=') THEN
        RecordIDNumber:=JobApplications.RECORDID;
        RecordLink."Record ID":=RecordIDNumber;
        IF RecordLink.INSERT(TRUE) THEN BEGIN
          status:='success*Link successfully created';
          END ELSE BEGIN
            status:='error*An error occured during the process of creating link';
            END
        END;
    end;

    procedure fnUpdateCandidateReferees(appplicantNumber: Text; refereetype: Integer; title: Text; surname: Text; firtsname: Text; otherNames: Text; contactdesignations: Text; emailaddress: Text; phonenumber: Text; relationship: Text; country: Text; periodknown: Integer; institution: Text; entryNo: Integer) status: Text
    var
        ApplicantProfile: Record Contact;
        Contact: Record Contact;
        NoSeriesManagement: Codeunit "No. Series";
        MarketingSetup: Record "Marketing Setup";
        JobApplicantsQualification: Record "Job Applicants Qualification";
        Employee_ApplicantReferees: Record "Employee_Applicant Referees";
    begin
        Employee_ApplicantReferees.SETRANGE("No.", appplicantNumber);
        Employee_ApplicantReferees.SETRANGE("Line No.", entryNo);
        IF Employee_ApplicantReferees.FINDSET(TRUE) THEN BEGIN
           Employee_ApplicantReferees."No.":=appplicantNumber;
                  Employee_ApplicantReferees."Document Type":=Employee_ApplicantReferees."Document Type"::"Job Applicant";
                  Employee_ApplicantReferees."Rererence Type":=refereetype;
                  Employee_ApplicantReferees.Name:=surname+' '+firtsname+' '+otherNames;
                  Employee_ApplicantReferees."Designation/Title":=contactdesignations;
                  Employee_ApplicantReferees.Institution:=institution;;
                  Employee_ApplicantReferees."Phone No.":=phonenumber;
                  Employee_ApplicantReferees."Country/Region Code":=country;
                  Employee_ApplicantReferees."E-Mail":=emailaddress;
                  Employee_ApplicantReferees.Relationship:=relationship;
                  Employee_ApplicantReferees."Years Known":=periodknown;
                  IF Employee_ApplicantReferees.MODIFY(TRUE) THEN BEGIN
                    status:='success*Details were successfully submitted';
                  END ELSE BEGIN
                 status:='danger*Details Could not be Submitted';
               END;
          END ELSE BEGIN
            status:='danger*The record could not be found. Kindly contact the IT Administrator-NACOSTI';
             END;
            EXIT(status);
    end;

    procedure fnCreateApplicantFromECitizen(idnumber: Integer; firstname: Text; lastname: Text; middlename: Text; email: Text; phoneNumber: Text; fullllName: Text; gender: Integer; KRAPin: Text) status: Text
    var
        PortalUSer: Record "Dynasoft Portal User";
        RandomDigit: Text[50];
        entryno: Integer;
        ApplicantProfile: Record Applicant;
        HumanResourcesSetup: Record "Human Resources Setup";
        Contact: Record Contact;
        NoSeriesMgt: Codeunit "No. Series";
    begin

        HumanResourcesSetup.GET;
        ApplicantProfile.RESET;
        ApplicantProfile.SETRANGE("E-Mail",email);
        IF NOT ApplicantProfile.FINDSET THEN BEGIN
          ApplicantProfile.INIT;
          ApplicantProfile."Candidate No.":=NoSeriesMgt.GetNextNo(HumanResourcesSetup."Candidate No.", TODAY);
          ApplicantProfile."Full Names":= fullllName;
          ApplicantProfile."E-Mail":= email;
          ApplicantProfile."Phone No.":=phoneNumber;
          ApplicantProfile."ID Number" := idnumber;
          ApplicantProfile."Mobile Phone No." := phoneNumber;
          ApplicantProfile.Gender := gender;
          ApplicantProfile."KRA Pin" := KRAPin;
          IF ApplicantProfile.INSERT(TRUE) THEN BEGIN
            status:='success*Details were successfully submitted*'+ ApplicantProfile."Candidate No.";
          END ELSE BEGIN
            status:='success*Details were successfully submitted';
          END;
        END ELSE BEGIN
          status:='success*Details were successfully submitted*'+ ApplicantProfile."Candidate No.";
        END;


    end;
}
