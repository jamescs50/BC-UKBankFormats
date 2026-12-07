namespace Kodoo.UKBanking;

enum 70503 ChargeBearerType
{
    Extensible = true;

    value(0; BLANK)
    {
        Caption = ' ';
    }
    value(1; DEBT)
    {
        Caption = 'Debtor';
    }
    value(2; CRED)
    {
        Caption = 'Creditor';
    }
    value(3; SHAR)
    {
        Caption = 'Shared';
    }
    value(4; SLEV)
    {
        Caption = 'Per Service Level';
    }

    //see table Payment export data field(108; "SEPA Charge Bearer"; Option)
}
