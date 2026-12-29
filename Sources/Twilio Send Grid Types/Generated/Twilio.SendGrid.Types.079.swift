public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeqMetadata: Hashable, Sendable, JSON.Coded {
        public var nextParams: Twilio.SendGrid.SeqMetadata.NextParams?

        public init(nextParams: Twilio.SendGrid.SeqMetadata.NextParams? = nil) {
            self.nextParams = nextParams
        }
    }
}

extension Twilio.SendGrid.SeqMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NextParams: Hashable, Sendable, JSON.Coded {
        public var afterKey: String?

        public init(afterKey: String? = nil) {
            self.afterKey = afterKey
        }
    }
}
