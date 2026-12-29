public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Twilio.SendGrid.Mail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MailFrom: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var name: String?

        public init(email: Coder::Coder.Text<Email::Email.Address>, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}
