import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactDetails3: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var listIds: [String]
        public var segmentIds: [String]
        public var createdAt: String
        public var updatedAt: String
        public var firstName: String?
        public var lastName: String?
        public var uniqueName: String?
        public var email: String?
        public var phoneNumberId: String?
        public var externalId: String?
        public var anonymousId: String?
        public var alternateEmails: [String]?
        @Named("address_line_1")
        public var addressLine1: String?
        @Named("address_line_2")
        public var addressLine2: String?
        public var city: String?
        public var stateProvinceRegion: String?
        public var country: String?
        public var postalCode: String?
        public var phoneNumber: String?
        public var whatsapp: String?
        public var line: String?
        public var facebook: String?
        public var customFields: JSON?
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.SelfMetadata?

        public init(
            id: String,
            listIds: [String],
            segmentIds: [String],
            createdAt: String,
            updatedAt: String,
            firstName: String? = nil,
            lastName: String? = nil,
            uniqueName: String? = nil,
            email: String? = nil,
            phoneNumberId: String? = nil,
            externalId: String? = nil,
            anonymousId: String? = nil,
            alternateEmails: [String]? = nil,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            city: String? = nil,
            stateProvinceRegion: String? = nil,
            country: String? = nil,
            postalCode: String? = nil,
            phoneNumber: String? = nil,
            whatsapp: String? = nil,
            line: String? = nil,
            facebook: String? = nil,
            customFields: JSON? = nil,
            metadata: Twilio.SendGrid.SelfMetadata? = nil
        ) {
            self.id = id
            self.listIds = listIds
            self.segmentIds = segmentIds
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.firstName = firstName
            self.lastName = lastName
            self.uniqueName = uniqueName
            self.email = email
            self.phoneNumberId = phoneNumberId
            self.externalId = externalId
            self.anonymousId = anonymousId
            self.alternateEmails = alternateEmails
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.city = city
            self.stateProvinceRegion = stateProvinceRegion
            self.country = country
            self.postalCode = postalCode
            self.phoneNumber = phoneNumber
            self.whatsapp = whatsapp
            self.line = line
            self.facebook = facebook
            self.customFields = customFields
            self.metadata = metadata
        }
    }
}
