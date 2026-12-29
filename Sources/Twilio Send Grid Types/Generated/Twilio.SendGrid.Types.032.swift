public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfMetadata: Hashable, Sendable, JSON.Coded {
        public var `self`: String?

        public init(self _self: String? = nil) {
            self.`self` = _self
        }
    }
}
