tableextension 50003 "Customer Ext" extends Customer
{
    fields
    {
        field(50000; "Account Type"; Option)
        {
            OptionMembers = " ","Travel Advance",Partner,"Staff Advance",Others;

            trigger OnValidate()
            begin
                //Prevent Changing once entries exist
                //TestNoEntriesExist(FIELDCAPTION("Account Type"));
            end;
        }
        field(50001; "Staff No."; Code[20])
        {

            trigger OnValidate()
            begin
                /*  EmployeeRec.RESET;
                  EmployeeRec.GET("Staff No.");
                  "Job Title":= EmployeeRec."Job Title";
                  "Job Description":= EmployeeRec."Job Specification";
                  "Job Group":= EmployeeRec.Grade;
                  "Position code":= EmployeeRec."Position Code";
                  "Position Name":= EmployeeRec."Position Name";
                  */
            end;
        }
        field(50002; "Shortcut Dimension 3 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
            Caption = 'Global Dimension 3 Code';
            CaptionClass = '1,1,3';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(3,"Shortcut Dimension 3 Code");
            end;
        }
        field(50003; "Shortcut Dimension 4 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4));
            Caption = 'Global Dimension 4 Code';
            CaptionClass = '1,1,4';

            trigger OnValidate()
            begin
                ////ValidateShortcutDimCode(4,"Shortcut Dimension 4 Code");
            end;
        }
        field(50004; "Shortcut Dimension 5 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5));
            Caption = 'Global Dimension 5 Code';
            CaptionClass = '1,1,5';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(5,"Shortcut Dimension 5 Code");
            end;
        }
        field(50005; "Job Title"; Code[20])
        {
        }
        field(50006; "Job Group"; Text[50])
        {
        }
        field(50007; "Job Description"; Text[50])
        {
        }
        field(50008; "Job Group Name"; Text[50])
        {
        }
        field(50009; "Position code"; Code[20])
        {
        }
        field(50010; "Position Name"; Text[30])
        {
        }
        field(50011; "Imprest Balance Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" where("Customer No." = field("No."), "Currency Code" = field("Currency Filter"), "Document Type" = filter(Invoice)));
        }
        field(50021; "Bank Account Number"; Code[100])
        {
        }
        field(50022; "Bank Branch"; Code[100])
        {
            TableRelation = "Employee Bank AccountX"."Bank Branch No." where(Code = field("Employee's Bank"));
        }
        field(56000; Type; Option)
        {
            OptionCaption = 'Person,Company';
            OptionMembers = Person,Company;
            Description = 'Person/Company';
        }
        field(56001; "Customer Category"; Code[20])
        {
            TableRelation = "Applicant category setup";
            Caption = 'Applicant Category';
            Description = 'Customer/Author/Publisher/Licensee';
        }
        field(56002; "Customer Type"; Option)
        {
            Caption = 'Applicant Type';
            OptionCaption = 'Customer,Copyright Applicant';
            OptionMembers = " ",Trade,Student,Funder;
            Description = 'Customer/Applicant';
        }
        field(56003; "Company Reg No"; Code[20])
        {
        }
        field(56004; "ID. No."; Code[20])
        {
        }
        field(56005; "P.I.N"; Code[11])
        {

            trigger OnValidate()
            begin
                /*
                IF "P.I.N"<>'' THEN BEGIN
                StrPIN:=COPYSTR("P.I.N",1,11);

                IF STRLEN("P.I.N")<>11 THEN BEGIN
                ERROR('Invalid PIN number. Please enter the correct PIN number.');
                END;
                END;

                mystr:="P.I.N";
                  i := 1;
                  WHILE (mystr[i] IN ['0'..'9']) AND (i<= STRLEN(mystr)) DO
                    i := i+1;

                   j := 1;
                  WHILE (mystr[j] IN ['0'..'9']) AND (j<= STRLEN(mystr)) DO
                    j := j+1;


                      IF (i<>1) AND (i<>11) THEN
                  ERROR('P.I.N Must Start & End with character');
                      {IF j<>11 THEN
                  ERROR('P.I.N Must Start & End with character');}
                  */
            end;
        }
        field(56006; Title; Code[20])
        {
            TableRelation = Salutation.Code;
        }
        field(56007; Status; Option)
        {
            OptionCaption = 'Open,Pending,Approved';
            OptionMembers = Open,Pending,Approved;
        }
        field(69010; "Employee's Bank"; Code[100])
        {
            TableRelation = "Employee Bank AccountX";
        }
        field(69016; "Bank Name"; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Employee Bank AccountX"."Bank Name" where(Code = field("Employee's Bank"), "Bank Branch No." = field("Bank Branch")));
            Editable = false;
        }
        field(69017; "Bank Branch Name"; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Employee Bank AccountX"."Branch Name" where("Bank Branch No." = field("Bank Branch"), Code = field("Employee's Bank")));
            Editable = false;
        }
        field(69018; Imprests; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Payments where("Document Type" = const(Imprest), "Account No." = field("No.")));
        }
        field(69019; Surrenders; Integer)
        {
        }
        field(69020; "First Name"; Text[50])
        {
        }
        field(69021; "Middle Name"; Text[50])
        {
        }
        field(69022; "Last Name"; Text[50])
        {
        }
        field(69023; "Physical Location"; Text[250])
        {
        }
        field(69024; "Funding Class"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Trade,Grant,Student,Others';
            OptionMembers = Trade,Grant,Student,Others;
        }
    }
}
