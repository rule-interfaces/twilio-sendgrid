public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuppressionGroup: Hashable, Sendable, JSON.Coded {
        public var id: Double
        public var name: String
        public var description: String
        public var isDefault: Bool?
        public var unsubscribes: Int64?

        public init(id: Double, name: String, description: String, isDefault: Bool? = nil, unsubscribes: Int64? = nil) {
            self.id = id
            self.name = name
            self.description = description
            self.isDefault = isDefault
            self.unsubscribes = unsubscribes
        }
    }
}
