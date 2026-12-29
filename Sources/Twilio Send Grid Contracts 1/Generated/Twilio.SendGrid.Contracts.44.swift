public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts1.V3.User.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Security: Security.Interface, Sendable {
        public protocol Interface {
            var policies: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies { get }
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security: HTTP.Interface {}
