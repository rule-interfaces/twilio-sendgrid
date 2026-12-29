public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LmcContactdbErrorResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Twilio.SendGrid.LmcContactdbErrorResponse.Errors]?
        public var id: String?

        public init(errors: [Twilio.SendGrid.LmcContactdbErrorResponse.Errors]? = nil, id: String? = nil) {
            self.errors = errors
            self.id = id
        }
    }
}

extension Twilio.SendGrid.LmcContactdbErrorResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var field: String?
        public var help: JSON?

        public init(message: String? = nil, field: String? = nil, help: JSON? = nil) {
            self.message = message
            self.field = field
            self.help = help
        }
    }
}
