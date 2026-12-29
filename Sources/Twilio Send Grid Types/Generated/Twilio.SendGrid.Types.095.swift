public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BounceResponse: Hashable, Sendable, JSON.Coded {
        public var created: Double?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var reason: String?
        public var status: String?

        public init(created: Double? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil, reason: String? = nil, status: String? = nil) {
            self.created = created
            self.email = email
            self.reason = reason
            self.status = status
        }
    }
}
