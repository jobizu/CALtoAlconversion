page 56018 "Aproved Copyright Registration"
{
    Caption = 'Copyright Application Card';
    DeleteAllowed = false;
    SourceTable = "Copyright Registration Table";
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Approval,Budgetary Control,Cancellation,Category7_caption,Category8_caption,Category9_caption,Category10_caption';

    layout
    {
        area(Content)
        {
            group(Control1102755000)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Applicant Account"; "Applicant Account")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field(Type; Type)
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Customer Category"; "Customer Category")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Customer Type"; "Customer Type")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Registration Date"; "Registration Date")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field(Name; Name)
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("P.I.N"; "P.I.N")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Company Reg No"; "Company Reg No")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("ID. No."; "ID. No.")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field(Address; Address)
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Address 2"; "Address 2")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field(City; City)
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field(Contact; Contact)
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Phone No."; "Phone No.")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Post Code"; "Post Code")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("E-Mail"; "E-Mail")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field(Title; Title)
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Customer Posting Group"; "Customer Posting Group")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("VAT Bus. Posting Group"; "VAT Bus. Posting Group")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Captured by"; "Captured by")
                {
                    Visible = false;
                }
                field("Created By"; "Created By")
                {
                    Editable = false;
                }
            }
            group(Control1000000027)
            {
                Caption = 'Agent Details';
                field("Agent First Name"; "Agent First Name")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Agent Surname"; "Agent Surname")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Agent Middle Name"; "Agent Middle Name")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Agent Address"; "Agent Address")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Agent Address 2"; "Agent Address 2")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Agent City"; "Agent City")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Agent Contact"; "Agent Contact")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Agent Phone No."; "Agent Phone No.")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Agent ID. No."; "Agent ID. No.")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Agent P.I.N"; "Agent P.I.N")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
            }
            group(Control1000000012)
            {
                Caption = 'Authorship Details';
                field("Author First Name"; "Author First Name")
                {
                }
                field("Author Surname"; "Author Surname")
                {
                }
                field("Author Middle Name"; "Author Middle Name")
                {
                }
                field("Author Postal Address"; "Author Postal Address")
                {
                }
                field("Author Physical Address"; "Author Physical Address")
                {
                    Caption = 'Author Address 2';
                }
                field("Author City"; "Author City")
                {
                }
                field("Author Contact"; "Author Contact")
                {
                }
                field("Author Phone No."; "Author Phone No.")
                {
                }
                field("Author ID. No."; "Author ID. No.")
                {
                }
                field("Author P.I.N"; "Author P.I.N")
                {
                }
            }
            group(Control1000000005)
            {
                Caption = 'Copyright Work Details';
                field("Copyright Title"; "Copyright Title")
                {
                }
                field("Copyright Work Category"; "Copyright Work Category")
                {
                }
                field("Copyright Work SubCategory"; "Copyright Work SubCategory")
                {
                }
                field("Copyright Category Description"; "Copyright Category Description")
                {
                }
                field("Copyright SubCategory Desc"; "Copyright SubCategory Desc")
                {
                }
                field("Date of Fixation/Reduction"; "Date of Fixation/Reduction")
                {
                }
                field(Language; Language)
                {
                }
                field("Copyright Works Abstract"; ObjText)
                {
                    MultiLine = true;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CALCFIELDS("Copyright Work Abstract");
                        "Copyright Work Abstract".CREATEINSTREAM(ObjInstr);
                        Obj.READ(ObjInstr);

                        IF ObjText<>FORMAT(Obj) THEN
                        BEGIN
                         CLEAR("Copyright Work Abstract");
                         CLEAR(Obj);
                         Obj.ADDTEXT(ObjText);
                         "Copyright Work Abstract".CREATEOUTSTREAM(ObjOutStr);
                         Obj.WRITE(ObjOutStr);
                         //MODIFY;
                        END;
                    end;
                }
            }
            group(Control1000000041)
            {
                Caption = 'Production Details';
                field("Prod/Pub Name"; "Prod/Pub Name")
                {
                }
                field("Prod/Pub ID No/Company Reg No"; "Prod/Pub ID No/Company Reg No")
                {
                }
                field("Prod/Pub P.I.N"; "Prod/Pub P.I.N")
                {
                }
                field("Assignment/License Date"; "Assignment/License Date")
                {
                }
                field("1st Country of Production"; "1st Country of Production")
                {
                }
                field(ISBN; ISBN)
                {
                }
                field("Production Category"; "Production Category")
                {
                }
                field("Prod/Pub Phone No."; "Prod/Pub Phone No.")
                {
                }
                field("Prod/Pub Email"; "Prod/Pub Email")
                {
                }
            }
            group(Control1)
            {
                Caption = 'Payments';
                field("Payement Reference No"; "Payemnt Reference No")
                {
                }
                field("Receipt No"; "Receipt No")
                {
                }
                field("Receipt Amount"; "Receipt Amount")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000021; Notes)
            {
            }
            systempart(Control1000000022; MyNotes)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1102755051)
            {
                Caption = 'Function';
                separator(Action7)
                {
                    Caption = '       -';
                }
                action("Submit Works")
                {
                    Caption = 'Submit Works';
                    Promoted = true;
                    Image = Customer;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin

                        TESTFIELD(Invoiced,TRUE);
                        TESTFIELD(Submitted,FALSE);
                        //ERROR(Text005);

                        IF Status<>Status::Approved THEN
                        ERROR(Text008);

                        IF CONFIRM(Text009,FALSE)=TRUE THEN BEGIN

                        GenSetUp.GET;
                        Scheme.GET;
                        //create a list of registered works
                        Service.Address:=Address;
                        Service."Address 2":="Address 2";
                        Service."Agent City":="Agent City";
                        Service."Agent Contact":="Agent Contact";
                        Service."Agent Contact":="Agent Contact";
                        Service."Agent First Name":="Agent First Name";
                        Service."Agent ID. No.":="Agent ID. No.";
                        Service."Agent Middle Name":="Agent Middle Name";
                        Service."Agent P.I.N":="Agent P.I.N";
                        Service."Author Phone No.":="Author Phone No.";
                        Service."Author Address":="Author Postal Address";
                        Service."Assignment/License Date":="Assignment/License Date";
                        Service."Author Address 2":="Author Physical Address";
                        Service."Agent Phone No.":="Agent Phone No.";
                        Service."Agent Surname":="Agent Surname";
                        Service."Author Agent Surname":="Author Surname";
                        Service."Author City":="Author City";
                        Service."Author Contact":="Author Contact";
                        Service."Author First Name":="Author First Name";
                        Service."Author ID. No.":="Author ID. No.";
                        Service."Author Middle Name":="Author Middle Name";
                        Service."Author P.I.N":="Author P.I.N";;
                        Service."Author Phone No.":="Author Phone No.";
                        Service."Applicant Account":="Applicant Account";
                        Service.City:=City;
                        Service."Company Reg No":="Company Reg No";
                        Service.Contact:=Contact;
                        Service."Copyright Category Description":="Copyright Category Description";
                        Service."Customer No.":="Applicant Account";
                        Service."Customer Type":="Customer Type";
                        Service."Customer Category":="Customer Category";;
                        Service."Copyright SubCategory Desc":="Copyright SubCategory Desc";
                        Service."Copyright Title":="Copyright Title";
                        Service."Copyright Work Abstract":="Copyright Work Abstract";
                        Service."Copyright Work Category":="Copyright Work Category";
                        Service."Copyright Work SubCategory":="Copyright Work SubCategory";
                        Service."Date of Fixation/Reduction":="Date of Fixation/Reduction";
                        Service."ID. No.":="ID. No.";
                        Service.Language:=Language;
                        Service.Name:=Name;
                        Service."Name 2":="Name 2";
                        Service."P.I.N":="P.I.N";
                        Service."Payemnt Reference No":="Payemnt Reference No";
                        Service."Phone No.":="Phone No.";
                        Service."Post Code":="Post Code";
                        Service."Prod/Pub Email":="Prod/Pub Email";
                        Service."Prod/Pub ID No/Company Reg No":="Prod/Pub ID No/Company Reg No";
                        Service."Prod/Pub Name":="Prod/Pub Name";
                        Service."Prod/Pub P.I.N":="Prod/Pub P.I.N";
                        Service."Prod/Pub Phone No.":="Prod/Pub Phone No.";
                        Service."Production Category":="Production Category";
                        Service."Receipt Amount":="Receipt Amount";
                        Service."Receipt No":="Receipt No";
                        Service."Registration Date":="Registration Date";
                        Service.Title:=Title;
                        Service.Type:=Type;
                        Service."Copyright?":=TRUE;
                        Service.Description:="Copyright Title";
                        Service."Description 2":="Copyright Title";
                        //Service."Vendor No.":="Vendor No.";
                        //Service."Vendor Name":="Vendor Name";
                        IF Service.INSERT(TRUE) THEN BEGIN
                        Submitted:=TRUE;
                         MODIFY;
                          END;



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
                        */
                        SendNotMail();
                        MESSAGE(Text007);
                        Status:=Status::Approved;

                        "Created By":=USERID;
                        Submitted:=TRUE;
                        Invoiced:=TRUE;
                        MODIFY;

                        END ELSE
                        ERROR(Text008);
                    end;
                }
                action(Action24)
                {
                    RunObject = page "Default Dimensions";
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    RunPageLink = "No." = field("No.");
                    Image = Dimensions;
                }
            }
            group(Action1000000066)
            {
                Caption = 'Print';
                Image = Print;
                action(Action1000000051)
                {
                    Ellipsis = true;
                    Caption = '&Print CR1';
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //DocPrint.PrintPurchHeader(Rec);


                        SETRANGE("No.","No.");
                        REPORT.RUN(56230,TRUE,TRUE,Rec)
                    end;
                }
                action(Authors)
                {
                    RunObject = page "Other Participants";
                    RunPageLink = "Copyright Reg No" = field("No.");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Relatives;
                    PromotedCategory = Process;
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
        MembAppl: Record "Copyright Registration Table";
        InsBbfVisible: Boolean;
        i: Integer;
        PrincipalMemberVisible: Boolean;
        PrincipalVisible: Boolean;
        ClassBCategory: Boolean;
        PictureExists: Boolean;
        text001: Label 'Status must be open';
        UserMgt: Codeunit "User Setup Management";
        NotificationMAIL: Codeunit "Email Message";
        notificationmailEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        NotificationE: Codeunit Mail;
        MailBody: Text[250];
        ccEmail: Text[1000];
        toEmail: Text[1000];
        GenSetUp: Record "Copyright Setup";
        ClearingAcctNo: Code[20];
        AdvrAcctNo: Code[20];
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,JV,"Member Closure","Account Opening",Batches,"Payment Voucher","Petty Cash",Requisition,Loan,Imprest,ImprestSurrender,Interbank,"Copyright registration";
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
        text002: Label 'Kindly specify the next of kin';
        AccountCategory: Boolean;
        text003: Label 'You must specify Signatories for this type of membership';
        Text004: Label 'You MUST specify the next of kin Benevolent';
        CustMember: Record Customer;
        "BenvNo.": Code[10];
        BankAEditable: Boolean;
        MemEditable: Boolean;
        BenvEditable: Boolean;
        BankNEditable: Boolean;
        InserFEditable: Boolean;
        FosAEditable: Boolean;
        Text005: Label 'This Application has been created';
        Text006: Label 'This Member ID No. Already Exist';
        Text007: Label 'This Account Has Been created Successfully';
        Text008: Label 'Application Not approved.Contact System Administrator';
        Text009: Label 'Are you sure you want to Create Account Application?';
        Text0010: Label 'All Members are created  must have a FOSA Account.Please Check General Setup.';
        Text0011: Label 'Does this member have a Benevolent Fund Application?';
        Text0012: Label 'Traansaction Type Must a value in Application -%1, It cannot be empty';
        InsertBenV: Boolean;
        IdentityEditable: Boolean;
        RecriutedEditable: Boolean;
        ActivicodeEditable: Boolean;
        FosaAccountEditable: Boolean;
        CustPostEditable: Boolean;
        InsertBenvVisisble: Boolean;
        Text0013: Label 'Member contributions must have values';
        iEntryNo: Integer;
        Vendor: Record Vendor;
        Text0014: Label 'There are still some pending Applications. Please utilise them first';
        Text0015: Label 'This information is not needed for this Membership application category- %1';
        Text0016: Label 'This category is eligible for BBF enrollment';
        UserSetup: Record "User Setup";
        SMTPMailSet: Record "Email Account" temporary;
        smtpmailsetScenario: Codeunit "Email Scenario";
        Text0017: Label 'Insurance Contributions Must have a value in application No. -%1.It cannot be null.';
        Text0018: Label 'Deposit Contributions Must have a value.It cannot be null';
        Text0019: Label 'Either Benevolent Fund or Entrance fee must have a value in application No. -%1';
        Text0020: Label 'Deposit Contributions Must have a value in application No. -%1.It cannot be null.';
        SposnorCode: Record Customer;
        Scheme: Record "Company Information";
        Service: Record "Service Item";
        Obj: BigText;
        ObjInstr: InStream;
        ObjOutStr: OutStream;
        ObjText: Text;
        OpenApprovalEntriesExist: Boolean;
        ServiceItem: Record "Service Item";
        CompInfo: Record "Company Information";
        Text0021: Label 'Copyright Works Registration';
        Text0022: Label 'Your copyright work ';
        Text0023: Label 'Please find attached, your copyright work certificate.';
        Text0024: Label 'has been successfully processed. ';

    procedure UpdateControls()
    begin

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
    var
        Notification: Codeunit "Email Message";
        notificationEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        FileDirectory: Text[100];
        FileName: Text[100];
    begin

        smtpmailsetScenario.GetDefaultEmailAccount(SMTPMailSet);

        FileDirectory :=  'C:\DOCS\';
        FileName := 'Certificate_'+UPPERCASE("Copyright Title")+'.pdf';
         ServiceItem.RESET;
         ServiceItem.SETFILTER("No.",Service."No.");
         REPORT.SAVEASPDF(56231,FileDirectory+FileName,Service);


        CompInfo.GET;
        Notification.Create("E-Mail", Text0021, 'Dear '+Name+',<BR><BR>'+
        ' Your copyright work ' +UPPERCASE("Copyright Title")+' '+'has been successfully processed.<BR>'+
        Text0023+'<BR>'+'<BR>'+' ', TRUE);
        Notification.AppendToBody('<BR><BR>Kind Regards,'+
        '<BR><BR>For any Information, Please Contact'+'<BR>Copyright Registration and Enforcement Department<BR>'+
        CompInfo.Name+'<BR>'+
        CompInfo.Address+'<BR>'+
        CompInfo."Address 2"+'<BR>'+
        CompInfo."Phone No."+'<BR>'+
        CompInfo.City);

        /*

        Notification.CreateMessage('Kenya Copyright Board ',SMTPMailSet."Email Sender Address","E-Mail",'Copyright Works',
                        'Dear '+ Name + ',<BR><BR>'+
                        ' Your copyright work ' +UPPERCASE("Copyright Title") + ' has been approved',FALSE);

        Notification.AppendBody(
        '<BR><BR>'+'Kind Regards,'+
        '<BR><BR>'+'ED Office.<BR>');
        Notification.AppendBody('<BR>'+Scheme.Name);
        */
        EmailHelper.AddFileAttachment(Notification, FileDirectory+FileName, FileName);
        if not notificationEmail.Send(Notification, Enum::"Email Scenario"::Default) then
            Error(GetLastErrorText());
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
    end;

    trigger OnOpenPage()
    begin
        SetControlAppearance;
        /*
        InsertBenvVisisble:=FALSE;
        IF Status=Status::Approved THEN
          CurrPage.EDITABLE:=FALSE;
        */
        UpdateControls;
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        /*IF Status=Status::Approved THEN
          CurrPage.EDITABLE:=FALSE;
          */
    end;

    trigger OnAfterGetRecord()
    begin
        /*IF Status=Status::Approved THEN
          CurrPage.EDITABLE:=FALSE;
          */
          SetControlAppearance;
          UpdateControls;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin

        //"Customer Posting Group":='MEMBER';
        //"Global Dimension 1 Code":='BOSA';
        //"Vendor Type":="Vendor Type"::Member;
        //"Pension Type":="Pension Type"::Live;
        "Registration Date":=TODAY;
        "Captured by":=USERID;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        IF Status=Status::Approved THEN
          CurrPage.EDITABLE:=FALSE;

        MembAppl.RESET;
        //MembAppl.SETRANGE(MembAppl.Created,FALSE);
        MembAppl.SETRANGE(MembAppl.Status,MembAppl.Status::Open);
        MembAppl.SETRANGE(MembAppl."Captured by",USERID);
        IF MembAppl.FIND('-') THEN BEGIN
        IF MembAppl.COUNT >0 THEN BEGIN
        //ERROR(Text0014);   //users say they dont want limitation on the same
        END;
        END;
    end;

    trigger OnAfterGetCurrRecord()
    begin

        UpdateControls();
        ClassBCategory:=FALSE;
        PrincipalMemberVisible:=FALSE;
        PrincipalVisible:=FALSE;
    end;
}
