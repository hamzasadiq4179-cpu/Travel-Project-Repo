Page 50123 "Travel Expense Line"
{
    Caption = 'Travel Expense Line';
    PageType = ListPart;
    SourceTable = "Travel Expense Line";
    ApplicationArea = All;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Line number of the travel expense line.';
                    ApplicationArea = All;
                }
                field("Expense Type"; Rec."Expense Type")
                {
                    ToolTip = 'Type of the expense for this line.';
                    ApplicationArea = All;
                }
                field("Description"; Rec."Description")
                {
                    ToolTip = 'Description of the travel expense for this line.';
                    ApplicationArea = All;
                }
                field("Amount"; Rec."Amount")
                {
                    ToolTip = 'Amount of the travel expense for this line.';
                    ApplicationArea = All;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Posting date of the travel expense for this line.';
                    ApplicationArea = All;
                }
            }
        }
    }
}