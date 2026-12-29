public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Partners: Partners.Interface, Sendable {
        public protocol Interface {
            var accounts: TwilioSendGridContracts1.V3.Partners.Accounts { get }
            var offerings: TwilioSendGridContracts1.V3.Partners.Offerings { get }
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners: HTTP.Interface {}
