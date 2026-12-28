public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountProvisioningAssignedOfferingList: Hashable, Sendable, JSON.Coded {
        public var offerings: [Twilio.SendGrid.AccountProvisioningAssignedOfferingV1]?

        public init(offerings: [Twilio.SendGrid.AccountProvisioningAssignedOfferingV1]? = nil) {
            self.offerings = offerings
        }
    }
}
