public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts2.V3.Marketing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            var automations: TwilioSendGridContracts2.V3.Marketing.Stats.Automations { get }
            var singlesends: TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends { get }
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats: HTTP.Interface {}
