public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactdbSegments: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var conditions: [Twilio.SendGrid.ContactdbSegmentsConditions]
        public var listId: Int64?
        public var recipientCount: Double?

        public init(name: String, conditions: [Twilio.SendGrid.ContactdbSegmentsConditions], listId: Int64? = nil, recipientCount: Double? = nil) {
            self.name = name
            self.conditions = conditions
            self.listId = listId
            self.recipientCount = recipientCount
        }
    }
}
