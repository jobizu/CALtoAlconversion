tableextension 50088 "Standard Vendor Purchase C Ext" extends "Standard Vendor Purchase Code"
{
    fields
    {
        field(50019; "IFS Code"; Code[20])
        {
            // Field ID 19 in the C/AL database (outside the extension ID range).
            TableRelation = "Standard Purchase Code".Code;
            DataClassification = ToBeClassified;
        }
        field(50020; "Bid No."; Code[20])
        {
            // Field ID 20 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50021; "Vendor Name"; Text[100])
        {
            // Field ID 21 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50022; "Primary Email"; Text[80])
        {
            // Field ID 22 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Description = 'Linked to Vendor.Primary Email (It shall be used for vendor communications during the bidding process)';
        }
        field(50023; "Positive Intent To Bid"; Boolean)
        {
            // Field ID 23 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Description = 'This field is updated based on the invited bidder''s acknowledgement of their intent to participate in the IFS';
        }
        field(50024; "Invitation Email Sent"; Boolean)
        {
            // Field ID 24 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50025; "Date/Time Notified"; DateTime)
        {
            // Field ID 25 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50026; "No. of Posted Addendum Notices"; Integer)
        {
            // Field ID 26 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50027; "Posted Addendum Notice No."; Code[20])
        {
            // Field ID 27 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Description = 'Last Posted Addendum Notice No.';
        }
        field(50028; "Bid Currency Code"; Code[20])
        {
            // Field ID 28 in the C/AL database (outside the extension ID range).
            TableRelation = Currency.Code;
            DataClassification = ToBeClassified;
        }
        field(50029; "Sealed Bids (Technical)"; Boolean)
        {
            // Field ID 29 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50030; "Sealed Bids (Financial)"; Boolean)
        {
            // Field ID 30 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50031; "Prebid Register No."; Code[20])
        {
            // Field ID 31 in the C/AL database (outside the extension ID range).
            TableRelation = "IFS Prebid Register".Code;
            DataClassification = ToBeClassified;
        }
        field(50032; "Prebid Meeting Date"; Date)
        {
            // Field ID 32 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50033; "Bid Opening Register No."; Code[10])
        {
            // Field ID 33 in the C/AL database (outside the extension ID range).
            TableRelation = "Bid Opening Register".Code;
            DataClassification = ToBeClassified;
            Caption = 'Bid Opening Register No.  (Technical)';
            Description = 'Bid Opening Register No.  (Technical)';
        }
        field(50034; "Bid Opening Date (Technical)"; Date)
        {
            // Field ID 34 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50035; "Late Bid (Opening Stage)"; Boolean)
        {
            // Field ID 35 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50036; "Withdrawn Bid (Opening Stage)"; Boolean)
        {
            // Field ID 36 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50037; "Bid Withdrawal Notice No"; Code[20])
        {
            // Field ID 37 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50038; "Modified Bid (Opening Stage)"; Boolean)
        {
            // Field ID 38 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50039; "Bid Opening Result"; Text[80])
        {
            // Field ID 39 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50040; "Bid Opening Committee Remarks"; Text[100])
        {
            // Field ID 40 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50041; "Preliminary Evaluation Reg"; Code[20])
        {
            // Field ID 41 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Preliminary Evaluation Register No.';
            Description = 'Preliminary Evaluation Register No.';
        }
        field(50042; "Preliminary Evaluation Date"; Date)
        {
            // Field ID 42 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50043; "Preliminary Evaluation Outcome"; Text[80])
        {
            // Field ID 43 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50044; "Preminary Evaluation Committee"; Text[100])
        {
            // Field ID 44 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Evaluation Committee Remarks (Preminary Evaluation)';
            Description = 'Evaluation Committee Remarks (Preminary Evaluation)';
        }
        field(50045; "Technical Evaluation Reg"; Code[10])
        {
            // Field ID 45 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Description = 'Technical Evaluation Register No.';
        }
        field(50046; "Technical Evaluation Date"; Date)
        {
            // Field ID 46 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50047; "Min Weighted Tech Pass Score %"; Decimal)
        {
            // Field ID 47 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Description = 'Minimum Weighted Tech Pass Score %';
        }
        field(50048; "Weighted Technical  Score %"; Decimal)
        {
            // Field ID 48 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50049; "Technical Evaluation  Outcome"; Text[250])
        {
            // Field ID 49 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50050; "Evaluation Committee Rem"; Text[250])
        {
            // Field ID 50 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Evaluation Committee Remarks (Technical Evaluation)';
            Description = 'Evaluation Committee Remarks (Technical Evaluation)';
        }
        field(50051; "Technical Evaluation Committee"; Code[20])
        {
            // Field ID 51 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50052; "Bid Opening Finance Register"; Code[20])
        {
            // Field ID 52 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Bid Opening Register No.  (Financial)';
            Description = 'Bid Opening Register No.  (Financial)';
        }
        field(50053; "Bid Opening Date (Financial)"; Date)
        {
            // Field ID 53 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50054; "Financial Eval Register No"; Code[20])
        {
            // Field ID 54 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Financial Evaluation Register No';
            Description = 'Financial Evaluation Register No';
        }
        field(50055; "Financial Evaluation Date"; Date)
        {
            // Field ID 55 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50056; "Read-out Bid Price (A)"; Decimal)
        {
            // Field ID 56 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50057; "Arithmetic Corrections (B)"; Decimal)
        {
            // Field ID 57 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50058; "Corrected Bid Price (C=A+B)"; Decimal)
        {
            // Field ID 58 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50059; "Unconditional Discount % (D)"; Decimal)
        {
            // Field ID 59 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50060; "Unconditional Disc Amount (E)"; Decimal)
        {
            // Field ID 60 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Unconditional Discount Amount (E)';
            Description = 'Unconditional Discount Amount (E)';
        }
        field(50061; "Corrected & Disc Bid Price"; Decimal)
        {
            // Field ID 61 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Corrected & Discounted Bid Price (F=C-E)';
            Description = 'Corrected & Discounted Bid Price (F=C-E)';
        }
        field(50062; "Any Additional Adjustments (G)"; Decimal)
        {
            // Field ID 62 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50063; "Any Priced Deviations (H))"; Decimal)
        {
            // Field ID 63 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50064; "Final Evaluated Bid Price"; Decimal)
        {
            // Field ID 64 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Final Evaluated Bid Price (I=F+G+H)';
            Description = 'Final Evaluated Bid Price (I=F+G+H)';
        }
        field(50066; "Weighted Financial Score %"; Decimal)
        {
            // Field ID 66 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50067; "Financial Evaluation Ranking"; Code[30])
        {
            // Field ID 67 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50068; "Financial Evaluation Comm Rem"; Text[250])
        {
            // Field ID 68 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Caption = 'Evaluation Committee Remarks (Financial Evaluation)';
            Description = 'Evaluation Committee Remarks (Financial Evaluation)';
        }
        field(50069; "Aggregate Weighted Score %"; Decimal)
        {
            // Field ID 69 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50070; "Evaluation Committee Recomm"; Option)
        {
            // Field ID 70 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            OptionCaption = ',Award,Unsuccesful';
            OptionMembers = " ",Award,Unsuccesful;
            Description = 'Evaluation Committee Recommendation';
        }
        field(50071; "Final Evaluation Report"; Code[20])
        {
            // Field ID 71 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50072; "Final Evaluation Date"; Date)
        {
            // Field ID 72 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50073; "Professional Opion ID"; Code[20])
        {
            // Field ID 73 in the C/AL database (outside the extension ID range).
            TableRelation = "Bid Tabulation Header".Code;
            DataClassification = ToBeClassified;
        }
        field(50074; "Professional Opion Date"; Date)
        {
            // Field ID 74 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50075; "Due Dilgence Date"; Date)
        {
            // Field ID 75 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
        field(50076; "Due Diligence Rating"; Code[20])
        {
            // Field ID 76 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            Description = 'Due Diligence Assessment Rating';
        }
        field(50077; "Due Diligence Report ID"; Option)
        {
            // Field ID 77 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
            OptionCaption = ',Pass,Fail';
            OptionMembers = " ",Pass,Fail;
        }
        field(50078; "Due Diligence Voucher"; Code[20])
        {
            // Field ID 78 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
    }
}
