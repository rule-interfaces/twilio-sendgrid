public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactDetails: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var listIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var firstName: String?
        public var lastName: String?
        public var uniqueName: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phoneNumberId: String?
        public var externalId: String?
        public var anonymousId: String?
        public var alternateEmails: [Coder::Coder.Text<Email::Email.Address>]?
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
        public var segmentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var customFields: JSON?
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.SelfMetadata?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            listIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            firstName: String? = nil,
            lastName: String? = nil,
            uniqueName: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phoneNumberId: String? = nil,
            externalId: String? = nil,
            anonymousId: String? = nil,
            alternateEmails: [Coder::Coder.Text<Email::Email.Address>]? = nil,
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
            segmentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            customFields: JSON? = nil,
            metadata: Twilio.SendGrid.SelfMetadata? = nil
        ) {
            self.id = id
            self.listIds = listIds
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
            self.segmentIds = segmentIds
            self.customFields = customFields
            self.metadata = metadata
        }
    }
}
