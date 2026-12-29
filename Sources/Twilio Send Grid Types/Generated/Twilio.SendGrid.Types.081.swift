public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsoIntegration: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var enabled: Bool
        public var signinUrl: String
        public var signoutUrl: String
        public var entityId: String
        public var lastUpdated: Double
        public var completedIntegration: Bool?
        public var id: String?
        public var singleSignonUrl: String?
        public var audienceUrl: String?

        public init(
            name: String,
            enabled: Bool,
            signinUrl: String,
            signoutUrl: String,
            entityId: String,
            lastUpdated: Double,
            completedIntegration: Bool? = nil,
            id: String? = nil,
            singleSignonUrl: String? = nil,
            audienceUrl: String? = nil
        ) {
            self.name = name
            self.enabled = enabled
            self.signinUrl = signinUrl
            self.signoutUrl = signoutUrl
            self.entityId = entityId
            self.lastUpdated = lastUpdated
            self.completedIntegration = completedIntegration
            self.id = id
            self.singleSignonUrl = singleSignonUrl
            self.audienceUrl = audienceUrl
        }
    }
}
