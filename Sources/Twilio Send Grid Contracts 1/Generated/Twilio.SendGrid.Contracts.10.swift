public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts1.V3.Whitelabel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dns: Dns.Interface, Sendable {
        public protocol Interface {
            var email: TwilioSendGridContracts1.V3.Whitelabel.Dns.Email { get }
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Dns: HTTP.Interface {}
