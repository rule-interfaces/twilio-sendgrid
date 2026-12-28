public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts3.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sso: Sso.Interface, Sendable {
        public protocol Interface {
            var certificates: TwilioSendGridContracts3.V3.Sso.Certificates { get }
            var integrations: TwilioSendGridContracts3.V3.Sso.Integrations { get }
            var teammates: TwilioSendGridContracts3.V3.Sso.Teammates { get }
        }
    }
}

extension TwilioSendGridContracts3.V3.Sso: HTTP.Interface {}
