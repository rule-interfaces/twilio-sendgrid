public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var alternateEmails: [Coder::Coder.Text<Email::Email.Address>]
        public var firstName: String
        public var lastName: String
        @Named("address_line_1")
        public var addressLine1: String
        @Named("address_line_2")
        public var addressLine2: String
        public var city: String
        public var stateProvinceRegion: String
        public var postalCode: Int64
        public var country: String
        public var customFields: Twilio.SendGrid.ContactResponse.CustomFields
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phoneNumberId: String?
        public var externalId: String?
        public var anonymousId: String?
        public var listIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var segmentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            alternateEmails: [Coder::Coder.Text<Email::Email.Address>],
            firstName: String,
            lastName: String,
            addressLine1: String,
            addressLine2: String,
            city: String,
            stateProvinceRegion: String,
            postalCode: Int64,
            country: String,
            customFields: Twilio.SendGrid.ContactResponse.CustomFields,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phoneNumberId: String? = nil,
            externalId: String? = nil,
            anonymousId: String? = nil,
            listIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            segmentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.id = id
            self.alternateEmails = alternateEmails
            self.firstName = firstName
            self.lastName = lastName
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.city = city
            self.stateProvinceRegion = stateProvinceRegion
            self.postalCode = postalCode
            self.country = country
            self.customFields = customFields
            self.email = email
            self.phoneNumberId = phoneNumberId
            self.externalId = externalId
            self.anonymousId = anonymousId
            self.listIds = listIds
            self.segmentIds = segmentIds
        }
    }
}

extension Twilio.SendGrid.ContactResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFields: Hashable, Sendable, JSON.Coded {
        public var customFieldName1: String?
        public var customFieldName2: String?

        public init(customFieldName1: String? = nil, customFieldName2: String? = nil) {
            self.customFieldName1 = customFieldName1
            self.customFieldName2 = customFieldName2
        }
    }
}
