public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts3.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recipients: Recipients.Interface, Sendable {
        public protocol Interface {
            var erasejob: TwilioSendGridContracts3.V3.Recipients.Erasejob { get }
        }
    }
}

extension TwilioSendGridContracts3.V3.Recipients: HTTP.Interface {}
