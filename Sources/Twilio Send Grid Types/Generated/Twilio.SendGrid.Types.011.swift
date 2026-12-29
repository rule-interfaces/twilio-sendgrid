public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyResponse: Hashable, Sendable, JSON.Coded {
        public var apiKeyId: String?
        public var name: String?

        public init(apiKeyId: String? = nil, name: String? = nil) {
            self.apiKeyId = apiKeyId
            self.name = name
        }
    }
}
