public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridMailContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var mail: TwilioSendGridMailContracts.API.V3.Mail { get }
        }
    }
}

extension TwilioSendGridMailContracts.API.V3: HTTP.Interface {}
