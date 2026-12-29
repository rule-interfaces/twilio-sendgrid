public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountProvisioningProfile: Hashable, Sendable, JSON.Coded {
        public var firstName: String?
        public var lastName: String?
        public var companyName: String?
        public var companyWebsite: String?
        public var email: String?
        public var phone: String?
        public var timezone: String?

        public init(firstName: String? = nil, lastName: String? = nil, companyName: String? = nil, companyWebsite: String? = nil, email: String? = nil, phone: String? = nil, timezone: String? = nil) {
            self.firstName = firstName
            self.lastName = lastName
            self.companyName = companyName
            self.companyWebsite = companyWebsite
            self.email = email
            self.phone = phone
            self.timezone = timezone
        }
    }
}
