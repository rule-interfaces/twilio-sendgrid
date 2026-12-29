import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Contactdb {
    public struct Export: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb {
    public func export(_ id: String) -> Twilio.SendGrid.Path.V3.Contactdb.Export { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Export {
    public func get() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.RecipientExport { try await self.contract.v3.contactdb.exports.get(id: self.id) }
}
