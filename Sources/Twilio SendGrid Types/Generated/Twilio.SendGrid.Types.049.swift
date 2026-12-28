public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationsResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Twilio.SendGrid.AutomationsResponse.Results]
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.Metadata?

        public init(results: [Twilio.SendGrid.AutomationsResponse.Results], metadata: Twilio.SendGrid.Metadata? = nil) {
            self.results = results
            self.metadata = metadata
        }
    }
}

extension Twilio.SendGrid.AutomationsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var aggregation: String
        public var stepId: String
        public var stats: Twilio.SendGrid.Metrics?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, aggregation: String, stepId: String, stats: Twilio.SendGrid.Metrics? = nil) {
            self.id = id
            self.aggregation = aggregation
            self.stepId = stepId
            self.stats = stats
        }
    }
}
