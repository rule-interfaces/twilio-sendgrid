public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutmoationsLinkStatsResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Twilio.SendGrid.AutmoationsLinkStatsResponse.Results]
        public var totalClicks: Int64
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.LinkTrackingMetadata

        public init(results: [Twilio.SendGrid.AutmoationsLinkStatsResponse.Results], totalClicks: Int64, metadata: Twilio.SendGrid.LinkTrackingMetadata) {
            self.results = results
            self.totalClicks = totalClicks
            self.metadata = metadata
        }
    }
}

extension Twilio.SendGrid.AutmoationsLinkStatsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var stepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var clicks: Int64
        public var urlLocation: Int64?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, stepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, clicks: Int64, urlLocation: Int64? = nil) {
            self.url = url
            self.stepId = stepId
            self.clicks = clicks
            self.urlLocation = urlLocation
        }
    }
}
