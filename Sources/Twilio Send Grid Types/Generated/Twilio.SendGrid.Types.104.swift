public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifiedSenderResponse: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var nickname: String?
        public var fromEmail: String?
        public var fromName: String?
        public var replyTo: String?
        public var replyToName: String?
        public var address: String?
        public var address2: String?
        public var state: String?
        public var city: String?
        public var zip: String?
        public var country: String?
        public var verified: Bool?
        public var locked: Bool?

        public init(
            id: Int64? = nil,
            nickname: String? = nil,
            fromEmail: String? = nil,
            fromName: String? = nil,
            replyTo: String? = nil,
            replyToName: String? = nil,
            address: String? = nil,
            address2: String? = nil,
            state: String? = nil,
            city: String? = nil,
            zip: String? = nil,
            country: String? = nil,
            verified: Bool? = nil,
            locked: Bool? = nil
        ) {
            self.id = id
            self.nickname = nickname
            self.fromEmail = fromEmail
            self.fromName = fromName
            self.replyTo = replyTo
            self.replyToName = replyToName
            self.address = address
            self.address2 = address2
            self.state = state
            self.city = city
            self.zip = zip
            self.country = country
            self.verified = verified
            self.locked = locked
        }
    }
}
