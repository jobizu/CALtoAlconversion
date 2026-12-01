page 56025 "Applicant onboarding card"
{
    DeleteAllowed = false;
    SourceTable = "Applicant onboarding Table";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Applicant Category"; "Applicant Category")
                {
                }
                field("Applicant Name"; "Applicant Name")
                {
                    NotBlank = true;
                    ShowMandatory = true;
                }
                field(Title; Title)
                {
                    Caption = 'Salutation';
                }
                field(Address; Address)
                {
                }
                field("Address 2"; "Address 2")
                {
                    Caption = 'Address 2(County)';
                    ShowMandatory = true;
                }
                field("Post Code"; "Post Code")
                {
                }
                field(City; City)
                {
                }
                field(Contact; Contact)
                {
                }
                field("Phone No"; "Phone No")
                {
                }
                field("Telex No."; "Telex No.")
                {
                }
                field("E-Mail"; "E-Mail")
                {
                }
                field("ID/Passport No"; "ID/Passport No")
                {
                    ShowMandatory = true;
                }
                field("P.I.N"; "P.I.N")
                {
                    NotBlank = true;
                    ShowMandatory = true;
                }
                field("Company Registration No"; "Company Registration No")
                {
                    NotBlank = true;
                    ShowMandatory = true;
                }
                field("Date Created"; "Date Created")
                {
                }
                field("Time Created"; "Time Created")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Customer Posting Group"; "Customer Posting Group")
                {
                    Caption = 'Customer Posting Group';
                    Visible = false;
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    Visible = false;
                }
                field("VAT Bus. Posting Group"; "VAT Bus. Posting Group")
                {
                    Visible = false;
                }
                field("Customer Type"; "Customer Type")
                {
                    Caption = 'Account Type';
                    Editable = false;
                }
                field(Status; Status)
                {
                    OptionCaption = 'Open,Pending Approval,Approved';
                    Visible = false;
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control16; Outlook)
            {
            }
            systempart(Control17; Notes)
            {
            }
            systempart(Control18; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action29)
            {
                Caption = 'Function';
                separator(Action23)
                {
                    Caption = '       -';
                }
                action("Create Customer Account")
                {
                    Caption = 'Create Customer Account';
                    Promoted = true;
                    Visible = true;
                    Image = Customer;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //IF Status<>Status::Approved THEN
                        //ERROR(Text008);

                        IF CONFIRM(Text009,FALSE)=TRUE THEN BEGIN
                        //IF Created=TRUE THEN
                        //ERROR(Text005);
                        //Use PIN as a mandatory field
                        //TESTFIELD("P.I.N");
                        //IF "P.I.N"<>'' THEN BEGIN
                        //Cust.RESET;
                        //Cust.SETRANGE(Cust."P.I.N","P.I.N");
                        /*IF Cust.FIND('-') THEN BEGIN
                        IF Cust."No." <> "No." THEN
                        ERROR(Text006);
                        END;*/
                        //END;

                        Cust."No.":="No.";
                        Cust.Name:="Applicant Name";
                        Cust.Address:=Address;
                        Cust."Address 2":="Address 2";
                        Cust."Post Code":="Post Code";
                        Cust.City:=City;
                        Cust.County:=City;
                        Cust."Country/Region Code":="Country/Region Code";
                        Cust."Phone No.":="Phone No";
                        Cust."Customer Posting Group":="Customer Posting Group";
                        Cust."Gen. Bus. Posting Group":="Gen. Bus. Posting Group";
                        Cust."VAT Bus. Posting Group":="VAT Bus. Posting Group";
                        Cust."E-Mail":="E-Mail";
                        Cust.Type:=Type;
                        //Cust."Customer Category":=Cust."Customer Category"::"3";
                        Cust."Customer Type":=Cust."Customer Type"::Trade;
                        Cust."Company Reg No":="Company Registration No";
                        Cust."ID. No.":="ID/Passport No";
                        Cust."P.I.N":="P.I.N";
                        Cust.Title:=Title;
                        Cust.INSERT(TRUE);
                        BOSAACC:=Cust."No.";
                        SendNotMail;
                        Cust.RESET;
                        IF Cust.GET(BOSAACC) THEN BEGIN
                        Cust.VALIDATE(Cust.Name);
                        Cust.VALIDATE(Cust."Global Dimension 1 Code");
                        Cust.VALIDATE(Cust."Global Dimension 2 Code");
                        Cust.MODIFY;
                        END;
                        /*
                        //Send Email
                        SMTPMailSet.GET;
                        MESSAGE('%1',"E-Mail");

                        NotificationMAIL.CreateMessage('Dynamics NAV',SMTPMailSet."Email Sender Address","E-Mail",'Applicant Acceptance Notification',
                                        'Copyright Applicant/Billing Account '+ "No." + ' has been created on KECOBO Database'
                                       + ' (Dynamics NAV ERP)',FALSE);
                        NotificationMAIL.Send;
                        */
                        MESSAGE(Text007);
                        Status:=Status::Approved;

                        "Created By":=USERID;
                        Created:=TRUE;
                        "Registration Date":=TODAY;
                        MODIFY;

                        END ;


                        //END;



                        //TESTFIELD("ID. No.");
                        /*
                        IF Created=TRUE THEN
                        ERROR(Text005);

                        IF Status<>Status::Approved THEN
                        ERROR(Text008);

                        IF CONFIRM(Text009,FALSE)=TRUE THEN BEGIN

                        GenSetUp.GET;
                        Scheme.GET;


                        IF "ID. No." <>'' THEN BEGIN
                        Cust.RESET;
                        Cust.SETRANGE(Cust."ID. No.","ID. No.");
                        Cust.SETRANGE(Cust."Vendor Type",Cust."Vendor Type"::"1");
                        IF Cust.FIND('-') THEN BEGIN
                        IF Cust."No." <> "No." THEN
                        ERROR(Text006);
                        END;
                        END;
                        */
                        /*
                        CustMember.RESET;
                        CustMember.SETRANGE(CustMember."No.","Sponsor Code");
                        IF CustMember.FINDFIRST THEN
                        //IF CustMember."member No Prefix"<>'' THEN
                        //Cust."No.":=Scheme."Scheme Prefix"+CustMember."member No Prefix"+INCSTR(CustMember."Member No")
                        //ELSE
                        Cust."No.":='';
                        //!!!!!!!!!!!!!!!Create Member Account!!!!!!!!!!!!!
                        CustMember."Member No":=INCSTR(CustMember."Member No");
                        CustMember.MODIFY;
                        //Cust."Benevolent Fund No.":='';
                        Cust.Name:=UPPERCASE("First Name")+' '+UPPERCASE("Middle Name")+' '+UPPERCASE(Surname);
                        Cust."First Name":=UPPERCASE("First Name");
                        Cust."Last Name":=UPPERCASE("Middle Name");
                        Cust."Middle Name":=UPPERCASE(Surname);
                        Cust.Address:=Address;
                        Cust."Post Code":="Post Code";
                        Cust.City:=City;
                        Cust.County:=City;
                        Cust."Country/Region Code":="Country/Region Code";
                        Cust."Phone No.":="Phone No.";
                        Cust."Global Dimension 1 Code":="Global Dimension 1 Code" ;
                        Cust."Global Dimension 2 Code":="Global Dimension 2 Code";
                        Cust."Vendor Posting Group":="Vendor Posting Group";
                        Cust."Registration Date":=TODAY;//Registration date must be the Day the Application.
                        Cust."Membership Status":=Cust."Membership Status"::"0";
                        Cust."Sponsor Code":="Sponsor Code";
                        Cust."Sponsor Name":="Sponsor Name";
                        Cust."Date of Birth":="Date of Birth";
                        Cust."E-Mail":="E-Mail";
                        Cust."Exempt From Tax Splits":="Exempt From tax Splits";
                        Cust."Shortcut Dimension 3 Code":="P.I.N";
                        Cust."Pensionable Service Start Date":="Employment Date";
                        Cust."Scheme Join Date":="Scheme Join Date";

                        //**

                        Cust."Preferred Bank Account":="Preferred Bank Account";
                        Cust."Bank Branch Code":="Bank Branch Code";

                        //**
                        Cust."ID. No.":="ID. No.";
                        Cust."Marital Status":="Marital Status";
                        Cust."Vendor Type":=Cust."Vendor Type"::"1";
                        Cust.Sex:=Sex;

                        CALCFIELDS(Picture);

                        Cust.Picture:=Picture;
                        Cust.INSERT(TRUE);
                        */

                        //BOSAACC:=Cust."No.";







                        //SendNotMail;




                        /*

                        //!!!!!Insert Next of Kin!!!!!!!!!!
                        NextOfKinApp.RESET;
                        NextOfKinApp.SETRANGE(NextOfKinApp."Vendor No","No.");
                        IF NextOfKinApp.FIND('-') THEN BEGIN
                         REPEAT
                          NextOfKin.INIT;
                          NextOfKin."Vendor No":=BOSAACC;
                          NextOfKin.Name:=NextOfKinApp.Name;
                          NextOfKin.Relationship:=NextOfKinApp.Relationship;
                          NextOfKin.Beneficiary:=NextOfKinApp.Beneficiary;
                          NextOfKin."Date Of Birth":=NextOfKinApp."Date Of Birth";
                          NextOfKin.Address:=NextOfKinApp.Address;
                          NextOfKin."Pin No":=NextOfKinApp."Pin No";
                          NextOfKin.Email:=NextOfKinApp.Email;
                          NextOfKin."ID No":=NextOfKinApp."ID No";
                          NextOfKin.Allocation:=NextOfKinApp.Allocation;
                          NextOfKin.INSERT;
                         UNTIL NextOfKinApp.NEXT = 0;
                        END;
                        */





                        Cust.RESET;
                        IF Cust.GET(BOSAACC) THEN BEGIN
                        Cust.VALIDATE(Cust.Name);
                        Cust.VALIDATE(Cust."Global Dimension 1 Code");
                        Cust.VALIDATE(Cust."Global Dimension 2 Code");
                        Cust.MODIFY;
                        END;


                        //End Updating Advice Buffer
                        /*
                        GenSetUp.GET();
                        SMTPMailSet.GET;
                        Notification.CreateMessage('Dynamics NAV',SMTPMailSet."Email Sender Address","E-Mail",'Member Acceptance Notification',
                                        'Member application '+ "No." + ' has been approved'
                                       + ' (Dynamics NAV ERP)',FALSE);
                        Notification.Send;
                        //Send SMS
                        */
                        //
                        /*
                        Sms:='Your Account No. '+ "No." +' has been opened successfully. CIC PENSION LTD ';
                        SendSms1.SendSms('MEMBAPP',"Phone No.",Sms);

                        MESSAGE(Text007);
                        Status:=Status::Approved;

                        "Created By":=USERID;
                        Created:=TRUE;
                        MODIFY;

                        END ELSE
                        ERROR(Text008);
                        */
                    end;
                }
                action(Action21)
                {
                    RunObject = page "Default Dimensions";
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    RunPageLink = "No." = field("No.");
                    Image = Dimensions;
                }
            }
            group(Action20)
            {
                Caption = 'Print';
                Image = Print;
                action(Action19)
                {
                    Ellipsis = true;
                    Caption = '&Print';
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //DocPrint.PrintPurchHeader(Rec);


                        SETRANGE("No.","No.");
                        REPORT.RUN(58001,TRUE,TRUE,Rec)
                    end;
                }
            }
        }
    }

    var
        Cust: Record Customer;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        Accounts: Record Vendor;
        AcctNo: Code[20];
        Sms: Text;
        Acc: Record Vendor;
        UsersID: Record User;
        BOSAACC: Code[20];
        MembAppl: Record "Applicant onboarding Table";
        InsBbfVisible: Boolean;
        i: Integer;
        PrincipalMemberVisible: Boolean;
        PrincipalVisible: Boolean;
        ClassBCategory: Boolean;
        PictureExists: Boolean;
        UserMgt: Codeunit "User Setup Management";
        NotificationMAIL: Codeunit "Email Message";
        notificationmailEmail: Codeunit Email;
        NotificationE: Codeunit Mail;
        MailBody: Text[250];
        ccEmail: Text[1000];
        toEmail: Text[1000];
        GenSetUp: Record "Imprest Lines1";
        ClearingAcctNo: Code[20];
        AdvrAcctNo: Code[20];
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,JV,"Member Closure","Account Opening",Batches,"Payment Voucher","Petty Cash",Requisition,Loan,Imprest,ImprestSurrender,Interbank;
        DivAcctNo: Code[20];
        NameEditable: Boolean;
        AddressEditable: Boolean;
        GlobalDim1Editable: Boolean;
        GlobalDim2Editable: Boolean;
        CustPostingGroupEdit: Boolean;
        PhoneEditable: Boolean;
        MaritalstatusEditable: Boolean;
        IDNoEditable: Boolean;
        RegistrationDateEdit: Boolean;
        OfficeBranchEditable: Boolean;
        DeptEditable: Boolean;
        SectionEditable: Boolean;
        OccupationEditable: Boolean;
        DesignationEdiatble: Boolean;
        EmployerCodeEditable: Boolean;
        DOBEditable: Boolean;
        EmailEdiatble: Boolean;
        StaffNoEditable: Boolean;
        GenderEditable: Boolean;
        MonthlyContributionEdit: Boolean;
        PostCodeEditable: Boolean;
        CityEditable: Boolean;
        WitnessEditable: Boolean;
        StatusEditable: Boolean;
        BankCodeEditable: Boolean;
        BranchCodeEditable: Boolean;
        BankAccountNoEditable: Boolean;
        VillageResidence: Boolean;
        SignatureExists: Boolean;
        ForceNo: Boolean;
        ContPhone: Boolean;
        ContRelation: Boolean;
        ContOcuppation: Boolean;
        Recruitedby: Boolean;
        PassEditable: Boolean;
        EmployerEditable: Boolean;
        CountryEditable: Boolean;
        SalesEditable: Boolean;
        AccountCategory: Boolean;
        CustMember: Record Customer;
        "BenvNo.": Code[10];
        BankAEditable: Boolean;
        MemEditable: Boolean;
        BenvEditable: Boolean;
        BankNEditable: Boolean;
        InserFEditable: Boolean;
        FosAEditable: Boolean;
        InsertBenV: Boolean;
        IdentityEditable: Boolean;
        RecriutedEditable: Boolean;
        ActivicodeEditable: Boolean;
        FosaAccountEditable: Boolean;
        CustPostEditable: Boolean;
        InsertBenvVisisble: Boolean;
        iEntryNo: Integer;
        Vendor: Record Vendor;
        UserSetup: Record "User Setup";
        SMTPMailSet: Record "Email Account" temporary;
        smtpmailsetScenario: Codeunit "Email Scenario";
        SposnorCode: Record Customer;
        Scheme: Record "Company Information";
        text001: Label 'Status must be open';
        text002: Label 'Kindly specify the next of kin';
        text003: Label 'You must specify Signatories for this type of membership';
        Text004: Label 'You MUST specify the next of kin Benevolent';
        Text005: Label 'This Application has been created';
        Text006: Label 'This Apllicant PIN No. Already Exists on the Customer Database';
        Text007: Label 'This Account Has Been created Successfully';
        Text008: Label 'This Document is  Not approved.Contact System Administrator';
        Text009: Label 'Are you sure you want to CreateCustomer/Billing Account?';
        Text0010: Label 'All Members are created  must have a FOSA Account.Please Check General Setup.';
        Text0011: Label 'Does this member have a Benevolent Fund Application?';
        Text0012: Label 'Traansaction Type Must a value in Application -%1, It cannot be empty';
        Text0013: Label 'Member contributions must have values';
        Text0014: Label 'There are still some pending Applications. Please utilise them first';
        Text0015: Label 'This information is not needed for this Membership application category- %1';
        Text0016: Label 'This category is eligible for BBF enrollment';
        Text0017: Label 'Insurance Contributions Must have a value in application No. -%1.It cannot be null.';
        Text0018: Label 'Deposit Contributions Must have a value.It cannot be null';
        Text0019: Label 'Either Benevolent Fund or Entrance fee must have a value in application No. -%1';
        Text0020: Label 'Deposit Contributions Must have a value in application No. -%1.It cannot be null.';

    procedure UpdateControls()
    begin
        /*
        IF Status=Status::Approved THEN BEGIN

             NameEditable:=FALSE;
             AddressEditable:=FALSE;
             GlobalDim1Editable:=FALSE;
             GlobalDim2Editable:=FALSE;
             CustPostingGroupEdit:=FALSE;
             PhoneEditable:=FALSE;
             MaritalstatusEditable:=FALSE;
             IDNoEditable:=FALSE;
             PhoneEditable:=FALSE;
             RegistrationDateEdit:=FALSE;
             OfficeBranchEditable:=FALSE;
             DeptEditable:=FALSE;
             SectionEditable:=FALSE;
             OccupationEditable:=FALSE;
             DesignationEdiatble:=FALSE;
             EmployerCodeEditable:=FALSE;
             DOBEditable:=FALSE;
             EmailEdiatble:=FALSE;
             StaffNoEditable:=FALSE;
             GenderEditable:=FALSE;
             MonthlyContributionEdit:=FALSE;
             PostCodeEditable:=FALSE;
             CityEditable:=FALSE;
             WitnessEditable:=FALSE;
             BankCodeEditable:=FALSE;
             BranchCodeEditable:=FALSE;
             BankAccountNoEditable:=FALSE;
             VillageResidence:=FALSE;
             ForceNo:=FALSE;
             ContPhone:=FALSE;
             ContRelation:=FALSE;
             ContOcuppation:=FALSE;
             Recruitedby:=FALSE;
             PassEditable:=FALSE;
             EmployerEditable:=FALSE;
             CountryEditable:=FALSE;
             SalesEditable:=FALSE;
             AccountCategory:=FALSE;
             BankAEditable:=FALSE;
             MemEditable:=FALSE;
             BenvEditable:=FALSE;
             BankNEditable:=FALSE;
             InsertBenV:=FALSE;
             IdentityEditable:=FALSE;
             RecriutedEditable:=FALSE;
             ActivicodeEditable:=FALSE;
             FosaAccountEditable:=FALSE;
             CustPostEditable:=FALSE;
             PrincipalMemberVisible:=FALSE;
             PrincipalVisible:=FALSE;
             ClassBCategory:=FALSE;


             END;

             IF Status=Status::Open THEN BEGIN
             NameEditable:=TRUE;
             //PrincipalMemberVisible:=TRUE;
             //PrincipalVisible:=TRUE;
             //ClassBCategory:=TRUE;
             AddressEditable:=TRUE;
             GlobalDim1Editable:=FALSE;
             GlobalDim2Editable:=TRUE;
             CustPostingGroupEdit:=FALSE;
             PhoneEditable:=TRUE;
             MaritalstatusEditable:=TRUE;
             IDNoEditable:=TRUE;
             PhoneEditable:=TRUE;
             RegistrationDateEdit:=TRUE;
             OfficeBranchEditable:=TRUE;
             DeptEditable:=TRUE;
             SectionEditable:=TRUE;
             OccupationEditable:=TRUE;
             DesignationEdiatble:=TRUE;
             EmployerCodeEditable:=TRUE;
             DOBEditable:=TRUE;
             EmailEdiatble:=TRUE;
             StaffNoEditable:=TRUE;
             GenderEditable:=TRUE;
             MonthlyContributionEdit:=TRUE;
             PostCodeEditable:=TRUE;
             CityEditable:=FALSE;
             WitnessEditable:=TRUE;
             BankCodeEditable:=TRUE;
             BranchCodeEditable:=TRUE;
             BankAccountNoEditable:=TRUE;
             VillageResidence:=TRUE;
             ForceNo:=TRUE;
             ContPhone:=TRUE;
             ContRelation:=TRUE;
             ContOcuppation:=TRUE;
             Recruitedby:=TRUE;
             PassEditable:=TRUE;
             EmployerEditable:=TRUE;
             CountryEditable:=TRUE;
             SalesEditable:=TRUE;
             AccountCategory:=TRUE;
             BankAEditable:=TRUE;
             MemEditable:=TRUE;
             BenvEditable:=TRUE;
             BankNEditable:=TRUE;
             InsertBenV:=TRUE;
             IdentityEditable:=TRUE;
             RecriutedEditable:=TRUE;
             ActivicodeEditable:=TRUE;
             FosaAccountEditable:=TRUE;
             CustPostEditable:=TRUE;
             END
        */
    end;

    procedure SendSMS()
    begin
        /*
        SMSMessages.RESET;
        IF SMSMessages.FIND('+') THEN BEGIN
        iEntryNo:=SMSMessages."Entry No";
        iEntryNo:=iEntryNo+1;
        END ELSE BEGIN
        iEntryNo:=1;
        END;

        SMSMessages.INIT;
        SMSMessages."Entry No":=iEntryNo;
        SMSMessages."Account No":="No.";
        SMSMessages."Date Entered":=TODAY;
        SMSMessages."Time Entered":=TIME;
        SMSMessages.Source:='Member Application';
        SMSMessages."Entered By":=USERID;
        SMSMessages."System Created Entry":=TRUE;
        SMSMessages."Document No":="No.";
        SMSMessages."Sent To Server":=SMSMessages."Sent To Server"::No;
        SMSMessages."SMS Message":='Your Account No. '+ "No." +' of type ' + "FOSA Account Type" + ' has been opened successfully. MWALIMU SACCCO';
        IF Vendor."Phone No."<> '' THEN BEGIN
        SMSMessages."Telephone No":=Vendor."Phone No.";
        END ELSE BEGIN
        SMSMessages."Telephone No":=Vendor."MPESA Mobile No";
        END;
        SMSMessages.INSERT;
        */
    end;

    procedure CheckMemberCat()
    begin

        //IF "Member Category"="Member Category"::"Class A" THEN
        //ERROR(Text0015,"Member Category");
    end;

    procedure SendNotMail()
    begin
        /*
        SMTPMailSet.GET;

        UserSetup.RESET;
        UserSetup.SETRANGE(UserSetup."Imprest Account",TRUE);
        IF UserSetup.FIND('-') THEN BEGIN
        REPEAT
        Notification.CreateMessage('Dynamics NAV',SMTPMailSet."Email Sender Address",UserSetup."E-Mail",'Account Creation Notification',
                        'Member Policy '+ BOSAACC + ' has been approved & Created'
                       + ' (Dynamics NAV ERP)',FALSE);
        Notification.Send;
        UNTIL UserSetup.NEXT=0
        END;
        */
    end;
}
