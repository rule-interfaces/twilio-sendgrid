public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridMailContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v3: TwilioSendGridMailContracts.API.V3 { get }
        }
    }
}

extension TwilioSendGridMailContracts.API: HTTP.Interface {}
