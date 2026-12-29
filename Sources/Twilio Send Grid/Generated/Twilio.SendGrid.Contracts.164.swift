public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Recipients {
    public struct Erasejob: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Recipients {
    public var erasejob: Twilio.SendGrid.Path.V3.Recipients.Erasejob { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Recipients.Erasejob {
    public func create(
        _ headers: TwilioSendGridContracts3.V3.Recipients.Erasejob.Request.CreateHeaders,
        _ request: TwilioSendGridContracts3.V3.Recipients.Erasejob.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.RecipientsDataErasureJobId {
        try await self.contract.v3.recipients.erasejob.create(headers, request)
    }
}
