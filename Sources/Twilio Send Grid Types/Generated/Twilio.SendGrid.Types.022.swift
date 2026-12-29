public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserProfile: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var address2: String?
        public var city: String?
        public var company: String?
        public var country: String?
        public var firstName: String?
        public var lastName: String?
        public var phone: String?
        public var state: String?
        public var website: String?
        public var zip: String?

        public init(
            address: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            company: String? = nil,
            country: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            phone: String? = nil,
            state: String? = nil,
            website: String? = nil,
            zip: String? = nil
        ) {
            self.address = address
            self.address2 = address2
            self.city = city
            self.company = company
            self.country = country
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.state = state
            self.website = website
            self.zip = zip
        }
    }
}
