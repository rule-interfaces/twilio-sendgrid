public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvalidEmail: Hashable, Sendable, JSON.Coded {
        public var created: Int64?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var reason: String?

        public init(created: Int64? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil, reason: String? = nil) {
            self.created = created
            self.email = email
            self.reason = reason
        }
    }
}
