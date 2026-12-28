public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailLogsGetMessageByIdResponse: Hashable, Sendable, JSON.Coded {
        public var fromEmail: String
        public var sgMessageId: String
        public var subject: String
        public var toEmail: String
        public var status: Twilio.SendGrid.EmailLogsGetMessageByIdResponse.Status
        public var apiKeyId: String
        public var events: [Twilio.SendGrid.EmailLogsEvent]
        public var clientIp: String
        public var templateId: String?
        public var asmGroupId: Int64?
        public var teammate: String?
        public var category: [String]?
        public var customArgs: [String: String]?
        public var outboundIp: String?
        public var outboundIpType: String?
        public var marketingCampaignId: Int64?
        public var marketingCampaignName: String?
        public var marketingCampaignSplitId: Int64?
        public var marketingCampaignVersion: String?

        public init(
            fromEmail: String,
            sgMessageId: String,
            subject: String,
            toEmail: String,
            status: Twilio.SendGrid.EmailLogsGetMessageByIdResponse.Status,
            apiKeyId: String,
            events: [Twilio.SendGrid.EmailLogsEvent],
            clientIp: String,
            templateId: String? = nil,
            asmGroupId: Int64? = nil,
            teammate: String? = nil,
            category: [String]? = nil,
            customArgs: [String: String]? = nil,
            outboundIp: String? = nil,
            outboundIpType: String? = nil,
            marketingCampaignId: Int64? = nil,
            marketingCampaignName: String? = nil,
            marketingCampaignSplitId: Int64? = nil,
            marketingCampaignVersion: String? = nil
        ) {
            self.fromEmail = fromEmail
            self.sgMessageId = sgMessageId
            self.subject = subject
            self.toEmail = toEmail
            self.status = status
            self.apiKeyId = apiKeyId
            self.events = events
            self.clientIp = clientIp
            self.templateId = templateId
            self.asmGroupId = asmGroupId
            self.teammate = teammate
            self.category = category
            self.customArgs = customArgs
            self.outboundIp = outboundIp
            self.outboundIpType = outboundIpType
            self.marketingCampaignId = marketingCampaignId
            self.marketingCampaignName = marketingCampaignName
            self.marketingCampaignSplitId = marketingCampaignSplitId
            self.marketingCampaignVersion = marketingCampaignVersion
        }
    }
}

extension Twilio.SendGrid.EmailLogsGetMessageByIdResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "processed": .processed
            case "delivered": .delivered
            case "deferred": .deferred
            case "dropped": .dropped
            case "bounced": .bounced
            case "blocked": .blocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processed: "processed"
        case .delivered: "delivered"
        case .deferred: "deferred"
        case .dropped: "dropped"
        case .bounced: "bounced"
        case .blocked: "blocked"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.EmailLogsGetMessageByIdResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processed
        case delivered
        case deferred
        case dropped
        case bounced
        case blocked
        case other(String)
    }
}
