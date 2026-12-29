public class MemberPolicy {
    // Public read, private write
    public String policyNumber { get; private set; }
    public String coverType { get; private set; }
    public Decimal monthlyPremium { get; private set; }

    // Fully private: outside code can't see these at all
    private Integer increasesThisYear = 0;
    private static final Decimal MAX_INCREASE_PERCENT = 10;

    // Constructor
    public MemberPolicy(String policyNumber, String coverType, Decimal monthlyPremium) {
        this.policyNumber = policyNumber;
        this.coverType = coverType;
        this.monthlyPremium = roundMoney(monthlyPremium ?? 0);
    }

    // Public "front counter" methods
    public Decimal getAnnualPremium() {
        return roundMoney(monthlyPremium * 12);
    }

    public Boolean applyIncrease(Decimal percent) {
        if (percent == null || percent <= 0 || percent > MAX_INCREASE_PERCENT) {
            System.debug('Rejected: increase must be between 0 and ' + MAX_INCREASE_PERCENT + '%');
            return false;
        }
        if (increasesThisYear >= 1) {
            System.debug('Rejected: only one increase allowed per year');
            return false;
        }
        monthlyPremium = roundMoney(monthlyPremium * (1 + percent / 100));
        increasesThisYear++;
        return true;
    }

    public String summary() {
        return policyNumber + ' | ' + coverType + ' | $' + monthlyPremium + '/month';
    }

    // Private helper: internal use only
    private Decimal roundMoney(Decimal amount) {
        return amount.setScale(2);
    }
}