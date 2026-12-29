public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts3.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Geo: Geo.Interface, Sendable {
        public protocol Interface {
            var stats: TwilioSendGridContracts3.V3.Geo.Stats { get }
        }
    }
}

extension TwilioSendGridContracts3.V3.Geo: HTTP.Interface {}
