public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3 {
    public struct MailSettings: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var mailSettings: Twilio.SendGrid.Path.V3.MailSettings { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.MailSettings {
    public func get(limit: Int64? = nil, offset: Int64? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.MailSettings.Reply.Get {
        try await self.contract.v3.mailSettings.get(
            TwilioSendGridContracts3.V3.MailSettings.Request.GetQuery(limit: limit, offset: offset),
            TwilioSendGridContracts3.V3.MailSettings.Request.GetHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
