public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Contactdb {
    public struct Status: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb {
    public var status: Twilio.SendGrid.Path.V3.Contactdb.Status { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Status {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Status.Reply.Get {
        try await self.contract.v3.contactdb.status.get(TwilioSendGridContracts2.V3.Contactdb.Status.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }
}
