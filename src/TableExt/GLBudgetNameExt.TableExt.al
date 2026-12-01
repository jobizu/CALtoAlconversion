tableextension 50017 "G/L Budget Name Ext" extends "G/L Budget Name"
{
    fields
    {
        field(50000; "Budget Dimension 5 Code"; Code[10])
        {

            trigger OnValidate()
            begin
                /*
                IF "Budget Dimension 5 Code" <> xRec."Budget Dimension 5 Code" THEN BEGIN
                  IF Dim.CheckIfDimUsed("Budget Dimension 5 Code",12,Name,'',0) THEN
                    ERROR(Text000,Dim.GetCheckDimErr);
                  MODIFY0;
                  UpdateBudgetDim("Budget Dimension 5 Code",4);
                END;
                */
            end;
        }
        field(50001; "Budget Dimension 6 Code"; Code[20])
        {
            TableRelation = Dimension;
            Caption = 'Budget Dimension 4 Code';

            trigger OnValidate()
            begin
                /*
                IF "Budget Dimension 6 Code" <> xRec."Budget Dimension 6 Code" THEN BEGIN
                  IF Dim.CheckIfDimUsed("Budget Dimension 6 Code",12,Name,'',0) THEN
                    ERROR(Text000,Dim.GetCheckDimErr);
                  MODIFY;
                  UpdateBudgetDim("Budget Dimension 6 Code",5);
                END;
                */
            end;
        }
        field(50002; "Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Budget Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Approved,Revised,Sublimentary';
            OptionMembers = Approved,Revised,Sublimentary;
        }
        field(50005; Select; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "Budget Plan Posted"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Department Filter"; Code[10])
        {
            FieldClass = FlowFilter;
        }
        field(50008; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'New,Pending Approval,Approved,Rejected';
            OptionMembers = New,"Pending Approval",Approved,Rejected;
        }
    }
}
