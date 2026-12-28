public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts1.V3.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var event: TwilioSendGridContracts1.V3.User.Webhooks.Event { get }
            var parse: TwilioSendGridContracts1.V3.User.Webhooks.Parse { get }
            var security: TwilioSendGridContracts1.V3.User.Webhooks.Security { get }
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks: HTTP.Interface {}
