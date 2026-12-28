import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SenderId: Hashable, Sendable, JSON.Coded {
        public var nickname: String
        public var address: String
        public var city: String
        public var country: String
        public var from: Twilio.SendGrid.SenderId.From?
        public var replyTo: Twilio.SendGrid.SenderId.ReplyTo?
        @Named("address_2")
        public var address2: String?
        public var state: String?
        public var zip: String?
        public var id: Int64?
        public var verified: Bool?
        public var updatedAt: Int64?
        public var createdAt: Int64?
        public var locked: Bool?

        public init(
            nickname: String,
            address: String,
            city: String,
            country: String,
            from: Twilio.SendGrid.SenderId.From? = nil,
            replyTo: Twilio.SendGrid.SenderId.ReplyTo? = nil,
            address2: String? = nil,
            state: String? = nil,
            zip: String? = nil,
            id: Int64? = nil,
            verified: Bool? = nil,
            updatedAt: Int64? = nil,
            createdAt: Int64? = nil,
            locked: Bool? = nil
        ) {
            self.nickname = nickname
            self.address = address
            self.city = city
            self.country = country
            self.from = from
            self.replyTo = replyTo
            self.address2 = address2
            self.state = state
            self.zip = zip
            self.id = id
            self.verified = verified
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.locked = locked
        }
    }
}

extension Twilio.SendGrid.SenderId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct From: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var name: String?

        public init(email: String? = nil, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}

extension Twilio.SendGrid.SenderId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplyTo: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var name: String?

        public init(email: String? = nil, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}
