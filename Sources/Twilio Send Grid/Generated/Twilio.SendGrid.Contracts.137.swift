public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Contactdb {
    public struct ReservedFields: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb {
    public var reservedFields: Twilio.SendGrid.Path.V3.Contactdb.ReservedFields { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.ReservedFields {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.ReservedFields.Reply.Get {
        try await self.contract.v3.contactdb.reservedFields.get(TwilioSendGridContracts2.V3.Contactdb.ReservedFields.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }
}
