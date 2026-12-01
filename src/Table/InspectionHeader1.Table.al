table 70036 "Inspection Header1"
{

    fields
    {
        field(1; "Inspection No"; Code[20])
        {
        }
        field(2; "Order No"; Code[20])
        {
            TableRelation = "Purchase Header"."No." where("Document Type" = const("Order"));

            trigger OnValidate()
            begin
                 PurchLines.RESET;
                 PurchLines.SETRANGE(PurchLines."Document Type",PurchLines."Document Type"::Order);
                 PurchLines.SETRANGE(PurchLines."Document No.","Order No");
                 IF PurchLines.FIND('-') THEN
                 BEGIN
                 InspectLines.INIT;
                 InspectLines."Inspection No":="Inspection No";
                 InspectLines."Line No":=PurchLines."Line No.";
                 InspectLines.Description:=PurchLines.Specifications;
                 InspectLines."Unit of Measure":=PurchLines."Unit of Measure";
                 InspectLines."Quantity Ordered":=PurchLines.Quantity;
                 //InspectLines."Quantity Received":=
                 IF NOT InspectLines.GET(InspectLines."Inspection No",InspectLines."Line No") THEN
                 InspectLines.INSERT;

                 END;
                 IF PO.GET(PO."Document Type"::Order,"Order No") THEN BEGIN
                 "Supplier Name":=PO."Buy-from Vendor Name";
                   "Tender/Quotation No.":=PO."Contract No."
                END;
            end;
        }
        field(3; "Commitee Appointment No"; Code[20])
        {
            TableRelation = "Tender Commitee Appointment1";
        }
        field(4; "Inspection Date"; Date)
        {
        }
        field(5; "Supplier Name"; Text[80])
        {
        }
        field(6; "No. Series"; Code[20])
        {
        }
        field(7; Status; Option)
        {
            OptionCaption = 'Open,Released,Pending Approval,Pending Prepayment,Rejected,Payment Processing';
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment",Rejected,"Payment Processing";
        }
        field(8; Amount; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line".Amount where("Document Type" = const("Order"), "Document No." = field("Order No")));
            Editable = true;
        }
        field(9; "Amount Invoiced"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purch. Inv. Line".Amount where("Document No." = field("Order No")));
        }
        field(10; "Temp Amount"; Decimal)
        {
        }
        field(11; "Tender/Quotation No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "Inspection No")
        {
            Clustered = true;
        }
    }

    var
        PurchLines: Record "Purchase Line";
        InspectLines: Record "Inspection Lines1";
        PO: Record "Purchase Header";
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "No. Series";

    trigger OnInsert()
    begin
        PurchSetup.GET;
        PurchSetup.TESTFIELD(PurchSetup."Inspection Nos");
        if "Inspection No" = '' then begin
            "No. Series" := PurchSetup."Inspection Nos";
            if NoSeriesMgt.AreRelated(PurchSetup."Inspection Nos", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            "Inspection No" := NoSeriesMgt.GetNextNo("No. Series", 0D);
        end else
            NoSeriesMgt.TestManual(PurchSetup."Inspection Nos");
    end;
}
