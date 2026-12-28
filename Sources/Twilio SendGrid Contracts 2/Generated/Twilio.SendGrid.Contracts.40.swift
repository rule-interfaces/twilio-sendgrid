public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts2.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SendIps: SendIps.Interface, Sendable {
        public protocol Interface {
            var ips: TwilioSendGridContracts2.V3.SendIps.Ips { get }
            var pools: TwilioSendGridContracts2.V3.SendIps.Pools { get }
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps: HTTP.Interface {}
