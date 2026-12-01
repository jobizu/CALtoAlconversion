table 59003 "Transport Requisition"
{

    fields
    {
        field(1; "Transport Requisition No"; Code[20])
        {
        }
        field(2; Commencement; Text[30])
        {
        }
        field(3; Destination; Text[30])
        {
        }
        field(4; "Vehicle Allocated"; Code[20])
        {
            TableRelation = "Fleet Vehicles."."Registration No.";
        }
        field(5; "Driver Allocated"; Code[20])
        {
            TableRelation = "Vehicle Drivers".Driver;

            trigger OnValidate()
            begin
                 drivers.RESET;
                 drivers.SETRANGE(drivers.Driver,"Driver Allocated");
                 IF drivers.FIND('-') THEN
                // "Driver Name":=HrEmployee."First Name"+' '+HrEmployee."Middle Name"+' '+HrEmployee."Last Name";
                "Driver Name":=drivers."Driver Name";
                "Vehicle Allocated by":=USERID;
            end;
        }
        field(6; "Requested By"; Code[50])
        {
            TableRelation = "User Setup";
        }
        field(7; "Date of Request"; Date)
        {

            trigger OnValidate()
            begin
                IF "Date of Request" < TODAY THEN
                ERROR('Date requested can not be less than today');
            end;
        }
        field(8; "Vehicle Allocated by"; Code[30])
        {
        }
        field(9; "Opening Odometer Reading"; Decimal)
        {
            DecimalPlaces = 0 : 0;
        }
        field(10; Status; Option)
        {
            OptionMembers = Open,"Pending Approval",Approved,Rejected,Cancelled,Closed;
        }
        field(13; "Date of Trip"; Date)
        {

            trigger OnValidate()
            begin


                  IF "Date of Trip" < TODAY THEN
                ERROR('Date requested can not be less than today');

                 IF "Date of Trip" < "Date of Request"  THEN
                ERROR('Date of Trip can not be less than Date of Requested');
            end;
        }
        field(14; "Purpose of Trip"; Text[250])
        {
        }
        field(60; "No. Series"; Code[20])
        {
            Description = 'Stores the number series in the database';
        }
        field(61; Comments; Text[250])
        {
        }
        field(62; Department; Code[20])
        {
        }
        field(63; "Driver Name"; Text[100])
        {
        }
        field(64; "Responsibility Center"; Code[10])
        {
            TableRelation = "Responsibility Center";
            Caption = 'Responsibility Center';

            trigger OnValidate()
            begin

                /*TESTFIELD(Status,Status::Open);
                IF NOT UserMgt.CheckRespCenter(1,Department) THEN
                  ERROR(
                    Text001,
                    RespCenter.TABLECAPTION,UserMgt.GetPurchasesFilter); */
            end;
        }
        field(65; "Loaded to WorkTicket"; Boolean)
        {
        }
        field(66; "Time out"; Time)
        {
        }
        field(67; "Time In"; Time)
        {
        }
        field(68; "Journey Route"; Text[250])
        {
        }
        field(69; "Time Requested"; Time)
        {
        }
        field(70; "Closing Odometer Reading"; Decimal)
        {
            DecimalPlaces = 0 : 0;
        }
        field(71; "Work Ticket No"; Code[20])
        {
            TableRelation = "Dialy Work Ticket Header"."Daily Work Ticket" where(Status = const(Approved));
        }
        field(72; "No of Days Requested"; Integer)
        {
        }
        field(73; "Authorized  By"; Text[30])
        {
        }
        field(74; Position; Text[30])
        {
        }
        field(75; "User Id"; Code[100])
        {
        }
        field(76; "Added On"; DateTime)
        {
        }
        field(77; HOD; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70014; "Department Code"; Code[30])
        {
            Enabled = false;
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Department), "Direct Reports To" = field("Directorate Code"));
            DataClassification = ToBeClassified;
        }
        field(70018; "Directorate Code"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Directorate));
            DataClassification = ToBeClassified;
        }
        field(70019; Division; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const("Division/Section"), "Direct Reports To" = field("Department Code"));
            DataClassification = ToBeClassified;
        }
        field(70020; "Employee No"; Code[20])
        {
            TableRelation = Employee;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Transport Requisition No")
        {
            Clustered = true;
        }
    }

    var
        FltMgtSetup: Record "Fleet Management Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Text0001: Label 'You cannot modify an Approved or Closed Record';
        HrEmployee: Record Employee;
        UserMgt: Codeunit "User Management";
        Text001: Label 'Your identification is set up to process from %1 %2 only.';
        RespCenter: Record "Responsibility Center";
        drivers: Record "Vehicle Drivers";

    trigger OnInsert()
    begin
        IF "Transport Requisition No" = '' THEN BEGIN
             FltMgtSetup.GET;
             FltMgtSetup.TESTFIELD(FltMgtSetup."Transport Req No");
             if "Transport Requisition No" = '' then begin
                 "No. Series" := FltMgtSetup."Transport Req No";
                 if NoSeriesMgt.AreRelated(FltMgtSetup."Transport Req No", xRec."No. Series") then
                     "No. Series" := xRec."No. Series";
                 "Transport Requisition No" := NoSeriesMgt.GetNextNo("No. Series", 0D);
             end else
                 NoSeriesMgt.TestManual(FltMgtSetup."Transport Req No");
             END;
             "User Id":= USERID;
             "Added On":= CURRENTDATETIME;

        //added on 28/06/2019 to add the HOD
        HrEmployee.RESET;
        HrEmployee.SETRANGE("User ID","User Id");
        IF HrEmployee.FINDSET THEN
        BEGIN
          HOD := HrEmployee.HOD;
          "Directorate Code":=HrEmployee."Directorate Code";
          "Department Code":=HrEmployee."Department Code";
          Division:=HrEmployee.Division;
          "Employee No" := HrEmployee."No.";
        END;
        //
    end;

    trigger OnModify()
    begin
        /*IF (Status=Status::Approved) OR (Status=Status::Approved) THEN
           ERROR(Text0001);*/
    end;
}
