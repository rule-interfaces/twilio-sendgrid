public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventWebhookSignedResponse: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var url: String?
        public var accountStatusChange: Bool?
        public var groupResubscribe: Bool?
        public var delivered: Bool?
        public var groupUnsubscribe: Bool?
        public var spamReport: Bool?
        public var bounce: Bool?
        public var deferred: Bool?
        public var unsubscribe: Bool?
        public var processed: Bool?
        public var open: Bool?
        public var click: Bool?
        public var dropped: Bool?
        public var friendlyName: String?
        public var id: String?
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var oauthClientId: String?
        public var oauthTokenUrl: String?
        public var publicKey: String?

        public init(
            enabled: Bool? = nil,
            url: String? = nil,
            accountStatusChange: Bool? = nil,
            groupResubscribe: Bool? = nil,
            delivered: Bool? = nil,
            groupUnsubscribe: Bool? = nil,
            spamReport: Bool? = nil,
            bounce: Bool? = nil,
            deferred: Bool? = nil,
            unsubscribe: Bool? = nil,
            processed: Bool? = nil,
            open: Bool? = nil,
            click: Bool? = nil,
            dropped: Bool? = nil,
            friendlyName: String? = nil,
            id: String? = nil,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            oauthClientId: String? = nil,
            oauthTokenUrl: String? = nil,
            publicKey: String? = nil
        ) {
            self.enabled = enabled
            self.url = url
            self.accountStatusChange = accountStatusChange
            self.groupResubscribe = groupResubscribe
            self.delivered = delivered
            self.groupUnsubscribe = groupUnsubscribe
            self.spamReport = spamReport
            self.bounce = bounce
            self.deferred = deferred
            self.unsubscribe = unsubscribe
            self.processed = processed
            self.open = open
            self.click = click
            self.dropped = dropped
            self.friendlyName = friendlyName
            self.id = id
            self.createdDate = createdDate
            self.updatedDate = updatedDate
            self.oauthClientId = oauthClientId
            self.oauthTokenUrl = oauthTokenUrl
            self.publicKey = publicKey
        }
    }
}
