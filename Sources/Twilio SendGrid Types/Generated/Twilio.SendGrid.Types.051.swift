public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SinglesendsResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Twilio.SendGrid.SinglesendsResponse.Results]
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.Metadata

        public init(results: [Twilio.SendGrid.SinglesendsResponse.Results], metadata: Twilio.SendGrid.Metadata) {
            self.results = results
            self.metadata = metadata
        }
    }
}

extension Twilio.SendGrid.SinglesendsResponse.Results.AbPhase {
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

extension Twilio.SendGrid.SinglesendsResponse.Results {
    public enum AbPhase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case test
        case all
        case other(String)
    }
}

extension Twilio.SendGrid.SinglesendsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var abVariation: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var abPhase: Twilio.SendGrid.SinglesendsResponse.Results.AbPhase
        public var aggregation: String?
        public var stats: Twilio.SendGrid.Metrics?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            abVariation: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            abPhase: Twilio.SendGrid.SinglesendsResponse.Results.AbPhase,
            aggregation: String? = nil,
            stats: Twilio.SendGrid.Metrics? = nil
        ) {
            self.id = id
            self.abVariation = abVariation
            self.abPhase = abPhase
            self.aggregation = aggregation
            self.stats = stats
        }
    }
}
