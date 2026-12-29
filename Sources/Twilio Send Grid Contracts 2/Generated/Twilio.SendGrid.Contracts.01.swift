public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integrations: Integrations.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Integrations.Reply.List
            func create(_ request: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Integration
            func delete(_ query: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.DeleteQuery) async throws(Twilio.SendGrid.Failure)
            func get(id: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Integration
            func update(id: String, _ request: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Integration
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/integrations"
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/marketing/integrations"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/marketing/integrations"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Integrations.Request.DeleteQuery.self).minimum(1, "ids") { $0.ids.elements.count }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/integrations"
        \.id
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/marketing/integrations"
        \.id
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let destination: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Destination
        public var filters: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Filters
        public var properties: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Properties
        public var label: String?

        public init(
            filters: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Filters,
            properties: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Properties,
            label: String? = nil
        ) {
            self.filters = filters
            self.properties = properties
            self.label = label
            self.destination = .segment
        }

        private init(
            destination: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Destination,
            filters: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Filters,
            properties: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Properties,
            label: String?
        ) {
            self.destination = destination
            self.filters = filters
            self.properties = properties
            self.label = label
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var ids: Twilio.SendGrid.Joined<String>

        public init(ids: Twilio.SendGrid.Joined<String>) {
            self.ids = ids
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var destination: String?
        public var filters: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update.Filters?
        public var properties: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update.Properties?
        public var label: String?

        public init(
            destination: String? = nil,
            filters: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update.Filters? = nil,
            properties: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update.Properties? = nil,
            label: String? = nil
        ) {
            self.destination = destination
            self.filters = filters
            self.properties = properties
            self.label = label
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Twilio.SendGrid.Integration]?

        public init(result: [Twilio.SendGrid.Integration]? = nil) {
            self.result = result
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Destination {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Filters.EmailEvents {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "drop": .drop
            case "processed": .processed
            case "deferred": .deferred
            case "group_unsubscribe": .groupUnsubscribe
            case "bounce": .bounce
            case "delivered": .delivered
            case "click": .click
            case "unsubscribe": .unsubscribe
            case "open": .open
            case "group_resubscribe": .groupResubscribe
            case "spamreport": .spamreport
            case "machine_opened": .machineOpened
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .drop: "drop"
        case .processed: "processed"
        case .deferred: "deferred"
        case .groupUnsubscribe: "group_unsubscribe"
        case .bounce: "bounce"
        case .delivered: "delivered"
        case .click: "click"
        case .unsubscribe: "unsubscribe"
        case .open: "open"
        case .groupResubscribe: "group_resubscribe"
        case .spamreport: "spamreport"
        case .machineOpened: "machine_opened"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Filters {
    public enum EmailEvents: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drop
        case processed
        case deferred
        case groupUnsubscribe
        case bounce
        case delivered
        case click
        case unsubscribe
        case open
        case groupResubscribe
        case spamreport
        case machineOpened
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Properties.DestinationRegion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EU": .eu
            case "US": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "EU"
        case .us: "US"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Properties {
    public enum DestinationRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create {
    public enum Destination: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case segment = "Segment"
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        public var emailEvents: [TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Filters.EmailEvents]

        public init(emailEvents: [TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Filters.EmailEvents]) {
            self.emailEvents = emailEvents
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var writeKey: String
        public var destinationRegion: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Properties.DestinationRegion

        public init(writeKey: String, destinationRegion: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Properties.DestinationRegion) {
            self.writeKey = writeKey
            self.destinationRegion = destinationRegion
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update.Filters.EmailEvents {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "drop": .drop
            case "processed": .processed
            case "deferred": .deferred
            case "group_unsubscribe": .groupUnsubscribe
            case "bounce": .bounce
            case "delivered": .delivered
            case "click": .click
            case "unsubscribe": .unsubscribe
            case "open": .open
            case "group_resubscribe": .groupResubscribe
            case "spamreport": .spamreport
            case "machine_opened": .machineOpened
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .drop: "drop"
        case .processed: "processed"
        case .deferred: "deferred"
        case .groupUnsubscribe: "group_unsubscribe"
        case .bounce: "bounce"
        case .delivered: "delivered"
        case .click: "click"
        case .unsubscribe: "unsubscribe"
        case .open: "open"
        case .groupResubscribe: "group_resubscribe"
        case .spamreport: "spamreport"
        case .machineOpened: "machine_opened"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update.Filters {
    public enum EmailEvents: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drop
        case processed
        case deferred
        case groupUnsubscribe
        case bounce
        case delivered
        case click
        case unsubscribe
        case open
        case groupResubscribe
        case spamreport
        case machineOpened
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update.Properties.DestinationRegion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EU": .eu
            case "US": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "EU"
        case .us: "US"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update.Properties {
    public enum DestinationRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        public var emailEvents: [TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update.Filters.EmailEvents]?

        public init(emailEvents: [TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update.Filters.EmailEvents]? = nil) {
            self.emailEvents = emailEvents
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var writeKey: String?
        public var destinationRegion: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update.Properties.DestinationRegion?

        public init(writeKey: String? = nil, destinationRegion: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update.Properties.DestinationRegion? = nil) {
            self.writeKey = writeKey
            self.destinationRegion = destinationRegion
        }
    }
}
