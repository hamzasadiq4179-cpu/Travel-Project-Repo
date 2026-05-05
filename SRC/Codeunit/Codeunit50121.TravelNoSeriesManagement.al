codeunit 50121 "Travel No. Series Mgt"
{
    procedure InitTravelNo(var TravelHeader: Record "Travel Header")
    var
        NoSeries: Codeunit "No. Series";
        TravelSetup: Record "Travel Setup";
    begin
        // Get setup
        if TravelSetup.Get('SETUP') = false then
            Error('Please configure Travel Setup before creating a travel record.');

        // Assign No. Series
        if TravelHeader."No. Series" = '' then
            TravelHeader."No. Series" := TravelSetup."Travel Nos.";

        // Generate number
        if TravelHeader."Travel ID" = '' then
            TravelHeader."Travel ID" := NoSeries.GetNextNo(TravelHeader."No. Series");

        // Default status
        TravelHeader."Travel Status" := TravelHeader."Travel Status"::Open;
    end;
}