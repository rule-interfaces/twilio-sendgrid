public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionTrackingSettings: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var htmlContent: String?
        public var landing: String?
        public var plainContent: String?
        public var replace: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(enabled: Bool? = nil, htmlContent: String? = nil, landing: String? = nil, plainContent: String? = nil, replace: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.enabled = enabled
            self.htmlContent = htmlContent
            self.landing = landing
            self.plainContent = plainContent
            self.replace = replace
            self.url = url
        }
    }
}
