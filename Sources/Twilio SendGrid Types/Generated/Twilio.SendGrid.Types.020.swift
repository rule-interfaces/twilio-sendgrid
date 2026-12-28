public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnforcedTlsRequestResponse: Hashable, Sendable, JSON.Coded {
        public var requireTls: Bool?
        public var requireValidCert: Bool?
        public var version: Double?

        public init(requireTls: Bool? = nil, requireValidCert: Bool? = nil, version: Double? = nil) {
            self.requireTls = requireTls
            self.requireValidCert = requireValidCert
            self.version = version
        }
    }
}
