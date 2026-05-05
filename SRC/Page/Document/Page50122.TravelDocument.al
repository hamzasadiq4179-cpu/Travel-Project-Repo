Page 50122 "Travel Document"
{
    Caption = 'Travel Document';
    PageType = Document;
    SourceTable = "Travel Header";
    ApplicationArea = All;
    //UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'Travel Line Details';

                field("Travel ID"; Rec."Travel ID")
                {
                    ToolTip = 'Identifier for the travel record associated with this line.';
                    //Editable = false;
                    ApplicationArea = All;
                }
                field("Employee ID"; Rec."Employee ID")
                {
                    ToolTip = 'Identifier for the employee associated with this travel line.';
                    ApplicationArea = All;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ToolTip = 'Name of the employee associated with this travel line.';
                    ApplicationArea = All;
                }
                field("Travel status"; Rec."Travel status")
                {
                    ToolTip = 'Description of the travel status for this travel line.';
                    ApplicationArea = All;
                }
            }
            group(TravelDetails)
            {
                Caption = 'Travel Details';

                field("Travel Purpose"; Rec."Travel Purpose")
                {
                    ToolTip = 'Purpose of the travel associated with this line.';
                    ApplicationArea = All;
                }
                field("Destination City"; Rec."Destination City")
                {
                    ToolTip = 'City to which the employee is traveling for this line.';
                    ApplicationArea = All;
                }
                field("Destination Country"; Rec."Destination Country")
                {
                    ToolTip = 'Country to which the employee is traveling for this line.';
                    ApplicationArea = All;
                }
                field("Travel Type"; Rec."Travel Type")
                {
                    ToolTip = 'Type of the travel for this line.';
                    ApplicationArea = All;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ToolTip = 'Start date of the travel for this line.';
                    ApplicationArea = All;
                }
                field("End Date"; Rec."End Date")
                {
                    ToolTip = 'End date of the travel for this line.';
                    ApplicationArea = All;
                }
                field("Estimated Cost"; Rec."Estimated Cost")
                {
                    ToolTip = 'Estimated cost of the travel for this line.';
                    ApplicationArea = All;
                }
                field("Total Expense"; Rec."Total Expense")
                {
                    ToolTip = 'Total expense of the travel for this line.';
                    ApplicationArea = All;
                }
            }
            part(Lines; "Travel Expense Line")
            {
                Caption = 'Travel Expense Lines';
                ApplicationArea = All;
                UpdatePropagation = Both;
                SubPageLink = "Document No." = field("Travel ID");
            }
        }
    }
    actions
    {
        area(processing)
        {
            action(Submit)
            {
                Caption = 'Submit for Approval';
                Image = SendApprovalRequest;
                ApplicationArea = All;

                trigger OnAction()
                var
                    //TravelStatus: Enum "Travel status";
                    TravelManagement: Codeunit "Travel Management";

                begin
                    // if TravelStatus <> "TravelStatus"::Open then
                    //     Error('Only open requests can be submitted.');

                    // TravelStatus := "TravelStatus"::"Pending Approval";
                    // Rec.Modify();
                    TravelManagement.SubmitRequest(Rec);
                end;
            }

            action(Approve)
            {
                Caption = 'Approve';
                Image = Approve;
                ApplicationArea = All;

                trigger OnAction()
                begin
                    // if TravelStatus <> "TravelStatus"::"Pending Approval" then
                    //     Error('Only pending requests can be approved.');

                    // TravelStatus := "TravelStatus"::Approved;
                    // Rec.Modify();
                    TravelManagement.ApproveRequest(Rec);
                end;
            }

            action(Reject)
            {
                Caption = 'Reject';
                Image = Reject;
                ApplicationArea = All;

                trigger OnAction()
                begin
                    // if TravelStatus <> "TravelStatus"::"Pending Approval" then
                    //     Error('Only pending requests can be rejected.');

                    // TravelStatus := "TravelStatus"::Rejected;
                    // Rec.Modify();
                    TravelManagement.RejectRequest(Rec);
                end;
            }
        }
    }


    var
        TravelStatus: Enum "Travel status";
        TravelManagement: Codeunit "Travel Management";
}