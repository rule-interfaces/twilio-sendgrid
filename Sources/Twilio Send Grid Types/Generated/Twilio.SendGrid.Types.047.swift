public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SinglesendResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        public var status: Twilio.SendGrid.SinglesendResponse.Status?
        public var categories: [String]?
        public var sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sendTo: Twilio.SendGrid.SinglesendResponse.SendTo?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var emailConfig: Twilio.SendGrid.SinglesendResponse.EmailConfig?
        public var warnings: [Twilio.SendGrid.SinglesendResponse.Warnings]?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            status: Twilio.SendGrid.SinglesendResponse.Status? = nil,
            categories: [String]? = nil,
            sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sendTo: Twilio.SendGrid.SinglesendResponse.SendTo? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            emailConfig: Twilio.SendGrid.SinglesendResponse.EmailConfig? = nil,
            warnings: [Twilio.SendGrid.SinglesendResponse.Warnings]? = nil
        ) {
            self.id = id
            self.name = name
            self.status = status
            self.categories = categories
            self.sendAt = sendAt
            self.sendTo = sendTo
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.emailConfig = emailConfig
            self.warnings = warnings
        }
    }
}

extension Twilio.SendGrid.SinglesendResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "scheduled": .scheduled
            case "triggered": .triggered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .scheduled: "scheduled"
        case .triggered: "triggered"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.SinglesendResponse.EmailConfig.Editor {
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

extension Twilio.SendGrid.SinglesendResponse.EmailConfig {
    public enum Editor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case design
        case other(String)
    }
}

extension Twilio.SendGrid.SinglesendResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case scheduled
        case triggered
        case other(String)
    }
}

extension Twilio.SendGrid.SinglesendResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendTo: Hashable, Sendable, JSON.Coded {
        public var listIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var segmentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var all: Bool?

        public init(listIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, segmentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, all: Bool? = nil) {
            self.listIds = listIds
            self.segmentIds = segmentIds
            self.all = all
        }
    }
}

extension Twilio.SendGrid.SinglesendResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailConfig: Hashable, Sendable, JSON.Coded {
        public var subject: String?
        public var htmlContent: String?
        public var plainContent: String?
        public var generatePlainContent: Bool?
        public var designId: String?
        public var editor: Twilio.SendGrid.SinglesendResponse.EmailConfig.Editor?
        public var suppressionGroupId: Int64?
        public var customUnsubscribeUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var senderId: Int64?
        public var ipPool: String?

        public init(
            subject: String? = nil,
            htmlContent: String? = nil,
            plainContent: String? = nil,
            generatePlainContent: Bool? = nil,
            designId: String? = nil,
            editor: Twilio.SendGrid.SinglesendResponse.EmailConfig.Editor? = nil,
            suppressionGroupId: Int64? = nil,
            customUnsubscribeUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            senderId: Int64? = nil,
            ipPool: String? = nil
        ) {
            self.subject = subject
            self.htmlContent = htmlContent
            self.plainContent = plainContent
            self.generatePlainContent = generatePlainContent
            self.designId = designId
            self.editor = editor
            self.suppressionGroupId = suppressionGroupId
            self.customUnsubscribeUrl = customUnsubscribeUrl
            self.senderId = senderId
            self.ipPool = ipPool
        }
    }
}

extension Twilio.SendGrid.SinglesendResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Warnings: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var field: String?
        public var warningId: String?

        public init(message: String? = nil, field: String? = nil, warningId: String? = nil) {
            self.message = message
            self.field = field
            self.warningId = warningId
        }
    }
}
