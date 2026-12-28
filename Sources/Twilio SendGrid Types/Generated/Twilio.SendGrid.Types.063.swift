public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactdbSegmentsId200: Hashable, Sendable, JSON.Coded {
        public var id: Double
        public var name: String
        public var conditions: [Twilio.SendGrid.ContactdbSegmentsConditions]
        public var listId: Int64?
        public var recipientCount: Double?

        public init(id: Double, name: String, conditions: [Twilio.SendGrid.ContactdbSegmentsConditions], listId: Int64? = nil, recipientCount: Double? = nil) {
            self.id = id
            self.name = name
            self.conditions = conditions
            self.listId = listId
            self.recipientCount = recipientCount
        }
    }
}
