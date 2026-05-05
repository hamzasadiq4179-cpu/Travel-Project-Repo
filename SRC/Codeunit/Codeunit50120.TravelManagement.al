Codeunit 50120 "Travel Management"
{
    procedure SubmitRequest(var TravelHeader: Record "Travel Header")
    begin
        if TravelHeader."Travel Status" <> TravelHeader."Travel Status"::Open then
            Error('Only open requests can be submitted.');

        ValidateTravel(TravelHeader);

        TravelHeader."Travel Status" := TravelHeader."Travel Status"::"Pending Approval";
        TravelHeader.Modify();
    end;

    procedure ApproveRequest(var TravelHeader: Record "Travel Header")
    begin
        if TravelHeader."Travel Status" <> TravelHeader."Travel Status"::"Pending Approval" then
            Error('Only pending requests can be approved.');

        TravelHeader."Travel Status" := TravelHeader."Travel Status"::Approved;
        TravelHeader.Modify();
    end;

    procedure RejectRequest(var TravelHeader: Record "Travel Header")
    begin
        if TravelHeader."Travel Status" <> TravelHeader."Travel Status"::"Pending Approval" then
            Error('Only pending requests can be rejected.');

        TravelHeader."Travel Status" := TravelHeader."Travel Status"::Rejected;
        TravelHeader.Modify();
    end;

    procedure ValidateTravel(TravelHeader: Record "Travel Header")
    begin
        if TravelHeader."Start Date" = 0D then
            Error('Start Date is required.');

        if TravelHeader."End Date" = 0D then
            Error('End Date is required.');

        if TravelHeader."Estimated Cost" <= 0 then
            Error('Estimated cost must be greater than zero.');
    end;
}