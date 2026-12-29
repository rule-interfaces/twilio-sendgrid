public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpProvisioningPagination: Hashable, Sendable, JSON.Coded {
        public var last: String?

        public init(last: String? = nil) {
            self.last = last
        }
    }
}
