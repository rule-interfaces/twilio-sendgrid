public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validations: Validations.Interface, Sendable {
        public protocol Interface {
            var email: TwilioSendGridContracts1.V3.Validations.Email { get }
        }
    }
}

extension TwilioSendGridContracts1.V3.Validations: HTTP.Interface {}
