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
    public struct SinglesendsLinkStatsResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Twilio.SendGrid.SinglesendsLinkStatsResponse.Results]
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.LinkTrackingMetadata
        public var totalClicks: Int64?

        public init(results: [Twilio.SendGrid.SinglesendsLinkStatsResponse.Results], metadata: Twilio.SendGrid.LinkTrackingMetadata, totalClicks: Int64? = nil) {
            self.results = results
            self.metadata = metadata
            self.totalClicks = totalClicks
        }
    }
}

extension Twilio.SendGrid.SinglesendsLinkStatsResponse.Results.AbPhase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "send": .send
            case "test": .test
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .send: "send"
        case .test: "test"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.SinglesendsLinkStatsResponse.Results {
    public enum AbPhase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case test
        case all
        case other(String)
    }
}

extension Twilio.SendGrid.SinglesendsLinkStatsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var abVariation: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var abPhase: Twilio.SendGrid.SinglesendsLinkStatsResponse.Results.AbPhase
        public var clicks: Int64
        public var urlLocation: Int64?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            abVariation: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            abPhase: Twilio.SendGrid.SinglesendsLinkStatsResponse.Results.AbPhase,
            clicks: Int64,
            urlLocation: Int64? = nil
        ) {
            self.url = url
            self.abVariation = abVariation
            self.abPhase = abPhase
            self.clicks = clicks
            self.urlLocation = urlLocation
        }
    }
}
