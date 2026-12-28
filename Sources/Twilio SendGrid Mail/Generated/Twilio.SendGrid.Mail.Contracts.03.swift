public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridMailContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mail: Mail.Interface, Sendable {
        public protocol Interface {
            var batch: TwilioSendGridMailContracts.API.V3.Mail.Batch { get }
            var send: TwilioSendGridMailContracts.API.V3.Mail.Send { get }
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail: HTTP.Interface {}
