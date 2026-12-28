public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            var settings: TwilioSendGridContracts1.V3.User.Settings { get }
            var scheduledSends: TwilioSendGridContracts1.V3.User.ScheduledSends { get }
            var account: TwilioSendGridContracts1.V3.User.Account { get }
            var credits: TwilioSendGridContracts1.V3.User.Credits { get }
            var email: TwilioSendGridContracts1.V3.User.Email { get }
            var password: TwilioSendGridContracts1.V3.User.Password { get }
            var profile: TwilioSendGridContracts1.V3.User.Profile { get }
            var username: TwilioSendGridContracts1.V3.User.Username { get }
            var webhooks: TwilioSendGridContracts1.V3.User.Webhooks { get }
        }
    }
}

extension TwilioSendGridContracts1.V3.User: HTTP.Interface {}
