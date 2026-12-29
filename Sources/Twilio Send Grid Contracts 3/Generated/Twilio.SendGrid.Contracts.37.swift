public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts3.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MailboxProviders: MailboxProviders.Interface, Sendable {
        public protocol Interface {
            var stats: TwilioSendGridContracts3.V3.MailboxProviders.Stats { get }
        }
    }
}

extension TwilioSendGridContracts3.V3.MailboxProviders: HTTP.Interface {}
