pageextension 54402 "WDC Gen. Product Post. Groups" extends "Gen. Product Posting Groups"
{
    layout
    {
        addafter("Description")
        {
            field("Public Group"; Rec."Public Group")
            {
                ApplicationArea = All;
                Visible = FiledIsVisible;
            }
        }
    }
    trigger OnOpenPage()
    var
        lUserSetup: Record "User Setup";
    begin
        FiledIsVisible := False;
        lUserSetup.Get(UserId);
        if lUserSetup.Confidential then
            FiledIsVisible := true
        else
            Rec.SetRange("Public Group", true);
    end;

    trigger OnAfterGetRecord()
    var
        lUserSetup: Record "User Setup";
    begin
        lUserSetup.Get(UserId);
        if not lUserSetup.Confidential then
            // rec.SetFilter(Code, '<>%1', 'HONO*');
            Rec.SetRange("Public Group", true);
    end;

    Var
        FiledIsVisible: Boolean;
}
