page 56011 "Copyright Application Card"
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
                    Editable = applicantAccountEditable;
                }
                field(Type; Type)
                {
                    Visible = false;
                    Editable = isEditable;
                }
                field("Customer Category"; "Customer Category")
                {
                    Editable = isEditable;
                }
                field("Customer Type"; "Customer Type")
                {
                    Editable = isEditable;
                }
                field("Registration Date"; "Registration Date")
                {
                    Editable = isEditable;
                }
                field(Name; Name)
                {
                    Editable = isEditable;
                }
                field("P.I.N"; "P.I.N")
                {
                    Editable = isEditable;
                }
                field("Company Reg No"; "Company Reg No")
                {
                    Editable = isEditable;
                }
                field("ID. No."; "ID. No.")
                {
                    Editable = isEditable;
                }
                field(Address; Address)
                {
                    Editable = isEditable;
                }
                field("Address 2"; "Address 2")
                {
                    Caption = 'Address 2(County)';
                    Editable = isEditable;
                    ShowMandatory = true;
                }
                field(City; City)
                {
                    Editable = isEditable;
                }
                field(Contact; Contact)
                {
                    Editable = isEditable;
                }
                field("Phone No."; "Phone No.")
                {
                    Editable = isEditable;
                }
                field("Post Code"; "Post Code")
                {
                    Editable = isEditable;
                }
                field("E-Mail"; "E-Mail")
                {
                    Editable = isEditable;
                }
                field(Title; Title)
                {
                    Editable = isEditable;
                }
                field("Customer Posting Group"; "Customer Posting Group")
                {
                    Visible = false;
                    Editable = isEditable;
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    Visible = false;
                    Editable = isEditable;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                    Editable = isEditable;
                }
                field("VAT Bus. Posting Group"; "VAT Bus. Posting Group")
                {
                    Visible = false;
                    Editable = isEditable;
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
                    Editable = isEditable;
                }
                field("Agent Surname"; "Agent Surname")
                {
                    Editable = isEditable;
                }
                field("Agent Middle Name"; "Agent Middle Name")
                {
                    Editable = isEditable;
                }
                field("Agent Address"; "Agent Address")
                {
                    Editable = isEditable;
                }
                field("Agent Address 2"; "Agent Address 2")
                {
                    Editable = isEditable;
                }
                field("Agent City"; "Agent City")
                {
                    Editable = isEditable;
                }
                field("Agent Contact"; "Agent Contact")
                {
                    Editable = isEditable;
                }
                field("Agent Phone No."; "Agent Phone No.")
                {
                    Editable = isEditable;
                }
                field("Agent ID. No."; "Agent ID. No.")
                {
                    Editable = isEditable;
                    ShowMandatory = false;
                }
                field("Agent P.I.N"; "Agent P.I.N")
                {
                    Editable = isEditable;
                    ShowMandatory = false;
                }
            }
            group(Control1000000012)
            {
                Caption = 'Authorship Details';
                field("Author First Name"; "Author First Name")
                {
                    Editable = isEditable;
                    ShowMandatory = true;
                }
                field("Author Surname"; "Author Surname")
                {
                    Editable = isEditable;
                    ShowMandatory = true;
                }
                field("Author Middle Name"; "Author Middle Name")
                {
                    Editable = isEditable;
                }
                field("Author Stage Name"; "Author Stage Name")
                {
                    Editable = isEditable;
                }
                field("Author Postal Address"; "Author Postal Address")
                {
                    Editable = isEditable;
                }
                field("Author Physical Address"; "Author Physical Address")
                {
                    Caption = 'Author Address 2';
                    Editable = isEditable;
                }
                field("Author Email"; "Author Email")
                {
                    Editable = isEditable;
                    ShowMandatory = true;
                }
                field("Author City"; "Author City")
                {
                    Editable = isEditable;
                }
                field("Author Phone No."; "Author Phone No.")
                {
                    Editable = isEditable;
                }
                field("Author ID. No."; "Author ID. No.")
                {
                    Editable = isEditable;
                    ShowMandatory = true;
                }
                field("Author P.I.N"; "Author P.I.N")
                {
                    Editable = isEditable;
                    ShowMandatory = false;
                }
            }
            group(Control1000000005)
            {
                Caption = 'Copyright Work Details';
                field("Copyright Title"; "Copyright Title")
                {
                    Editable = isEditable;
                }
                field("Copyright Work Category"; "Copyright Work Category")
                {
                    Editable = isEditable;
                }
                field("Copyright Work SubCategory"; "Copyright Work SubCategory")
                {
                    Editable = isEditable;
                }
                field("Copyright Category Description"; "Copyright Category Description")
                {
                }
                field("Copyright SubCategory Desc"; "Copyright SubCategory Desc")
                {
                }
                field("Date of Fixation/Reduction"; "Date of Fixation/Reduction")
                {
                    Editable = isEditable;
                    ShowMandatory = true;
                }
                field(Language; Language)
                {
                    Editable = isEditable;
                }
                field("Copyright Works Abstract"; ObjText)
                {
                    Editable = isEditable;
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
                    Editable = isEditable;
                    ShowMandatory = true;
                }
                field("Prod/Pub ID No/Company Reg No"; "Prod/Pub ID No/Company Reg No")
                {
                    Editable = isEditable;
                    ShowMandatory = true;
                }
                field("Prod/Pub P.I.N"; "Prod/Pub P.I.N")
                {
                    Editable = isEditable;
                    ShowMandatory = false;
                }
                field("Assignment/License Date"; "Assignment/License Date")
                {
                    Editable = isEditable;
                }
                field("1st Country of Production"; "1st Country of Production")
                {
                    Editable = isEditable;
                    ShowMandatory = true;
                }
                field(ISBN; ISBN)
                {
                    Editable = isEditable;
                }
                field("Production Category"; "Production Category")
                {
                    Editable = isEditable;
                    ShowMandatory = true;
                }
                field("Prod/Pub Phone No."; "Prod/Pub Phone No.")
                {
                    Editable = isEditable;
                }
                field("Prod/Pub Email"; "Prod/Pub Email")
                {
                    Editable = isEditable;
                }
            }
            group(Control1)
            {
                Caption = 'Payments';
                field("Payement Reference No"; "Payemnt Reference No")
                {
                    Editable = isEditable;
                }
                field("Receipt No"; "Receipt No")
                {
                    Editable = receiptEditable;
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
                group(Approvals)
                {
                    Caption = '-';
                }
                action("Send Approval Request")
                {
                    Caption = 'Send Approval Request';
                    Promoted = true;
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        Text001: Label 'This request is already pending approval';
                    begin
                        GenSetUp.GET();

                        TESTFIELD("Copyright Title");
                        TESTFIELD("Copyright Work Abstract");
                        //TESTFIELD("Agent ID. No.");jackie
                        //TESTFIELD("Agent P.I.N");
                        //TESTFIELD("Author Email");
                        //TESTFIELD("Author ID. No.");
                        //TESTFIELD("Author P.I.N");
                        TESTFIELD("Copyright Work Category");
                        TESTFIELD("Copyright Work SubCategory");
                        IF "ID. No." <>'' THEN BEGIN
                        Cust.RESET;
                        Cust.SETRANGE(Cust."ID. No.","ID. No.");
                        Cust.SETRANGE(Cust."Customer Type",Cust."Customer Type"::Trade);
                        IF Cust.FIND('-') THEN BEGIN
                          IF Cust."No." <> "Applicant Account" THEN
                            ERROR(Text006);
                          END;
                         END;
                        //IF ("Copyright Work Category"=Text0021) AND ("Copyright Work SubCategory"=Text0022) THEN
                         // TESTFIELD(ISBN);
                          //Machira
                        IF Status<>Status::Open THEN BEGIN
                        ERROR(Text001);
                          END ELSE BEGIN
                            IF Status=Status::Pending THEN
                              TESTFIELD("Receipt No");
                        IF CustomApprovalsMgmt.CheckCopyRegApprovalsWorkflowEnabled(Rec) THEN
                          ERROR('OnSendCopyRegForApproval is not available: it was missing from the C/AL source.');
                        END
                    end;
                }
                action("Approval Request Entries")
                {
                    Caption = 'Approvals';
                    Promoted = true;
                    Image = Approval;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        ApprovalEntries.SetRecordFilters(56022,entries."Document Type"::"Imprest Memo","No.");


                        //Setfilters(DATABASE::"Copyright Registration Table",16,"No.");
                        ApprovalEntries.RUN;
                    end;
                }
                action("Approved Request Entries")
                {
                    RunObject = page "Approval Entries";
                    RunPageLink = "Document No." = field("No.");
                    Promoted = true;
                    Visible = false;
                    Image = approval;
                    PromotedCategory = Category4;
                }
                action("Cancel Approval Request")
                {
                    Caption = 'Cancel Approval Request';
                    Promoted = true;
                    Enabled = OpenApprovalEntriesExist;
                    Image = Cancel;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin

                        TESTFIELD(Status,Status::Pending);//status must be open.
                        TESTFIELD("Captured by",USERID); //control so that only the initiator of the document can send for approval
                        ERROR('OnCancelCopyRegApprovalRequest is not available: it was missing from the C/AL source.');
                    end;
                }
                separator(Action7)
                {
                    Caption = '       -';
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
                action("Submit Works")
                {
                    Caption = 'Submit Works';
                    Promoted = true;
                    Image = Customer;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        categoriesNoSetup.RESET;
                        categoriesNoSetup.SETRANGE(categoriesNoSetup."copyright Category Code", "Copyright Work Category");
                        IF categoriesNoSetup.FINDSET THEN BEGIN
                         if worksNo = '' then begin
                             categoriesNoSetup."no series" := categoriesNoSetup."no series";
                             if NoSeriesMgt.AreRelated(categoriesNoSetup."no series", categoriesNoSetup."no series") then
                                 categoriesNoSetup."no series" := categoriesNoSetup."no series";
                             worksNo := NoSeriesMgt.GetNextNo(categoriesNoSetup."no series", 0D);
                         end else
                             NoSeriesMgt.TestManual(categoriesNoSetup."no series");


                        IF Invoiced=TRUE THEN
                        ERROR(Text005);
                        TESTFIELD("Receipt No");
                        IF Status<>Status::Approved THEN
                        ERROR(Text008);

                        IF CONFIRM(Text009,FALSE)=TRUE THEN BEGIN

                        GenSetUp.GET;
                        Scheme.GET;
                        //create a list of registered works
                        Service."No.":=worksNo;
                        Service."Copyright Registration No":=CopyrightRegistrationNumber;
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
                        Service.INSERT(TRUE);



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
                        Invoiced:=TRUE;
                        MODIFY;

                        END ELSE
                        ERROR(Text008);

                        END ELSE BEGIN
                        ERROR('Number series for this category has not been setup');
                        END;
                    end;
                }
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

                        TESTFIELD("Copyright Title");
                        TESTFIELD("Copyright Work Abstract");
                        TESTFIELD("Agent ID. No.");
                        TESTFIELD("Agent P.I.N");
                        TESTFIELD("Author Email");
                        TESTFIELD("Author ID. No.");
                        TESTFIELD("Author P.I.N");
                        TESTFIELD("Copyright Work Category");
                        TESTFIELD("Copyright Work SubCategory");
                        SETRANGE("No.","No.");
                        REPORT.RUN(56230,TRUE,TRUE,Rec)
                    end;
                }
                action("Other Participants")
                {
                    RunObject = page "Other Participants";
                    RunPageLink = "Copyright Reg No" = field("No.");
                    Promoted = true;
                    Enabled = NOT OpenApprovalEntriesExist;
                    PromotedIsBig = true;
                    Image = Relatives;
                    PromotedCategory = Process;
                }
                action(Tracks)
                {
                    RunObject = page Tracks;
                    RunPageLink = "Copyright No" = field("No.");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Link;
                    PromotedCategory = Process;
                }
                action("Invoice Application Fee")
                {
                    Caption = 'Invoice Application Fee';
                    Promoted = true;
                    Visible = true;
                    PromotedIsBig = true;
                    Image = Invoice;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        TESTFIELD("Receipt No");
                        GenSetUp.GET();
                        IF "Receipt Amount"<>GenSetUp."Copyright Amount" THEN
                          ERROR(Text0021);

                        SalesInv.RESET;
                        SalesInv.SETRANGE("Bill-to Customer No.","Applicant Account");
                        SalesInv.SETRANGE("External Document No.","No.");
                        IF SalesInv.FIND('-') THEN BEGIN
                          ERROR('The Sales Order has already been created.');

                        END ELSE BEGIN

                        SalesInv.INIT;
                        SalesInv."Document Type":=SalesInv."Document Type"::Invoice;
                        SalesInv."No.":='';
                        SalesInv.VALIDATE(SalesInv."Sell-to Customer No.","Applicant Account");
                        SalesInv."Document Date":=TODAY;
                        SalesInv."Order Date":=TODAY;
                        SalesInv."Posting Date":=TODAY;
                        SalesInv."External Document No.":="No.";
                        SalesInv.Type:=SalesInv.Type::Normal;
                        //SalesInv.VALIDATE(SalesInv."Currency Code","Currency Code");
                        SalesInv."Prepayment %":=100;//enforce prepayment`
                        SalesInv.INSERT(TRUE);

                        SalesLine.INIT;
                        SalesLine."Document Type":=SalesLine."Document Type"::Invoice;
                        SalesLine."Document No.":=SalesInv."No.";
                        SalesLine.Type:=SalesLine.Type::Resource;
                        //get resource No & Worktype
                        /*serviceFee.RESET;
                        serviceFee.SETRANGE("Line No","Application Service type");
                        IF serviceFee.FINDSET THEN BEGIN
                        ResourceNo:=serviceFee."Default Resource No";
                        workType:=serviceFee."Default Work Type";
                        END;
                        */
                        SalesLine.VALIDATE(SalesLine."No.",GenSetUp.Resource);
                        //SalesLine.VALIDATE(SalesLine."Work Type Code",workType);
                        SalesLine.VALIDATE(SalesLine.Quantity,1);
                        SalesLine.VALIDATE(SalesLine."Unit Price",GenSetUp."Copyright Amount");
                        SalesLine.INSERT(TRUE);

                        Invoiced:=TRUE;
                        MODIFY;
                        MESSAGE('Invoice %1 has been created Successfully',SalesInv."No.");
                        END;

                        //salesheader.Post(CODEUNIT::"Sales-Post (Yes/No)",NavigateAfterPost::"Posted Document");
                    end;
                }
            }
        }
    }

    var
        Cust: Record Customer;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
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
        Text006: Label 'Customer account does not match applicant ';
        Text007: Label 'This Account Has Been created Successfully';
        Text008: Label 'Application Not approved.Kindly send for Approval';
        Text009: Label 'Are you sure you want to Create Account Application?';
        Text0010: Label 'All Members are created  must have a FOSA Account.Please Check General Setup.';
        Text0011: Label 'Does this member have a Benevolent Fund Application?';
        Text0012: Label 'Traansaction Type Must a value in Application -%1, It cannot be empty';
        InsertBenV: Boolean;
        IdentityEditable: Boolean;
        RecriutedEditable: Boolean;
        ActivicodeEditable: Boolean;
        applicantAccountEditable: Boolean;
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
        LITERARY: Text;
        BOOKS: Text;
        Text0021: Label 'LITERARY';
        Text0022: Label 'BOOKS';
        SalesInv: Record "Sales Header";
        SalesLine: Record "Sales Line";
        salesheader: Page "Sales Invoice";
        isEditable: Boolean;
        entries: Record "Approval Entry";
        receiptEditable: Boolean;
        categoriesNoSetup: Record "Categories Number Setup";
        NoSeriesMgt: Codeunit "No. Series";
        worksNo: Code[20];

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
             applicantAccountEditable:=FALSE;
             CustPostEditable:=FALSE;
             PrincipalMemberVisible:=FALSE;
             PrincipalVisible:=FALSE;
             ClassBCategory:=FALSE;
             isEditable:= FALSE;


             END;
             IF Status=Status::Pending  THEN
               receiptEditable:=TRUE;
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
             applicantAccountEditable:=TRUE;
             CustPostEditable:=TRUE;
             isEditable:= TRUE;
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
        FileDirectory: Text[100];
        FileName: Text[100];
    begin
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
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
        //UpdateControls;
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
          CALCFIELDS("Copyright Work Abstract");
        "Copyright Work Abstract".CREATEINSTREAM(ObjInstr);
        Obj.READ(ObjInstr);
        ObjText:=FORMAT(Obj);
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

        //UpdateControls();
        ClassBCategory:=FALSE;
        PrincipalMemberVisible:=FALSE;
        PrincipalVisible:=FALSE;
    end;
}
