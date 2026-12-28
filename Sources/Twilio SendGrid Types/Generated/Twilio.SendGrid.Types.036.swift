import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var contactCount: Int64?
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.SelfMetadata?

        public init(id: String? = nil, name: String? = nil, contactCount: Int64? = nil, metadata: Twilio.SendGrid.SelfMetadata? = nil) {
            self.id = id
            self.name = name
            self.contactCount = contactCount
            self.metadata = metadata
        }
    }
}
