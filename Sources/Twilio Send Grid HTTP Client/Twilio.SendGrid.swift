#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import Twilio_Send_Grid_Access

    extension Twilio.SendGrid {
        public static func origin(of region: Twilio.SendGrid.Region = .global) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            switch region {
            case .global: try IETF.RFC.`3986`.URI("https://api.sendgrid.com")
            case .eu: try IETF.RFC.`3986`.URI("https://api.eu.sendgrid.com")
            }
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: Twilio.SendGrid.Key,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: key.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try client.origin(origin).bearer(bearer)
        }
    }
#endif
