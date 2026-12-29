public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactdbRecipient200: Hashable, Sendable, JSON.Coded {
        public var recipients: [Twilio.SendGrid.ContactdbRecipient200.Recipients]?

        public init(recipients: [Twilio.SendGrid.ContactdbRecipient200.Recipients]? = nil) {
            self.recipients = recipients
        }
    }
}

extension Twilio.SendGrid.ContactdbRecipient200 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipients: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var id: String?
        public var createdAt: Double?
        public var customFields: [Twilio.SendGrid.ContactdbCustomFieldIdValue]?
        public var firstName: String?
        public var lastName: String?
        public var lastClicked: Double?
        public var lastEmailed: Double?
        public var lastOpened: Double?
        public var updatedAt: Double?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>,
            id: String? = nil,
            createdAt: Double? = nil,
            customFields: [Twilio.SendGrid.ContactdbCustomFieldIdValue]? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            lastClicked: Double? = nil,
            lastEmailed: Double? = nil,
            lastOpened: Double? = nil,
            updatedAt: Double? = nil
        ) {
            self.email = email
            self.id = id
            self.createdAt = createdAt
            self.customFields = customFields
            self.firstName = firstName
            self.lastName = lastName
            self.lastClicked = lastClicked
            self.lastEmailed = lastEmailed
            self.lastOpened = lastOpened
            self.updatedAt = updatedAt
        }
    }
}
