import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Contactdb.Recipients {
    public struct Count: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Recipients {
    public var count: Twilio.SendGrid.Path.V3.Contactdb.Recipients.Count { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Recipients.Count {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbRecipientCount200 {
        try await self.contract.v3.contactdb.recipients.count.get(TwilioSendGridContracts2.V3.Contactdb.Recipients.Count.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }
}
