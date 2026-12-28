public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventWebhookAllResponse: Hashable, Sendable, JSON.Coded {
        public var maxAllowed: Double?
        public var webhooks: [Twilio.SendGrid.EventWebhookSignedResponse]?

        public init(maxAllowed: Double? = nil, webhooks: [Twilio.SendGrid.EventWebhookSignedResponse]? = nil) {
            self.maxAllowed = maxAllowed
            self.webhooks = webhooks
        }
    }
}
