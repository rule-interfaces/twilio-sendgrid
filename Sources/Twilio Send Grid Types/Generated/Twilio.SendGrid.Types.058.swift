public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactdbList2xx: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: String
        public var recipientCount: Int64

        public init(id: Int64, name: String, recipientCount: Int64) {
            self.id = id
            self.name = name
            self.recipientCount = recipientCount
        }
    }
}
