public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts3.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Devices: Devices.Interface, Sendable {
        public protocol Interface {
            var stats: TwilioSendGridContracts3.V3.Devices.Stats { get }
        }
    }
}

extension TwilioSendGridContracts3.V3.Devices: HTTP.Interface {}
