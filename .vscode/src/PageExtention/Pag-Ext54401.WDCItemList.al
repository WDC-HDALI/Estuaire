pageextension 54401 "WDC Item List" extends "Item List"
{
    trigger OnOpenPage()
    var
        lUserSetup: Record "User Setup";
    begin
        lUserSetup.Get(UserId);
        if not lUserSetup.Confidential then
            rec.Setrange("Is public", True);
    end;

    trigger OnAfterGetRecord()
    var
        lUserSetup: Record "User Setup";
    begin
        lUserSetup.Get(UserId);
        if not lUserSetup.Confidential then
            rec.Setrange("Is public", True);
    end;
}
