public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts3.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suppression: Suppression.Interface, Sendable {
        public protocol Interface {
            var blocks: TwilioSendGridContracts3.V3.Suppression.Blocks { get }
            var bounces: TwilioSendGridContracts3.V3.Suppression.Bounces { get }
            var invalidEmails: TwilioSendGridContracts3.V3.Suppression.InvalidEmails { get }
            var spamReports: TwilioSendGridContracts3.V3.Suppression.SpamReports { get }
            var unsubscribes: TwilioSendGridContracts3.V3.Suppression.Unsubscribes { get }
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression: HTTP.Interface {}
