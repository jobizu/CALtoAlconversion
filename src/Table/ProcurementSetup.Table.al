table 70060 "Procurement Setup"
{

    fields
    {
        field(1; "Primary Key"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Procurement Class"; Code[20])
        {
            TableRelation = "Procurement Classes".Code;
            DataClassification = ToBeClassified;
        }
        field(3; "Procument Plan Nos"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Caption = 'Procument Plan Nos';
        }
        field(4; "Request for Quotation Nos."; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Description = 'RFQ No. Series';
        }
        field(5; "Request for Proposals Nos."; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(6; "ITT No. Series"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Description = 'ITT No. Series';
        }
        field(7; "EOI No. Series"; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(8; "Direct Prcmnt Nos"; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(9; "Low Value Purchase No. Series"; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Description = 'Low Value Purchase No. Series';
        }
        field(10; "Specially Permitted Prcmnt Nos"; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(11; "Purchase Req No"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(12; "Effective Procurement Plan"; Code[10])
        {
            TableRelation = "Procurement Plan".Code;
            DataClassification = ToBeClassified;
        }
        field(13; "Standing Proc Committee  No."; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Description = 'Standing Proc Committee  No. Series';
        }
        field(14; "Contract Nos"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(15; "Legal Dept Code"; Code[50])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            DataClassification = ToBeClassified;
            Caption = 'Legal Department Code';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(2,"Global Dimension 2 Code");
            end;
        }
        field(16; "Tender Documents Path"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "RFP Documents Path"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(18; "RFQ Documents Path"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Direct Documents Path"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(20; "IFS Tender Committee No."; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Description = 'IFS Tender Committee Appointment No. Series';
        }
        field(21; "Current Year"; Code[20])
        {
            TableRelation = "G/L Budget Name";
            DataClassification = ToBeClassified;
        }
        field(22; "Asset Disposal Nos"; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(23; "Special RFQ Prcmnt Nos"; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(24; "Default Proc Email Contact"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(25; "IFT Nos"; Code[100])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(26; "IFP Nos."; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(27; "Bid Req Template No. Series"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Description = 'Bid Req Template No. Series';
        }
        field(28; "Default IFP Bid Charge Code"; Code[20])
        {
            TableRelation = "Bid Charges Schedule";
            DataClassification = ToBeClassified;
            Description = '[Linked to Bid Charge Code Table. The default charge code is defined here; when the user raises an IFP, the system shall pick the default charge code and insert the amount to be charged for each setup of bid]';
        }
        field(29; "Local Vendor Country Code"; Code[20])
        {
            TableRelation = "Country/Region";
            DataClassification = ToBeClassified;
            Description = 'Country code that the system shall use to determine Local or Foreign Suppliers';
        }
        field(30; "Display Scoring Criteria"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'When this is enabled, all Solicitation documents such as IFP, RFQ, RFP etc that have an assigned Scoring Template shall support access/display of the scoring criteria within the vendor portal';
        }
        field(31; "Default Bid Security %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
            Description = 'It shall be used to compute the Bid Security under IFS';
        }
        field(32; "Default Performance Security %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
            Description = 'Default % for Performance Security that shall be picked on IFS';
        }
        field(33; "Default Advance Pay Security %"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Default Advance Payment Security %';
            MinValue = 0;
            MaxValue = 100;
            Description = 'Default % for Advance Payment Security that shall be picked on IFS';
        }
        field(34; "Special Grp Bid Waiver"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Special Group Bid Security Waiver';
            Description = 'It shall be inherited as the default setup on all IFSs';
        }
        field(35; "Special Grp Performance Waiver"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Special Group Performance Security Waiver';
            Description = 'Used to indicate Performance security waiver rules for valid Special Group Vendors (e.g. Women, Youth, PWDs etc). The default setup is inherited across all the IFSs but the user can amend on a case by case basis';
        }
        field(36; "Tender Validity Duration"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Default Tender Validity Duration';
            Description = 'Default Tender Validity Duration that shall be picked by the IFS';
        }
        field(37; "Bid Security Validity(After)"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Bid Security Validity (After Tender Validity)';
            Description = 'Default duration for the extra days that all bid securities should include beyond the Tender validity period';
        }
        field(38; "Goods Supply Insurance Type"; Code[30])
        {
            TableRelation = "Insurance Type".Code;
            DataClassification = ToBeClassified;
            Caption = 'Default Goods Supply Insurance Type';
            Description = 'Linked to Insurance Types Table. It is used to define the default Insurance Type that shall be picked by the IFS in case insurance policy cover is a requireemnt for all biddders';
        }
        field(39; "Works Supply Insurance Type"; Code[30])
        {
            TableRelation = "Insurance Type".Code;
            DataClassification = ToBeClassified;
            Caption = 'Default Works Supply Insurance Type';
            Description = 'Linked to Insurance Types Table. It is used to define the default Insurance Type that shall be picked by the IFS in case insurance policy cover is a requireemnt for all biddders';
        }
        field(40; "Service Supply Insurance Type"; Code[30])
        {
            TableRelation = "Insurance Type".Code;
            DataClassification = ToBeClassified;
            Caption = 'Default Services Supply Insurance Type';
            Description = 'Linked to Insurance Types Table. It is used to define the default Insurance Type that shall be picked by the IFS in case insurance policy cover is a requireemnt for all biddders';
        }
        field(41; "Default Arbitrator Appointer"; Text[50])
        {
            DataClassification = ToBeClassified;
            Description = 'Details of the default Arbitrator who shall be cited in the IFS and contracts (Amendments can be done for specific transactions)';
        }
        field(42; "Infinite Bid Value Limit"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Limit used during capping of Max Bid Value field on the Bid Score Criteria Line Table';
        }
        field(43; "YES Bid Rating Response Value"; Code[30])
        {
            DataClassification = ToBeClassified;
            Caption = 'Default YES Bid Rating Response Value';
            Description = 'Default YES Text that is suggested by the system for YES/NO Response values in the bid scoring criteria table. When an evaluator selects this value during the scoring process, the system shall assign the Default Yes Rating Score %';
        }
        field(44; "Default YES Bid Rating Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
            Description = 'Default YES Bid Rating Score %';
        }
        field(45; "NO Bid Rating Response Value"; Code[30])
        {
            DataClassification = ToBeClassified;
            Description = 'Default NO Text that is suggested by the system for YES/NO Response values in the bid scoring criteria table. When an evaluator selects this value during the scoring process, the system shall assign the Default NO Rating Score %';
        }
        field(46; "Default NO Bid Rating Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(47; "1-POOR Option Text Bid Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
            Description = 'Default Score % that shall be assigned when an evaluator selects the POOR Response value during bid scoring';
        }
        field(48; "2-FAIR Option Text Bid Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(49; "3-GOOD Option Text Bid Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(50; "4-VERY GOOD  Text Bid Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = '4-VERY GOOD Option Text Bid Score %';
            MinValue = 0;
            MaxValue = 100;
        }
        field(51; "5-EXCELLENT Text Bid Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = '5-EXCELLENT Option Text Bid Score %';
            MinValue = 0;
            MaxValue = 100;
        }
        field(52; "Vendor Debarment No. series"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Description = 'r Debarment & Vendor Reinstatement Voucher No. Series';
        }
        field(53; "Vendor Reinstatement Nos"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(54; "Project Key Staff Temp Nos"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Description = 'Project Key Staff Template No. Series i';
        }
        field(55; "IFS Prebid Register"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(56; "Supplier Appraisal Template No"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(57; "Request For Registration Nos"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(58; "Default Procurement Template"; Code[20])
        {
            TableRelation = "Procurement Document Template"."Template ID";
            DataClassification = ToBeClassified;
        }
        field(59; "IFP Response Nos"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(60; "EOI Response Nos"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(61; "Prequalification Score Header"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(62; "Tender Addendum Notice"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(63; "Default Tender Addendum Type"; Code[50])
        {
            TableRelation = "Tender Addendum Type".Code;
            DataClassification = ToBeClassified;
        }
        field(64; "Default PRN Conversion Proc"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Default PRN Conversion Procedure';
            OptionCaption = 'Invitation For Supply,Direct PO';
            OptionMembers = "Invitation For Supply","Direct PO";
            Description = 'Default PRN Conversion Procedure';
        }
        field(65; "Default IFS Bid Charge Code"; Code[20])
        {
            TableRelation = "Bid Charges Schedule";
            DataClassification = ToBeClassified;
            Description = '[Linked to Bid Charge Code Table. The default charge code is defined here; when the user raises an IFP, the system shall pick the default charge code and insert the amount to be charged for each setup of bid]';
        }
        field(66; "Default Single Stage Tender"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Default Single Stage Tender Validity Duration';
            Description = 'Default Single Stage Tender Validity Duration';
        }
        field(67; "Default Two Stage Tender valid"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Default Two Stage Tender Validity Duration';
            Description = 'Default Two Stage Tender Validity Duration';
        }
        field(68; "Default RFQ Validity Duration"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(69; "Default LVP Validity Duration"; Code[20])
        {
            DataClassification = ToBeClassified;
            Description = 'Default Low  Value Procurement Validity Duration';
        }
        field(70; "Award Acceptance Deadline"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Award Acceptance Deadline Duration';
            Description = 'Award Acceptance Deadline Duration';
        }
        field(71; "Min. Contract Holding Duration"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Min. Contract Holding/Standstill Duration';
            Description = 'Min. Contract Holding/Standstill Duration';
        }
        field(72; "Procurement Appeal Review"; Code[20])
        {
            TableRelation = Contact."No.";
            DataClassification = ToBeClassified;
            Caption = 'Procurement Appeal Review Board No.';
            Description = 'Procurement Appeal Review Board No.';
        }
        field(73; "Enforce Strict Proc Budget che"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Enforce Strict Procurement Budget Checks';
            Description = 'Enforce Strict Procurement Budget Checks';
        }
        field(74; "Back Alert on PRN Approval"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Back Alert on PRN Final Approval';
            Description = 'Back Alert on PRN Final Approval';
        }
        field(75; "Back Alert on IFS Creation"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(76; "Default Language Code"; Code[30])
        {
            TableRelation = Language;
            DataClassification = ToBeClassified;
        }
        field(77; "Tender Cancellation Nos"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(78; "Default Tender Evaluation Peri"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Default Tender Evaluation Period';
        }
        field(79; "Bid Opening Nos"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(80; "Notify Committe Members"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(81; "Final Evaluation Report Nos"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(82; "Proffesional Opinion Nos"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(83; "Notice of Award"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(84; "Bid Security Claim Nos"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(85; "Bid Security Returned Nos"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(86; "Default General Product PG"; Code[10])
        {
            TableRelation = "Gen. Business Posting Group";
            DataClassification = ToBeClassified;
        }
        field(87; "Default Vendor PG"; Code[10])
        {
            TableRelation = "Vendor Posting Group";
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }
}
