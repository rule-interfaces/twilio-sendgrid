import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sender: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nickname: String
        public var from: Twilio.SendGrid.Sender.From
        public var replyTo: Twilio.SendGrid.Sender.ReplyTo
        public var address: String
        public var city: String
        public var country: String
        public var verified: Bool
        public var locked: Bool
        public var updatedAt: Int64
        public var createdAt: Int64
        @Named("address_2")
        public var address2: String?
        public var state: String?
        public var zip: String?

        public init(
            id: Int64,
            nickname: String,
            from: Twilio.SendGrid.Sender.From,
            replyTo: Twilio.SendGrid.Sender.ReplyTo,
            address: String,
            city: String,
            country: String,
            verified: Bool,
            locked: Bool,
            updatedAt: Int64,
            createdAt: Int64,
            address2: String? = nil,
            state: String? = nil,
            zip: String? = nil
        ) {
            self.id = id
            self.nickname = nickname
            self.from = from
            self.replyTo = replyTo
            self.address = address
            self.city = city
            self.country = country
            self.verified = verified
            self.locked = locked
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.address2 = address2
            self.state = state
            self.zip = zip
        }
    }
}

extension Twilio.SendGrid.Sender {
    @Coded(keys: .snake, nulls: .omitted)
    public struct From: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var name: String

        public init(email: String, name: String) {
            self.email = email
            self.name = name
        }
    }
}

extension Twilio.SendGrid.Sender {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplyTo: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var name: String?

        public init(email: String, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}
