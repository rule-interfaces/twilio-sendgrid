public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts1.V3.User.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Event: Event.Interface, Sendable {
        public protocol Interface {
            var settings: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings { get }
            var test: TwilioSendGridContracts1.V3.User.Webhooks.Event.Test { get }
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event: HTTP.Interface {}
