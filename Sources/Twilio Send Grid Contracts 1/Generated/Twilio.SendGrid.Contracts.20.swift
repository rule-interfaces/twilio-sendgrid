public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Whitelabel: Whitelabel.Interface, Sendable {
        public protocol Interface {
            var dns: TwilioSendGridContracts1.V3.Whitelabel.Dns { get }
            var domains: TwilioSendGridContracts1.V3.Whitelabel.Domains { get }
            var links: TwilioSendGridContracts1.V3.Whitelabel.Links { get }
            var ips: TwilioSendGridContracts1.V3.Whitelabel.Ips { get }
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel: HTTP.Interface {}
