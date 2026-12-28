public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Campaigns2xx: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var status: String
        public var subject: String?
        public var senderId: Int64?
        public var listIds: [Int64]?
        public var segmentIds: [Int64]?
        public var categories: [String]?
        public var suppressionGroupId: Int64?
        public var customUnsubscribeUrl: String?
        public var ipPool: String?
        public var htmlContent: String?
        public var plainContent: String?
        public var editor: Twilio.SendGrid.Campaigns2xx.Editor?
        public var id: Int64?

        public init(
            title: String,
            status: String,
            subject: String? = nil,
            senderId: Int64? = nil,
            listIds: [Int64]? = nil,
            segmentIds: [Int64]? = nil,
            categories: [String]? = nil,
            suppressionGroupId: Int64? = nil,
            customUnsubscribeUrl: String? = nil,
            ipPool: String? = nil,
            htmlContent: String? = nil,
            plainContent: String? = nil,
            editor: Twilio.SendGrid.Campaigns2xx.Editor? = nil,
            id: Int64? = nil
        ) {
            self.title = title
            self.status = status
            self.subject = subject
            self.senderId = senderId
            self.listIds = listIds
            self.segmentIds = segmentIds
            self.categories = categories
            self.suppressionGroupId = suppressionGroupId
            self.customUnsubscribeUrl = customUnsubscribeUrl
            self.ipPool = ipPool
            self.htmlContent = htmlContent
            self.plainContent = plainContent
            self.editor = editor
            self.id = id
        }
    }
}

extension Twilio.SendGrid.Campaigns2xx.Editor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "code": .code
            case "design": .design
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .code: "code"
        case .design: "design"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.Campaigns2xx {
    public enum Editor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case design
        case other(String)
    }
}
