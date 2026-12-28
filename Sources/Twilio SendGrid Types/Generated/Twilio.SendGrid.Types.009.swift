public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountProvisioningAccountId: Hashable, Sendable, JSON.Coded {
        public var accountId: String

        public init(accountId: String) {
            self.accountId = accountId
        }
    }
}
