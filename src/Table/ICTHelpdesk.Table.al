table 56050 "ICT Helpdesk"
{
    LookupPageId = "Helpdesk request List";
    DrillDownPageId = "Helpdesk request List";

    fields
    {
        field(1; "Job No."; Code[20])
        {
            Caption = 'Issue No.';

            trigger OnValidate()
            begin
                /*
                Employee.RESET;
                Employee.SETFILTER(Employee."Emp UserID","Requesting Officer");

                IF Employee.FIND('-') THEN
                BEGIN
                  "Requesting Officer Name":=Employee."First Name" +' ' +Employee."Last Name";
                  Department:=Employee."Department Code";
                  Email:=Employee."Company E-Mail";
                  Phone:=Employee."Work Phone Number";
                  EXT :=Employee."Ext."
                END;

                DimValue.RESET;
                DimValue.SETFILTER(DimValue.Code,Department);
                DimValue.SETFILTER(DimValue."Global Dimension No.",'2');
                IF DimValue.FIND('-') THEN
                BEGIN
                  "Department Name":=DimValue.Name
                END;
                */
            end;
        }
        field(2; "Assigned To"; Code[50])
        {
            TableRelation = "ICT Officers Category Mapping".UserName;

            trigger OnValidate()
            begin
                BC14Compatibility.ValidateUserID("Assigned To");
                //BC14Compatibility.LookupUserID("Assigned To");

                IF UserSetup.GET("Assigned To") THEN BEGIN
                  HrLeave.RESET;
                  HrLeave.SETRANGE(HrLeave."Employee No",UserSetup."User Employee No.");
                  HrLeave.SETRANGE(HrLeave.Status,HrLeave.Status::Released);
                  HrLeave.SETFILTER(HrLeave."End Date",'>%1',TODAY);
                  IF HrLeave.FINDSET THEN BEGIN
                    ERROR('%1 is on leave until %2 please select another Employee',"Assigned To",HrLeave."End Date");
                    END;
                  END;
            end;
        }
        field(3; "Assigned Date"; Date)
        {
        }
        field(4; "Assigned Time"; Time)
        {
        }
        field(5; Department; Code[10])
        {
            TableRelation = "Responsibility Center"."Operating Unit Type" where("Operating Unit Type" = filter(Department));
            Editable = true;
        }
        field(6; "Department Name"; Text[50])
        {
        }
        field(7; "Physical Station"; Text[30])
        {
        }
        field(8; "Nature of Service"; Text[50])
        {
        }
        field(9; EXT; Code[10])
        {
        }
        field(10; "Requesting Officer"; Code[50])
        {
        }
        field(11; "Requesting Officer Name"; Text[50])
        {
        }
        field(12; Phone; Code[30])
        {
        }
        field(13; Email; Text[100])
        {
        }
        field(14; "Request Date"; Date)
        {
        }
        field(15; "Request Time"; Time)
        {
        }
        field(16; "Computer not Starting up"; Boolean)
        {
        }
        field(17; "Keyboard, Mouse Failure"; Boolean)
        {
        }
        field(18; "Printer Failure"; Boolean)
        {
        }
        field(19; "UPS Failure"; Boolean)
        {
        }
        field(20; "LCD /Monitor Failure"; Boolean)
        {
        }
        field(21; "Storage Device Failure"; Boolean)
        {
        }
        field(22; "Hardware Installation"; Boolean)
        {
        }
        field(23; "Others, specify HW"; Text[200])
        {
        }
        field(24; "Computer Running /Loading Slow"; Boolean)
        {
        }
        field(25; "Network Access Problems"; Boolean)
        {
        }
        field(26; "Antivirus Inefficiency"; Boolean)
        {
        }
        field(27; Applications; Boolean)
        {
        }
        field(28; "Software Installation"; Boolean)
        {
        }
        field(29; "Others, specify SW"; Text[200])
        {
        }
        field(30; Diagnosis; Text[250])
        {
        }
        field(31; "Action Taken"; Text[250])
        {
        }
        field(32; "Attended By"; Code[50])
        {
        }
        field(33; "Attended Date"; Date)
        {
        }
        field(34; "Attended Time"; Time)
        {
        }
        field(35; "Technical Staff Remarks"; Text[200])
        {
        }
        field(36; "Requesting Officer Remarks"; Text[200])
        {
        }
        field(37; "Attended by Name"; Text[50])
        {
        }
        field(38; Status; Option)
        {
            OptionCaption = ' ,Open,Pending,Assigned,Attended,Resolved,Closed,Escalated';
            OptionMembers = " ",Open,Pending,Assigned,Attended,Resolved,Closed,Escalated;
        }
        field(39; "No. Series"; Code[20])
        {
        }
        field(40; "ICT Issue Category"; Code[50])
        {
            TableRelation = "ICT Helpdesk Category";
            DataClassification = ToBeClassified;
        }
        field(41; "Escalated To"; Code[50])
        {
            TableRelation = "ICT Helpdesk Category"."Category Head";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                //BC14Compatibility.ValidateUserID("Escalated To");
            end;
        }
        field(42; "Escalated By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(43; "Escalated Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(44; "Escalated Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(45; "Requester Feedback"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(46; Reopened; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(47; "Reopened By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(48; "Feed Back Given"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(49; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            DataClassification = ToBeClassified;
        }
        field(50; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            DataClassification = ToBeClassified;
        }
        field(51; "Shortcut Dimension 1 Code"; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(52; "Region Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(53; "Constituency Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(54; "Description of the issue"; Text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(55; "Employee No"; Code[20])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Employee.RESET;
                Employee.SETRANGE("No.","Employee No");
                IF Employee.FINDSET THEN BEGIN
                  "Requesting Officer Name":=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name";
                "Global Dimension 1 Code":= Employee.Region;
                END;
            end;
        }
        field(56; "Ascalation Details"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(57; "Assigned To EmpNo"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(58; "Escalated To EmpNo"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(59; "Solved Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(60; "Ict Head Escalation"; Code[50])
        {
            TableRelation = "ICT Helpdesk Category"."Category Head";
            DataClassification = ToBeClassified;
        }
        field(61; "IT Escalation Details"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(62; "IT Escalation Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(63; "HelpDesk Category"; Code[30])
        {
            TableRelation = "ICT Helpdesk Category";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                TXT001: Label 'The category %1 has no officer assigned.Consult the System Administrator';
                ICTHelpdesk: Record "ICT Helpdesk Category";
            begin
                /*CategoryMapping.RESET;
                CategoryMapping.SETRANGE("Help Desk Category","HelpDesk Category");
                IF CategoryMapping.FINDFIRST THEN BEGIN
                  CategoryMapping.TESTFIELD(UserName);
                  "Assigned To":=CategoryMapping.UserName;
                  "Assigned To EmpNo":=CategoryMapping."Employee No";
                  "Assigned Date":=TODAY;
                  ICTHelpdesk.RESET;
                  ICTHelpdesk.SETRANGE(Code,"HelpDesk Category");
                  IF ICTHelpdesk.FINDFIRST THEN BEGIN
                    "Expected Resolution":=CURRENTDATETIME+ICTHelpdesk."Expected Duration"
                  END;
                   END ELSE
                  ERROR(TXT001,"HelpDesk Category");*/
                  CategoryMapping.RESET;
                CategoryMapping.SETRANGE("Help Desk Category","HelpDesk Category");
                IF CategoryMapping.FINDFIRST THEN BEGIN
                  CategoryMapping.TESTFIELD(UserName);
                  "Assigned To":=CategoryMapping.UserName;
                  "Assigned To EmpNo":=CategoryMapping."Employee No";
                  "Assigned Date":=TODAY;
                  ICTHelpdesk.RESET;
                  ICTHelpdesk.SETRANGE(Code,"HelpDesk Category");
                  IF ICTHelpdesk.FINDFIRST THEN BEGIN
                    "Expected Resolution":=CURRENTDATETIME+ICTHelpdesk."Expected Duration"
                  END;
                   END ELSE
                  ERROR(TXT001,"HelpDesk Category");
            end;
        }
        field(64; "Expected Resolution"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(65; "ICT Inventory"; Code[10])
        {
            TableRelation = if ("Shared Inventory" = const(false)) "ICT Inventory".Code where(Blocked = const(false), "Current Assigned Employee" = field("Employee No")) else if ("Shared Inventory" = const(true)) "ICT Inventory".Code where("Shared Inventory" = filter(true), Blocked = filter(false));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                ICTInventory.RESET;
                ICTInventory.SETRANGE(Code,"ICT Inventory");
                IF ICTInventory.FINDSET THEN
                 "ICT Inventory Name":=ICTInventory.Description;
            end;
        }
        field(66; "ICT Inventory Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(67; "Closed Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(68; "Closed Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(69; "Shared Inventory"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Job No.")
        {
            Clustered = true;
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        Employee: Record Employee;
        DimValue: Record "Dimension Value";
        NoSeriesMgt: Codeunit "No. Series";
        SalesSetup: Record "Sales & Receivables Setup";
        "user id": Record User;
        UserMngt: Codeunit "User Management";
        UserSetup: Record "User Setup";
        ObjRespCenter: Record "Responsibility Center";
        HrLeave: Record "HR Leave Application";
        CategoryMapping: Record "ICT Officers Category Mapping";
        ICTInventory: Record "ICT Inventory";

    trigger OnInsert()
    begin
        IF "Job No."= '' THEN BEGIN
          SalesSetup.GET;
          SalesSetup.TESTFIELD(SalesSetup."ICT Helpdesk Nos.");
          if "Job No." = '' then begin
              "No. Series" := SalesSetup."ICT Helpdesk Nos.";
              if NoSeriesMgt.AreRelated(SalesSetup."ICT Helpdesk Nos.", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Job No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(SalesSetup."ICT Helpdesk Nos.");
          END;

        //"Requesting Officer":=UPPERCASE(USERID);
        UserSetup.GET(USERID);

        IF UserSetup."Portal User" = FALSE THEN BEGIN

        UserSetup.RESET;
        UserSetup.SETRANGE(UserSetup."User ID",UPPERCASE(USERID));
        IF UserSetup.FIND('-') THEN
        BEGIN
          Employee.RESET;
          Employee.SETRANGE(Employee."No.",UserSetup."User Employee No.");
          IF Employee.FIND('-')THEN
          BEGIN
            "Requesting Officer":=UPPERCASE(USERID);
            "Employee No":=Employee."No.";
            "Requesting Officer Name":=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name";
            "Global Dimension 1 Code":=Employee."Global Dimension 1 Code";
            "Global Dimension 2 Code":=Employee."Global Dimension 2 Code";
             IF ObjRespCenter.GET(Employee."Department Code") THEN
            "Shortcut Dimension 1 Code":=ObjRespCenter.Name;
            Email:=Employee."Company E-Mail";
            //MESSAGE(Email);
            Phone:=Employee."Phone No.";
            EXT :=Employee."Ext.";
            //"Physical Station":=Employee.Station;
            "Request Date":=TODAY;
            "Request Time":=TIME;
          END;
        END;
        END;



        // DimValue.RESET;
        // DimValue.SETFILTER(DimValue.Code,Department);
        // DimValue.SETFILTER(DimValue."Global Dimension No.",'1');
        // IF DimValue.FIND('-') THEN
        // BEGIN
        //  "Region Name":=DimValue.Name
        // END;
        //
        // DimValue.RESET;
        // DimValue.SETFILTER(DimValue.Code,Department);
        // DimValue.SETFILTER(DimValue."Global Dimension No.",'2');
        // IF DimValue.FIND('-') THEN
        // BEGIN
        //  "Constituency Name":=DimValue.Name
        // END;
        //
        // DimValue.RESET;
        // DimValue.SETFILTER(DimValue.Code,Department);
        // DimValue.SETFILTER(DimValue."Global Dimension No.",'3');
        // IF DimValue.FIND('-') THEN
        // BEGIN
        //  "Department Name":=DimValue.Name;
        // END;
    end;
}
