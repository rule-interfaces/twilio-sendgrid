public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceivedEvent: Hashable, Sendable, JSON.Coded {
        public let event: Twilio.SendGrid.ReceivedEvent.Event
        public var recvMsgid: String
        public var sgEventId: String
        public var timestamp: Int64
        public var clientIp: String
        public var `protocol`: String
        public var recipientCount: Int64
        public var size: Int64
        public var apiKeyId: String?
        public var apiVersion: String?
        public var resellerId: String?
        public var useragent: String?
        public var v3PayloadDetails: [String: Int64]?

        public init(
            recvMsgid: String,
            sgEventId: String,
            timestamp: Int64,
            clientIp: String,
            protocol: String,
            recipientCount: Int64,
            size: Int64,
            apiKeyId: String? = nil,
            apiVersion: String? = nil,
            resellerId: String? = nil,
            useragent: String? = nil,
            v3PayloadDetails: [String: Int64]? = nil
        ) {
            self.recvMsgid = recvMsgid
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.clientIp = clientIp
            self.`protocol` = `protocol`
            self.recipientCount = recipientCount
            self.size = size
            self.apiKeyId = apiKeyId
            self.apiVersion = apiVersion
            self.resellerId = resellerId
            self.useragent = useragent
            self.v3PayloadDetails = v3PayloadDetails
            self.event = .received
        }

        private init(
            event: Twilio.SendGrid.ReceivedEvent.Event,
            recvMsgid: String,
            sgEventId: String,
            timestamp: Int64,
            clientIp: String,
            protocol: String,
            recipientCount: Int64,
            size: Int64,
            apiKeyId: String?,
            apiVersion: String?,
            resellerId: String?,
            useragent: String?,
            v3PayloadDetails: [String: Int64]?
        ) {
            self.event = event
            self.recvMsgid = recvMsgid
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.clientIp = clientIp
            self.`protocol` = `protocol`
            self.recipientCount = recipientCount
            self.size = size
            self.apiKeyId = apiKeyId
            self.apiVersion = apiVersion
            self.resellerId = resellerId
            self.useragent = useragent
            self.v3PayloadDetails = v3PayloadDetails
        }
    }
}

extension Twilio.SendGrid.ReceivedEvent.Event {
    public var description: String { rawValue }
}

extension Twilio.SendGrid.ReceivedEvent {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case received
    }
}
