public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts3.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Browsers: Browsers.Interface, Sendable {
        public protocol Interface {
            var stats: TwilioSendGridContracts3.V3.Browsers.Stats { get }
        }
    }
}

extension TwilioSendGridContracts3.V3.Browsers: HTTP.Interface {}
