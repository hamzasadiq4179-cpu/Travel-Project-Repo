Table 50122 "Travel Expense Line"
{
    DataClassification = CustomerContent;
    Caption = 'Travel Expense Line';

    fields
    {

        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "Travel Header"."Travel ID";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
            AutoIncrement = true;
            Editable = false;
        }
        field(3; "Expense Type"; Enum "Expense Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Expense Type';
        }
        field(4; "Description"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(5; "Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount';

            trigger OnValidate()
            begin
                if "Amount" <= 0 then
                    Error('Amount cannot be zero or negative.');
            end;
        }
        field(6; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
    }

    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }
}
