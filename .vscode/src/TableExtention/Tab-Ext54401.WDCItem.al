namespace Estuaire.Estuaire;

using Microsoft.Inventory.Item;
using Microsoft.Finance.GeneralLedger.Setup;

tableextension 54401 "WDC Item" extends Item
{
    fields
    {
        field(54400; "Is Standard"; Boolean)
        {
            Editable = false;
            Access = Internal;
            CaptionML = ENU = 'Is Standard', FRA = 'Standard';
            FieldClass = FlowField;
            CalcFormula = exist(Item WHERE("Gen. Prod. Posting Group" = filter('<>HONO*'),
                                "No." = field("No.")));

        }
        field(54401; "Is public"; Boolean)
        {
            Editable = false;
            Access = Internal;
            CaptionML = ENU = 'Is public', FRA = 'Public';
            FieldClass = FlowField;
            CalcFormula = lookup("Gen. Product Posting Group"."Public Group" where(Code = field("Gen. Prod. Posting Group")));
        }
    }
}
