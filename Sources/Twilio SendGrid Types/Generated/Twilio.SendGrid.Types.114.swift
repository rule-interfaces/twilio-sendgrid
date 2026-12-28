public import JSON

extension Twilio.SendGrid {
    public enum EmailLogsEvent: Hashable, Sendable, JSON.Coded {
        indirect case bounceEvent(Twilio.SendGrid.BounceEvent)
        indirect case clickEvent(Twilio.SendGrid.ClickEvent)
        indirect case deferredEvent(Twilio.SendGrid.DeferredEvent)
        indirect case deliveredEvent(Twilio.SendGrid.DeliveredEvent)
        indirect case droppedEvent(Twilio.SendGrid.DroppedEvent)
        indirect case openEvent(Twilio.SendGrid.OpenEvent)
        indirect case processedEvent(Twilio.SendGrid.ProcessedEvent)
        indirect case receivedEvent(Twilio.SendGrid.ReceivedEvent)
        indirect case spamReportEvent(Twilio.SendGrid.SpamReportEvent)
        indirect case groupUnsubscribeEvent(Twilio.SendGrid.GroupUnsubscribeEvent)
        indirect case groupResubscribeEvent(Twilio.SendGrid.GroupResubscribeEvent)
        indirect case unsubscribeEvent(Twilio.SendGrid.UnsubscribeEvent)
        case other(JSON)
    }
}

extension Twilio.SendGrid.EmailLogsEvent {
    public static var coder: Twilio.SendGrid.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["event"] == .string("received") { return .receivedEvent(try Twilio.SendGrid.ReceivedEvent.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("deferred") { return .deferredEvent(try Twilio.SendGrid.DeferredEvent.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("delivered") { return .deliveredEvent(try Twilio.SendGrid.DeliveredEvent.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("bounce") { return .bounceEvent(try Twilio.SendGrid.BounceEvent.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("processed") { return .processedEvent(try Twilio.SendGrid.ProcessedEvent.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("unsubscribe") { return .unsubscribeEvent(try Twilio.SendGrid.UnsubscribeEvent.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("click") { return .clickEvent(try Twilio.SendGrid.ClickEvent.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("open") { return .openEvent(try Twilio.SendGrid.OpenEvent.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("spamreport") { return .spamReportEvent(try Twilio.SendGrid.SpamReportEvent.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("group_unsubscribe") { return .groupUnsubscribeEvent(try Twilio.SendGrid.GroupUnsubscribeEvent.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("group_resubscribe") { return .groupResubscribeEvent(try Twilio.SendGrid.GroupResubscribeEvent.coder.parse(json: json)) }
                if json.isObject && (json["event"] == .string("cancel_drop") || json["event"] == .string("dropped")) { return .droppedEvent(try Twilio.SendGrid.DroppedEvent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bounceEvent(let value): try Twilio.SendGrid.BounceEvent.coder.json(value)
                case .clickEvent(let value): try Twilio.SendGrid.ClickEvent.coder.json(value)
                case .deferredEvent(let value): try Twilio.SendGrid.DeferredEvent.coder.json(value)
                case .deliveredEvent(let value): try Twilio.SendGrid.DeliveredEvent.coder.json(value)
                case .droppedEvent(let value): try Twilio.SendGrid.DroppedEvent.coder.json(value)
                case .openEvent(let value): try Twilio.SendGrid.OpenEvent.coder.json(value)
                case .processedEvent(let value): try Twilio.SendGrid.ProcessedEvent.coder.json(value)
                case .receivedEvent(let value): try Twilio.SendGrid.ReceivedEvent.coder.json(value)
                case .spamReportEvent(let value): try Twilio.SendGrid.SpamReportEvent.coder.json(value)
                case .groupUnsubscribeEvent(let value): try Twilio.SendGrid.GroupUnsubscribeEvent.coder.json(value)
                case .groupResubscribeEvent(let value): try Twilio.SendGrid.GroupResubscribeEvent.coder.json(value)
                case .unsubscribeEvent(let value): try Twilio.SendGrid.UnsubscribeEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
