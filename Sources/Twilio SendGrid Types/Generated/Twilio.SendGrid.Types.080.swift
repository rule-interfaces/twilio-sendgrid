public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsoCertificateBody: Hashable, Sendable, JSON.Coded {
        public var publicCertificate: String?
        public var id: Double?
        public var notBefore: Double?
        public var notAfter: Double?
        public var intergrationId: String?

        public init(publicCertificate: String? = nil, id: Double? = nil, notBefore: Double? = nil, notAfter: Double? = nil, intergrationId: String? = nil) {
            self.publicCertificate = publicCertificate
            self.id = id
            self.notBefore = notBefore
            self.notAfter = notAfter
            self.intergrationId = intergrationId
        }
    }
}
