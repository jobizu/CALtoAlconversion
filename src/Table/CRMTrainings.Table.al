table 69500 "CRM Trainings"
{
    // BC29: Page 'Missing Page 55635' is missing
    // LookupPageId = "Missing Page 55635";
    // BC29: Page 'Missing Page 55635' is missing
    // DrillDownPageId = "Missing Page 55635";

    fields
    {
        field(1; Code; Code[20])
        {

            trigger OnValidate()
            begin
                IF Code <> xRec.Code THEN BEGIN
                  SalesSetup.GET;
                  NoSeriesMgt.TestManual(SalesSetup."Training Nos");
                  "No. Series" := '';
                END;
            end;
        }
        field(2; Description; Text[200])
        {
        }
        field(3; "Start Date"; Date)
        {
        }
        field(4; "End Date"; Date)
        {
        }
        field(5; "Duration Units"; Option)
        {
            OptionMembers = Hours,Days,Weeks,Months,Years;
        }
        field(6; Duration; Decimal)
        {

            trigger OnValidate()
            begin
                /*BEGIN
                IF (Duration <> 0) AND ("Start Date" <> 0D) THEN

                "End Date" :=HRLeaveApp.DetermineLeaveReturnDate("Start Date",Duration);

                //---------------------------------------------------------
                "End Date":=CALCDATE('-1D',"End Date");
                mDay:=0;
                mDay:=DATE2DWY("End Date",1);
                IF mDay=6 THEN "End Date":=CALCDATE('+2D',"End Date");
                IF mDay=7 THEN "End Date":=CALCDATE('+1D',"End Date");
                //---------------------------------------------------------
                MODIFY;
                END;
                */
            end;
        }
        field(7; "Cost Of Training"; Decimal)
        {

            trigger OnValidate()
            begin
                /*IF Posted THEN BEGIN
                IF Duration <> xRec.Duration THEN BEGIN
                MESSAGE('%1','You cannot change the costs after posting');
                Duration := xRec.Duration;
                END
                END
                */
            end;
        }
        field(8; Location; Text[100])
        {
        }
        field(10; "Re-Assessment Date"; Date)
        {
        }
        field(12; "Need Source"; Option)
        {
            OptionCaption = 'Appraisal,Succesion,Training,Employee,Employee Skill Plan';
            OptionMembers = Appraisal,Succesion,Training,Employee,"Employee Skill Plan";
        }
        field(13; Provider; Code[20])
        {
            TableRelation = Vendor."No.";

            trigger OnValidate()
            begin
                /*Vend.RESET;
                Vend.SETRANGE(Vend."No.",Provider);
                IF Vend.FIND('-') THEN BEGIN
                   "Provider Name":=Vend.Name;
                END;
                */
            end;
        }
        field(15; Posted; Boolean)
        {
            Editable = false;
        }
        field(16; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';
        }
        field(17; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';
        }
        field(18; Closed; Boolean)
        {
            Editable = false;
        }
        field(19; "Qualification Code"; Code[20])
        {

            trigger OnValidate()
            begin
                /*HRQualifications.SETRANGE(HRQualifications.Code,"Qualification Code");
                IF HRQualifications.FIND('-') THEN
                "Qualification Description":=HRQualifications.Description;*/
            end;
        }
        field(20; "Qualification Type"; Code[30])
        {
            NotBlank = true;
        }
        field(21; "Qualification Description"; Text[80])
        {
        }
        field(22; "Training Applicants"; Integer)
        {
            FieldClass = Normal;
        }
        field(23; "Training Applicants (Passed)"; Integer)
        {
            FieldClass = Normal;
        }
        field(24; "Training Applicants (Failed)"; Integer)
        {
            FieldClass = Normal;
        }
        field(25; "Provider Name"; Text[50])
        {
        }
        field(26; "Job id"; Code[50])
        {
        }
        field(27; "Responsibility Center"; Code[10])
        {
            TableRelation = "Responsibility Center".Code where("Global Dimension 2 Code" = field("Global Dimension 2 Code"));
        }
        field(28; "No. Series"; Code[20])
        {
        }
        field(29; Status; Option)
        {
            OptionCaption = 'Open,Pending,Approved,Rejected';
            OptionMembers = Open,Pending,Approved,Rejected;
        }
        field(30; "Training Status"; Option)
        {
            OptionCaption = 'Open,Closed';
            OptionMembers = Open,Closed;
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    var
        SalesSetup: Record "Crm General Setup.";
        NoSeriesMgt: Codeunit "No. Series";

    trigger OnInsert()
    begin
        IF Code = '' THEN BEGIN
          SalesSetup.GET;
          SalesSetup.TESTFIELD(SalesSetup."Training Nos");
          if Code = '' then begin
              "No. Series" := SalesSetup."Training Nos";
              if NoSeriesMgt.AreRelated(SalesSetup."Training Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              Code := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(SalesSetup."Training Nos");
        END;
    end;
}
