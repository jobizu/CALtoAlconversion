table 70217 "Finance Evaluation Line"
{

    fields
    {
        field(1; "Document ID"; Code[20])
        {
            TableRelation = "Bid Evaluation Register".Code;
            DataClassification = ToBeClassified;
        }
        field(3; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Store Requisition,Purchase Requisition,,,,,,IEC Materials';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","Store Requisition","Purchase Requisition"," ","  ","   ","    ","     ","IEC Materials";
        }
        field(4; "No."; Code[20])
        {
            TableRelation = "Purchase Header"."No.";
            DataClassification = ToBeClassified;
        }
        field(5; "Bidder No"; Code[20])
        {
            TableRelation = Vendor;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Vend.RESET;
                Vend.SETRANGE("No.","Bidder No");
                IF Vend.FINDSET THEN BEGIN
                  "Bidder Name":=Vend.Name;
                  END;
            end;
        }
        field(6; "Bidder Name"; Text[80])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7; "Invitation For Supply No"; Code[20])
        {
            TableRelation = "Standard Purchase Code";
            DataClassification = ToBeClassified;
        }
        field(8; "Bid Currency Code"; Code[20])
        {
            TableRelation = Currency.Code;
            DataClassification = ToBeClassified;
        }
        field(18; "Preliminary Evaluation Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Responsive Bid"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Responsive Bid (Preliminary Evaluation)';
            Description = 'Responsive Bid (Preliminary Evaluation)';
        }
        field(20; "Technical Evaluation Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Weighted Tech Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(22; "Passed Tech Evaluation"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Tech Evaluation Ranking"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(24; "Read-out Bid Price (A)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Final Evaluated Bid Price (I=F+G+H)';

            trigger OnValidate()
            begin

                "Final Evaluated Bid Price":="Read-out Bid Price (A)";
            end;
        }
        field(25; "Financial Evaluation Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(26; "Weighted Financial Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 20;
        }
        field(27; "Financial Evaluation Ranking"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(28; "Aggregate Weighted Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(29; "Aggregate Ranking"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(30; "Arithmetic Corrections (B)"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Corrected Bid Price":="Read-out Bid Price (A)"+"Arithmetic Corrections (B)";
                "Final Evaluated Bid Price":="Corrected Bid Price";
            end;
        }
        field(31; "Corrected Bid Price"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(32; "Final Evaluated Bid Price"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(33; "Evaluation Committee Remarks"; Text[250])
        {
            DataClassification = ToBeClassified;
            Caption = 'Evaluation Committee Remarks (Financial Evaluation)';
        }
        field(34; "Evaluation Committee Recomm"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Award,Unsuccesful';
            OptionMembers = " ",Award,Unsuccesful;
            Description = 'Evaluation Committee Recommendation';
        }
        field(35; "Final Tender Outcome"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Awarded,Unsuccesful,Canceled';
            OptionMembers = " ",Awarded,Unsuccesful,Canceled;
        }
        field(59; "Unconditional Discount % (D)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(60; "Unconditional Disc Amount (E)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Unconditional Discount Amount (E)';
            Description = 'Unconditional Discount Amount (E)';
        }
        field(61; "Corrected & Disc Bid Price"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Corrected & Discounted Bid Price (F=C-E)';
            Description = 'Corrected & Discounted Bid Price (F=C-E)';
        }
        field(62; "Any Additional Adjustments (G)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(63; "Any Priced Deviations (H))"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document ID", "Document Type", "No.")
        {
            Clustered = true;
        }
    }

    var
        Vend: Record Vendor;
}
