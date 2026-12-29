import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactRequest: Hashable, Sendable, JSON.Coded {
        @Named("address_line_1")
        public var addressLine1: String?
        @Named("address_line_2")
        public var addressLine2: String?
        public var alternateEmails: [String]?
        public var city: String?
        public var country: String?
        public var email: String?
        public var phoneNumberId: String?
        public var externalId: String?
        public var anonymousId: String?
        public var firstName: String?
        public var lastName: String?
        public var postalCode: String?
        public var stateProvinceRegion: String?
        public var customFields: Twilio.SendGrid.ContactRequest.CustomFields?

        public init(
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            alternateEmails: [String]? = nil,
            city: String? = nil,
            country: String? = nil,
            email: String? = nil,
            phoneNumberId: String? = nil,
            externalId: String? = nil,
            anonymousId: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            postalCode: String? = nil,
            stateProvinceRegion: String? = nil,
            customFields: Twilio.SendGrid.ContactRequest.CustomFields? = nil
        ) {
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.alternateEmails = alternateEmails
            self.city = city
            self.country = country
            self.email = email
            self.phoneNumberId = phoneNumberId
            self.externalId = externalId
            self.anonymousId = anonymousId
            self.firstName = firstName
            self.lastName = lastName
            self.postalCode = postalCode
            self.stateProvinceRegion = stateProvinceRegion
            self.customFields = customFields
        }
    }
}

extension Twilio.SendGrid.ContactRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFields: Hashable, Sendable, JSON.Coded {
        public var w1: String?

        public init(w1: String? = nil) {
            self.w1 = w1
        }
    }
}
