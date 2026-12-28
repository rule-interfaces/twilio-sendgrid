public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var integrationId: String?
        public var userId: String?
        public var filters: Twilio.SendGrid.Integration.Filters?
        public var properties: Twilio.SendGrid.Integration.Properties?
        public var label: String?
        public var destination: String?

        public init(
            integrationId: String? = nil,
            userId: String? = nil,
            filters: Twilio.SendGrid.Integration.Filters? = nil,
            properties: Twilio.SendGrid.Integration.Properties? = nil,
            label: String? = nil,
            destination: String? = nil
        ) {
            self.integrationId = integrationId
            self.userId = userId
            self.filters = filters
            self.properties = properties
            self.label = label
            self.destination = destination
        }
    }
}

extension Twilio.SendGrid.Integration.Filters.EmailEvents {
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

extension Twilio.SendGrid.Integration.Filters {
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

extension Twilio.SendGrid.Integration.Properties.DestinationRegion {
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

extension Twilio.SendGrid.Integration.Properties {
    public enum DestinationRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case other(String)
    }
}

extension Twilio.SendGrid.Integration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        public var emailEvents: [Twilio.SendGrid.Integration.Filters.EmailEvents]?

        public init(emailEvents: [Twilio.SendGrid.Integration.Filters.EmailEvents]? = nil) {
            self.emailEvents = emailEvents
        }
    }
}

extension Twilio.SendGrid.Integration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var writeKey: String?
        public var destinationRegion: Twilio.SendGrid.Integration.Properties.DestinationRegion?

        public init(writeKey: String? = nil, destinationRegion: Twilio.SendGrid.Integration.Properties.DestinationRegion? = nil) {
            self.writeKey = writeKey
            self.destinationRegion = destinationRegion
        }
    }
}
