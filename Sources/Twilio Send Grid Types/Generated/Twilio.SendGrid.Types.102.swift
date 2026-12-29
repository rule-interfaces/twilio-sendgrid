public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleAnalyticsSettings: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var utmCampaign: String?
        public var utmContent: String?
        public var utmMedium: String?
        public var utmSource: String?
        public var utmTerm: String?

        public init(enabled: Bool? = nil, utmCampaign: String? = nil, utmContent: String? = nil, utmMedium: String? = nil, utmSource: String? = nil, utmTerm: String? = nil) {
            self.enabled = enabled
            self.utmCampaign = utmCampaign
            self.utmContent = utmContent
            self.utmMedium = utmMedium
            self.utmSource = utmSource
            self.utmTerm = utmTerm
        }
    }
}
