public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct MailSettings: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var mailSettings: Twilio.SendGrid.Path.V3.MailSettings { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.MailSettings {
    public func get(
        _ query: TwilioSendGridContracts3.V3.MailSettings.Request.GetQuery,
        _ headers: TwilioSendGridContracts3.V3.MailSettings.Request.GetHeaders
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.MailSettings.Reply.Get {
        try await self.contract.v3.mailSettings.get(query, headers)
    }
}
