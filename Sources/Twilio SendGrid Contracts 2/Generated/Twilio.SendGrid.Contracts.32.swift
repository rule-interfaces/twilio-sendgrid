public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts2.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Marketing: Marketing.Interface, Sendable {
        public protocol Interface {
            var integrations: TwilioSendGridContracts2.V3.Marketing.Integrations { get }
            var contacts: TwilioSendGridContracts2.V3.Marketing.Contacts { get }
            var fieldDefinitions: TwilioSendGridContracts2.V3.Marketing.FieldDefinitions { get }
            var lists: TwilioSendGridContracts2.V3.Marketing.Lists { get }
            var segments: TwilioSendGridContracts2.V3.Marketing.Segments { get }
            var senders: TwilioSendGridContracts2.V3.Marketing.Senders { get }
            var singlesends: TwilioSendGridContracts2.V3.Marketing.Singlesends { get }
            var stats: TwilioSendGridContracts2.V3.Marketing.Stats { get }
            var test: TwilioSendGridContracts2.V3.Marketing.Test { get }
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing: HTTP.Interface {}
