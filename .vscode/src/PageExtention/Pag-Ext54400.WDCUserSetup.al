pageextension 54400 "WDC User Setup" extends "User Setup"
{
    layout
    {
        addbefore("Time Sheet Admin.")
        {
            field(Confidential; Rec.Confidential)
            {
                ApplicationArea = All;
            }
        }
    }
}
