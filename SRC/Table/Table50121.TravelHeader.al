Table 50121 "Travel Header"
{
    DataClassification = CustomerContent;
    Caption = 'Travel Header';

    fields
    {
        field(1; "Travel ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Travel ID';
        }
        field(2; "Employee ID"; Code[20])
        {
            Caption = 'Employee ID';
            DataClassification = CustomerContent;
            TableRelation = "Employee Table";
            trigger OnValidate()
            var
                EmployeeRec: Record "Employee Table";
            begin
                if EmployeeRec.Get("Employee ID") then
                    "Employee Name" := EmployeeRec."First Name" + ' ' + EmployeeRec."Last Name";
            end;
        }
        field(3; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Employee Name';
            Editable = false;
        }
        field(4; "Travel Purpose"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Travel Purpose';
        }
        field(5; "Destination City"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination City';
        }
        field(6; "Destination Country"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Country';
        }
        field(7; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(8; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'End Date';
            trigger OnValidate()
            begin
                if "End Date" < "Start Date" then
                    Error('End Date cannot be earlier than Start Date.');
            end;
        }
        field(9; "Estimated Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Estimated Cost';
            trigger OnValidate()
            begin
                if "Estimated Cost" <= 0 then
                    Error('Estimated Cost cannot be zero or negative.');
            end;
        }
        field(10; "Travel Status"; Enum "Travel Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Travel Status';
        }
        field(11; "Travel Type"; Enum "Travel Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Travel Type';
        }
        field(12; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
        }
        field(13; "Total Expense"; Decimal)
        {
            //DataClassification = CustomerContent;
            Caption = 'Total Expense';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("Travel Expense Line"."Amount" where("Document No." = field("Travel ID")));

        }
    }


    keys
    {
        key(PK; "Travel ID")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        TravelNoMgt: Codeunit "Travel No. Series Mgt";
    begin
        TravelNoMgt.InitTravelNo(Rec);
    end;

    // var
    //     NoSeriesMgt: Codeunit "No. Series";
    //     TravelSetup: Record "Travel Setup";
    // begin
    //     if TravelSetup.Get('SETUP') = false then
    //         Error('Please configure Travel Setup before creating a travel record.');

    //     if "No. Series" = '' then
    //         "No. Series" := TravelSetup."Travel Nos.";

    //     if "Travel ID" = '' then
    //         "Travel ID" := NoSeriesMgt.GetNextNo("No. Series");

    //     "Travel Status" := "Travel Status"::Open;
    // end;
}