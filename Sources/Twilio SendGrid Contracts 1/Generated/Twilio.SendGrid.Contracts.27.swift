public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts1.V3.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var enforcedTls: TwilioSendGridContracts1.V3.User.Settings.EnforcedTls { get }
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Settings: HTTP.Interface {}
