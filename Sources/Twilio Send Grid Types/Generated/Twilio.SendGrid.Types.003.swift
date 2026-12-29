public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountProvisioningOfferingList: Hashable, Sendable, JSON.Coded {
        public var offerings: [Twilio.SendGrid.AccountProvisioningOfferingV1]?

        public init(offerings: [Twilio.SendGrid.AccountProvisioningOfferingV1]? = nil) {
            self.offerings = offerings
        }
    }
}
