table 70116 "Vendor Debarment Voucher"
{

    fields
    {
        field(1; "Document No"; Code[30])
        {
            DataClassification = ToBeClassified;
            Description = 'Linked to Vendor Debarment & Vendor Reinstatement Voucher No. Series';

            trigger OnValidate()
            begin
                IF "Document No"<>'' THEN
                  BEGIN
                    IF "Document Type"="Document Type"::Debarment THEN BEGIN
                    ProcurementSetup.TESTFIELD("Vendor Debarment No. series");
                    NoMgt.TestManual(ProcurementSetup."Vendor Debarment No. series");
                     "No. Series":=''
                    END ELSE BEGIN
                    ProcurementSetup.TESTFIELD("Vendor Reinstatement Nos");
                    NoMgt.TestManual(ProcurementSetup."Vendor Reinstatement Nos");
                    "No. Series":=''
                      END;
                END;
            end;
        }
        field(2; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Debarment,Reinstatement';
            OptionMembers = Debarment,Reinstatement;
            Description = 'This field shall have different captions on Debarment ("Blacklisted By") or Reinstatement ("Reinstated By) vouchers';
        }
        field(3; "Source Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Internal(Procuring Entity),Procurement Regulator,External 3rd Party';
            OptionMembers = " ","Internal(Procuring Entity)","Procurement Regulator","External 3rd Party";
        }
        field(4; Description; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "External Document No"; Code[30])
        {
            DataClassification = ToBeClassified;
            Description = 'For external references such as Memo etc';
        }
        field(7; "Approval Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
            Editable = false;
        }
        field(8; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(10; "Created Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(11; "Created Time"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(12; "No. Series"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(36; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            Caption = 'Department';
            CaptionClass = '1,1,1';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,"Global Dimension 1 Code");

                /*PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");

                IF PurchaseReqDet.FIND('-') THEN BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 1 Code":="Global Dimension 1 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;
                END;

                PurchaseReqDet.VALIDATE(PurchaseReqDet."No."); */
            end;
        }
        field(37; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            Caption = 'Global Dimension 1 Code';
            CaptionClass = '1,1,2';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,"Global Dimension 1 Code");

                /*PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");

                IF PurchaseReqDet.FIND('-') THEN  BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 2 Code":="Global Dimension 2 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;
                 END;*/
            end;
        }
        field(38; "Global Dimension 3 Code"; Code[20])
        {
            Caption = 'Global Dimension 3 Code';
            CaptionClass = '1,2,3';

            trigger OnValidate()
            begin
                Dimen:="Global Dimension 3 Code";
                Dimen:=COPYSTR(Dimen, 1, 3);
                "Global Dimension 2 Code":=Dimen;
                Dimens:="Global Dimension 3 Code";
                Dimens:=COPYSTR(Dimens, 1 , 1);
                "Global Dimension 1 Code":=Dimens;
            end;
        }
        field(480; "Dimension Set ID"; Integer)
        {
            TableRelation = "Dimension Set Entry";
            DataClassification = ToBeClassified;
            Caption = 'Dimension Set ID';
            Editable = false;

            trigger OnValidate()
            begin
                DimMgt.UpdateGlobalDimFromDimSetID("Dimension Set ID","Global Dimension 1 Code","Global Dimension 2 Code");
            end;

            trigger OnLookup()
            begin
                ShowDocDim;
            end;
        }
    }
    keys
    {
        key(Key1; "Document No", "Document Type")
        {
            Clustered = true;
        }
    }

    var
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
        DimMgt: Codeunit DimensionManagement;
        Dimen: Text;
        Dimens: Text;

    procedure ShowDocDim()
    var
        OldDimSetID: Integer;
    begin
        OldDimSetID := "Dimension Set ID";
        "Dimension Set ID" :=
          DimMgt.EditDimensionSet2(
            "Dimension Set ID",STRSUBSTNO('%1 %2',"Document Type","Document No"),
            "Global Dimension 1 Code","Global Dimension 2 Code");

        /*IF OldDimSetID <> "Dimension Set ID" THEN BEGIN
          MODIFY;
          IF PurchLinesExist THEN
            UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;*/
    end;

    trigger OnInsert()
    begin
        IF "Document No"='' THEN BEGIN
        ProcurementSetup.GET;
          IF "Document Type"="Document Type"::Debarment THEN BEGIN
        ProcurementSetup.TESTFIELD("Vendor Debarment No. series");
        if "Document No" = '' then begin
            "No. Series" := ProcurementSetup."Vendor Debarment No. series";
            if NoMgt.AreRelated(ProcurementSetup."Vendor Debarment No. series", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            "Document No" := NoMgt.GetNextNo("No. Series", 0D);
        end else
            NoMgt.TestManual(ProcurementSetup."Vendor Debarment No. series");
        END ELSE BEGIN
          ProcurementSetup.TESTFIELD("Vendor Reinstatement Nos");
        if "Document No" = '' then begin
            "No. Series" := ProcurementSetup."Vendor Reinstatement Nos";
            if NoMgt.AreRelated(ProcurementSetup."Vendor Reinstatement Nos", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            "Document No" := NoMgt.GetNextNo("No. Series", 0D);
        end else
            NoMgt.TestManual(ProcurementSetup."Vendor Reinstatement Nos");
        END;
        END;

        "Created By":=USERID;
        "Created Date":=TODAY;
        "Created Time":=TIME;
    end;
}
