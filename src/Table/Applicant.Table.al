table 69649 Applicant
{

    fields
    {
        field(1; "Candidate No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "First Name"; Text[30])
        {
            Caption = 'First Name';
        }
        field(3; "Middle Name"; Text[30])
        {
            Caption = 'Middle Name';
        }
        field(4; "Last Name"; Text[30])
        {
            Caption = 'Last Name';
        }
        field(5; "Full Names"; Text[200])
        {
            Caption = 'Initials';

            trigger OnValidate()
            begin
                NameBreakdown;
            end;
        }
        field(8; Address; Text[100])
        {
            Caption = 'Address';
        }
        field(9; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
        }
        field(10; City; Text[30])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code".City else if ("Country/Region Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'City';

            trigger OnValidate()
            begin
                PostCode.ValidateCity(City,"Post Code","County of Birth",Nationality,(CurrFieldNo <> 0) AND GUIALLOWED);
            end;

            trigger OnLookup()
            begin
                //PostCode.LookupPostCode(City,"Post Code","County of Birth",Nationality);
            end;
        }
        field(11; "Post Code"; Code[20])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code" else if ("Country/Region Code" = filter(<> '')) "Post Code" where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'Post Code';

            trigger OnValidate()
            begin
                PostCode.ValidatePostCode(City,"Post Code","County of Birth",Nationality,(CurrFieldNo <> 0) AND GUIALLOWED);
            end;

            trigger OnLookup()
            begin
                //PostCode.LookupPostCode(City,"Post Code","County of Birth",Nationality);
            end;
        }
        field(12; "County of Birth"; Text[30])
        {
            Caption = 'County';
        }
        field(13; "Phone No."; Text[15])
        {
            ExtendedDatatype = PhoneNo;
            Caption = 'Phone No.';
        }
        field(14; "Mobile Phone No."; Text[15])
        {
            ExtendedDatatype = PhoneNo;
            Caption = 'Mobile Phone No.';
        }
        field(15; "E-Mail"; Text[70])
        {
            ExtendedDatatype = EMail;
            Caption = 'Email';

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                MailManagement.ValidateEmailAddressField("E-Mail");
            end;
        }
        field(16; Picture; Media)
        {
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Image field';
            Caption = 'Picture';
        }
        field(17; "Birth Date"; Date)
        {
            Caption = 'Birth Date';
        }
        field(18; Gender; Option)
        {
            Caption = 'Gender';
            OptionCaption = ' ,Male,Female,Both';
            OptionMembers = " ",Male,Female,Both;
        }
        field(19; "Country/Region Code"; Code[10])
        {
            TableRelation = "Country/Region";
            Caption = 'Country/Region Code';

            trigger OnValidate()
            begin
                //PostCode.CheckClearPostCodeCityCounty(City,"Post Code","County of Birth",Nationality,xRec.Nationality);
            end;
        }
        field(20; "ID Number"; Integer)
        {
        }
        field(21; "Passport No."; Code[30])
        {
            ExtendedDatatype = EMail;

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
            end;
        }
        field(22; "Marital Status"; Option)
        {
            OptionCaption = ' ,Single,Married';
            OptionMembers = " ",Single,Married;
        }
        field(23; Religion; Option)
        {
            OptionMembers = " ",Christian,Islam,Hindu," Others";
        }
        field(24; "Ethnic Group"; Code[30])
        {
            // BC29: Table 'Missing Table 69150' is missing
            // TableRelation = "Missing Table 69150";
        }
        field(25; Nationality; Code[30])
        {
        }
        field(26; "Specialization Area"; Code[30])
        {
            TableRelation = "Domain Area";
            DataClassification = ToBeClassified;
        }
        field(27; "Highest Academic Qualification"; Code[30])
        {
            TableRelation = Qualification;

            trigger OnValidate()
            begin
                IF Qualification.GET("Highest Academic Qualification") THEN BEGIN
                  "Qualification Name":=Qualification.Description;
                  END
            end;
        }
        field(28; "Qualification Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(29; "Work Experience (Years)"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(30; "Management Experience (Years)"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(31; "Disability Code"; Code[30])
        {
            // BC29: Table 'Missing Table 69642' is missing
            // TableRelation = "Missing Table 69642";
            DataClassification = ToBeClassified;
        }
        field(32; Disabled; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(33; "Disability Description"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(34; "Disability Certificate No"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(35; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Active,Inactive';
            OptionMembers = Active,Inactive;
        }
        field(36; "Inactive Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(37; "Cause of Inactivity Code"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(38; "Termination Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(39; "Grounds for Term. Code"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(40; "Last Date Modified"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(41; "Last Modified Date Time"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(42; "No. of Job Applications"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(43; "Skills & Competences"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(44; "No. Series"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(45; Tittles; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Prof,Doctor,Mr,Mrs,Miss,Ms';
            OptionMembers = " ",Prof,Doctor,Mr,Mrs,Miss,Ms;
        }
        field(46; "NHIF No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(47; "NSSF No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(48; "KRA Pin"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(49; "Employee No"; Code[30])
        {
            TableRelation = Employee;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Payroll.RESET;
                Payroll.SETRANGE("No.","Employee No");
                IF Payroll.FINDFIRST THEN BEGIN
                 IF Payroll.Status=Payroll.Status::Active THEN
                   Active:=TRUE;
                END
            end;
        }
        field(50; Active; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(51; "Inactive Reason Code"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(52; "Profile Completed"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(53; "County of Residence"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(54; "Disability Certificate Expiry"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(55; "Alternative Email"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Candidate No.")
        {
            Clustered = true;
        }
        key(Key2; "Disability Code", "Marital Status")
        {
        }
        key(Key3; "Last Name", "First Name", "Middle Name")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Candidate No.", "First Name", "Last Name", "Full Names")
        {
        }
        fieldgroup(Brick; "Last Name", "First Name")
        {
        }
    }

    var
        HumanResourcesSetup: Record "Human Resources Setup";
        Res: Record Resource;
        PostCode: Record "Post Code";
        AlternativeAddr: Record "Alternative Address";
        EmployeeQualification: Record "Employee Qualification";
        Relative: Record "Employee Relative";
        EmployeeAbsence: Record "Employee Absence";
        MiscArticleInformation: Record "Misc. Article Information";
        ConfidentialInformation: Record "Confidential Information";
        HumanResComment: Record "Human Resource Comment Line";
        SalespersonPurchaser: Record "Salesperson/Purchaser";
        NoSeriesMgt: Codeunit "No. Series";
        EmployeeResUpdate: Codeunit "Employee/Resource Update";
        EmployeeSalespersonUpdate: Codeunit "Employee/Salesperson Update";
        DimMgt: Codeunit DimensionManagement;
        Text000: Label 'Before you can use Online Map, you must fill in the Online Map Setup window.\See Setting Up Online Map in Help.';
        CauseOfAbsence: Record "Cause of Absence";
        Dates: Codeunit "HR Dates";
        SalPointer: Record "Salary Pointers";
        Scale: Record "Salary Scales";
        DateInt: Integer;
        Earnings: Record EarningsX;
        AssMatrix: Record "Assignment Matrix-X";
        Ded: Record DeductionsX;
        PayPeriod: Record "Payroll PeriodX";
        ScaleBenefits: Record "Scale Benefits";
        PeriodStartDate: Date;
        Begindate: Date;
        Payroll: Record Employee;
        OK: Boolean;
        "....added by daudi....": Integer;
        UserMgt: Codeunit "User Management";
        BlockedEmplForJnrlErr: Label 'You cannot create this document because employee %1 is blocked due to privacy.';
        BlockedEmplForJnrlPostingErr: Label 'You cannot post this document because employee %1 is blocked due to privacy.';
        EmployeeLinkedToResourceErr: Label 'You cannot link multiple employees to the same resource. Employee %1 is already linked to that resource.';
        GTermination: Record "Grounds for Termination";
        EmployeeBank: Record "Employee Bank AccountX";
        EmpNo: Record Employee;
        Qualification: Record Qualification;

    procedure AssistEdit(): Boolean
    begin
    end;

    procedure FullName(): Text[100]
    var
        NewFullName: Text[100];
        Handled: Boolean;
    begin
        /*OnBeforeGetFullName(Rec,NewFullName,Handled);
        IF Handled THEN
          EXIT(NewFullName);

        IF "Middle Name" = '' THEN
          EXIT("First Name" + ' ' + "Last Name");

        EXIT("First Name" + ' ' + "Middle Name" + ' ' + "Last Name");*/
    end;

    procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        DimMgt.ValidateDimValueCode(FieldNumber,ShortcutDimCode);
        DimMgt.SaveDefaultDim(DATABASE::Employee,"Candidate No.",FieldNumber,ShortcutDimCode);
        MODIFY;
    end;

    procedure DisplayMap()
    var
        MapPoint: Record "Online Map Setup";
        MapMgt: Codeunit "Online Map Management";
    begin
        IF MapPoint.FINDFIRST THEN
          MapMgt.MakeSelection(DATABASE::Employee,GETPOSITION)
        ELSE
          MESSAGE(Text000);
    end;

    procedure GetPayPeriod()
    begin
        PayPeriod.RESET;
        PayPeriod.SETRANGE(PayPeriod."Close Pay",FALSE);
        IF PayPeriod.FIND('-') THEN
        BEGIN
         //PayPeriodtext:=PayPeriod.Name;
         Begindate:=PayPeriod."Starting Date";
         //MESSAGE('%1',Begindate);
        END;
    end;

    procedure CreateResource(): Boolean
    var
        ResourceRec: Record Resource;
        ResourceGroup: Record "Resource Group";
    begin
        /*IF NOT ResourceRec.GET("No.") THEN
        BEGIN
         ResourceRec."No.":="No.";
         ResourceRec.Name:="First Name"+' '+"Middle Name"+' '+"Last Name";
         ResourceRec."Job Title":="Job Title";
         ResourceRec.Type:=ResourceRec.Type::Person;
         {IF NOT ResourceGroup.GET("Salary Scale") THEN
           ERROR(Text000,"Salary Scale");}
         ResourceRec."Resource Group No.":="Salary Scale";
         ResourceRec.INSERT;
         EXIT(TRUE)
        END ELSE
        EXIT(FALSE);*/
    end;

    procedure CreateCustomer(): Boolean
    var
        CustRec: Record Customer;
        CashMgtSetup: Record "Cash Management Setup";
    begin
        IF NOT CustRec.GET("Candidate No.") THEN
        BEGIN
         CashMgtSetup.GET;
         CashMgtSetup.TESTFIELD("Imprest Posting Group");
         CustRec."No.":="Candidate No.";
         CustRec.Name:="First Name"+' '+"Middle Name"+' '+"Last Name";
         CustRec."Customer Posting Group":=CashMgtSetup."Imprest Posting Group";
         CustRec.INSERT;
         EXIT(TRUE)
        END ELSE
         EXIT(FALSE);
    end;

    local procedure UpdateSearchName()
    var
        PrevSearchName: Code[250];
    begin
    end;

    local procedure SetSearchNameToFullnameAndInitials(): Code[250]
    begin
    end;

    procedure GetBankAccountNo(): Text
    begin
    end;

    procedure CheckBlockedEmployeeOnJnls(IsPosting: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetFullName(Employee: Record Employee; var NewFullName: Text[100]; var Handled: Boolean)
    begin
    end;

    local procedure CheckIfAnEmployeeIsLinkedToTheResource(ResourceNo: Code[20])
    var
        Employee: Record Employee;
    begin
    end;

    local procedure NameBreakdown()
    var
        NamePart: array[30] of Text[100];
        TempName: Text[250];
        FirstName250: Text[250];
        i: Integer;
        NoOfParts: Integer;
    begin
        TempName := "Full Names";
        WHILE STRPOS(TempName,' ') > 0 DO BEGIN
          IF STRPOS(TempName,' ') > 1 THEN BEGIN
            i := i + 1;
            NamePart[i] := COPYSTR(TempName,1,STRPOS(TempName,' ') - 1);
          END;
          TempName := COPYSTR(TempName,STRPOS(TempName,' ') + 1);
        END;
        i := i + 1;
        NamePart[i] := COPYSTR(TempName,1,MAXSTRLEN(NamePart[i]));
        NoOfParts := i;

        "First Name" := '';
        "Middle Name" := '';
        "Last Name" := '';
        FOR i := 1 TO NoOfParts DO
          IF (i = NoOfParts) AND (NoOfParts > 1) THEN
            "Last Name" := COPYSTR(NamePart[i],1,MAXSTRLEN("Last Name"))
          ELSE
            IF (i = NoOfParts - 1) AND (NoOfParts > 2) THEN
              "Middle Name" := COPYSTR(NamePart[i],1,MAXSTRLEN("Middle Name"))
            ELSE BEGIN
              FirstName250 := DELCHR("First Name" + ' ' + NamePart[i],'<',' ');
              "First Name" := COPYSTR(FirstName250,1,MAXSTRLEN("First Name"));
            END;
    end;

    trigger OnInsert()
    begin
        HumanResourcesSetup.GET;
          //HumanResourcesSetup.TESTFIELD(rec."Candida);
          Rec.TESTFIELD("Candidate No.");
          IF "Candidate No."='' THEN
          if "Candidate No." = '' then begin
              "No. Series" := Rec."Candidate No.";
              if NoSeriesMgt.AreRelated(Rec."Candidate No.", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Candidate No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(Rec."Candidate No.");
    end;

    trigger OnDelete()
    begin
        AlternativeAddr.SETRANGE("Employee No.","Candidate No.");
        AlternativeAddr.DELETEALL;

        EmployeeQualification.SETRANGE("Employee No.","Candidate No.");
        EmployeeQualification.DELETEALL;

        Relative.SETRANGE("Employee No.","Candidate No.");
        Relative.DELETEALL;

        EmployeeAbsence.SETRANGE("Employee No.","Candidate No.");
        EmployeeAbsence.DELETEALL;

        MiscArticleInformation.SETRANGE("Employee No.","Candidate No.");
        MiscArticleInformation.DELETEALL;

        ConfidentialInformation.SETRANGE("Employee No.","Candidate No.");
        ConfidentialInformation.DELETEALL;

        HumanResComment.SETRANGE("No.","Candidate No.");
        HumanResComment.DELETEALL;

        DimMgt.DeleteDefaultDim(DATABASE::Employee,"Candidate No.");
    end;

    trigger OnRename()
    begin
        //DimMgt.RenameDefaultDim(DATABASE::Employee,xRec."Candidate No.","Candidate No.");
        "Last Modified Date Time" := CURRENTDATETIME;

        UpdateSearchName;
    end;
}
