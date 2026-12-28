public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts2.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contactdb: Contactdb.Interface, Sendable {
        public protocol Interface {
            var customFields: TwilioSendGridContracts2.V3.Contactdb.CustomFields { get }
            var lists: TwilioSendGridContracts2.V3.Contactdb.Lists { get }
            var recipients: TwilioSendGridContracts2.V3.Contactdb.Recipients { get }
            var reservedFields: TwilioSendGridContracts2.V3.Contactdb.ReservedFields { get }
            var segments: TwilioSendGridContracts2.V3.Contactdb.Segments { get }
            var status: TwilioSendGridContracts2.V3.Contactdb.Status { get }
            var exports: TwilioSendGridContracts2.V3.Contactdb.Exports { get }
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb: HTTP.Interface {}
