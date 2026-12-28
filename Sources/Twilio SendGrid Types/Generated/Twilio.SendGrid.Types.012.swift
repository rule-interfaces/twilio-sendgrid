public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyScopesResponse: Hashable, Sendable, JSON.Coded {
        public var scopes: [String]?
        public var apiKeyId: String?
        public var name: String?

        public init(scopes: [String]? = nil, apiKeyId: String? = nil, name: String? = nil) {
            self.scopes = scopes
            self.apiKeyId = apiKeyId
            self.name = name
        }
    }
}
