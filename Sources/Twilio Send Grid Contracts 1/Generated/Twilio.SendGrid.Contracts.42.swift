public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts1.V3.User.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Parse: Parse.Interface, Sendable {
        public protocol Interface {
            var settings: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings { get }
            var stats: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats { get }
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse: HTTP.Interface {}
