import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Contactdb.Recipients {
    public struct BillableCount: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Recipients {
    public var billableCount: Twilio.SendGrid.Path.V3.Contactdb.Recipients.BillableCount { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Recipients.BillableCount {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbRecipientCount200 {
        try await self.contract.v3.contactdb.recipients.billableCount.get(TwilioSendGridContracts2.V3.Contactdb.Recipients.BillableCount.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }
}
