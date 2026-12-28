public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailLogsGetMessagesByFilterResponse: Hashable, Sendable, JSON.Coded {
        public var messages: [Twilio.SendGrid.EmailLogsMessage]

        public init(messages: [Twilio.SendGrid.EmailLogsMessage]) {
            self.messages = messages
        }
    }
}
