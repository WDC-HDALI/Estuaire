namespace Estuaire.Estuaire;

using Microsoft.Finance.GeneralLedger.Setup;

tableextension 54402 "WDC Gen. Product Posting Group" extends "Gen. Product Posting Group"
{
    fields
    {
        field(54400; "Public Group"; Boolean)
        {
            CaptionML = ENU = 'Public Group', FRA = 'Groupe public';
            DataClassification = ToBeClassified;
        }
    }
}
