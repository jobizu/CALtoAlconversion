tableextension 50001 "G/L Account Ext" extends "G/L Account"
{
    fields
    {
        field(50000; "Budget Controlled"; Boolean)
        {
        }
        field(50001; "Account Category 1"; Option)
        {
            OptionMembers = " ","Capital Fund","Revaluation Reserve","Revenue Reserve","Year PL ","Prior year","Long Term Liability","Current Liability","Fixed Asset","Current Asset",Revenue,"Direct Costs",Expense;
            Description = '//ALREADY EXIST IN 2017';

            trigger OnValidate()
            begin
                //Prevent Changing once entries exist
                //{TestNoEntriesExist(FIELDCAPTION("Account Category"));
            end;
        }
        field(50002; "Global Dimension 3 Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
            Caption = 'Global Dimension 3 Filter';
            CaptionClass = '1,2,3';
        }
        field(50004; "Expense Code"; Code[10])
        {

            trigger OnValidate()
            begin
                 /* //Expense code only applicable if account type is posting and Budgetary control is applicable
                  TESTFIELD("Account Type","Account Type"::Posting);
                  TESTFIELD("Budget Controlled",TRUE);

                */
            end;
        }
        field(50005; "Global Dimension 4 Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4));
            Caption = 'Global Dimension 4 Filter';
            CaptionClass = '1,2,4';
        }
        field(50006; "Global Dimension 3 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
            Caption = 'Global Dimension 3 Code';
            CaptionClass = '1,1,3';

            trigger OnValidate()
            begin
                ///ValidateShortcutDimCode(1,"Global Dimension 1 Code");
            end;
        }
        field(50007; "Global Dimension 4 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4));
            Caption = 'Global Dimension 4 Code';
            CaptionClass = '1,1,4';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(2,"Global Dimension 2 Code");
            end;
        }
        field(50008; "Global Dimension 5 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5));
            Caption = 'Global Dimension 5 Code';
            CaptionClass = '1,1,5';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(2,"Global Dimension 2 Code");
            end;
        }
    }
}
