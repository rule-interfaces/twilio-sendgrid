public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenEvent: Hashable, Sendable, JSON.Coded {
        public let event: Twilio.SendGrid.OpenEvent.Event
        public var email: String
        public var sgMessageId: String
        public var sgEventId: String
        public var timestamp: Int64
        public var url: String?
        public var ip: String?
        public var useragent: String?
        public var category: [String]?
        public var asmGroupId: Int64?
        public var sgContentType: Twilio.SendGrid.OpenEvent.SgContentType?
        public var sgMachineOpen: Bool?
        public var customArgs: [String: String]?

        public init(
            email: String,
            sgMessageId: String,
            sgEventId: String,
            timestamp: Int64,
            url: String? = nil,
            ip: String? = nil,
            useragent: String? = nil,
            category: [String]? = nil,
            asmGroupId: Int64? = nil,
            sgContentType: Twilio.SendGrid.OpenEvent.SgContentType? = nil,
            sgMachineOpen: Bool? = nil,
            customArgs: [String: String]? = nil
        ) {
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.url = url
            self.ip = ip
            self.useragent = useragent
            self.category = category
            self.asmGroupId = asmGroupId
            self.sgContentType = sgContentType
            self.sgMachineOpen = sgMachineOpen
            self.customArgs = customArgs
            self.event = .open
        }

        private init(
            event: Twilio.SendGrid.OpenEvent.Event,
            email: String,
            sgMessageId: String,
            sgEventId: String,
            timestamp: Int64,
            url: String?,
            ip: String?,
            useragent: String?,
            category: [String]?,
            asmGroupId: Int64?,
            sgContentType: Twilio.SendGrid.OpenEvent.SgContentType?,
            sgMachineOpen: Bool?,
            customArgs: [String: String]?
        ) {
            self.event = event
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.url = url
            self.ip = ip
            self.useragent = useragent
            self.category = category
            self.asmGroupId = asmGroupId
            self.sgContentType = sgContentType
            self.sgMachineOpen = sgMachineOpen
            self.customArgs = customArgs
        }
    }
}

extension Twilio.SendGrid.OpenEvent.Event {
    public var description: String { rawValue }
}

extension Twilio.SendGrid.OpenEvent.SgContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "html": .html
            case "text": .text
            case "header": .header
            case "amp": .amp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .html: "html"
        case .text: "text"
        case .header: "header"
        case .amp: "amp"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.OpenEvent {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case open
    }
}

extension Twilio.SendGrid.OpenEvent {
    public enum SgContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case html
        case text
        case header
        case amp
        case other(String)
    }
}
