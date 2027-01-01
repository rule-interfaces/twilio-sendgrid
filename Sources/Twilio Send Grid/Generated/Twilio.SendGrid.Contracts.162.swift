public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3 {
    public struct PartnerSettings: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var partnerSettings: Twilio.SendGrid.Path.V3.PartnerSettings { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.PartnerSettings {
    public func get(limit: Int64? = nil, offset: Int64? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.PartnerSettings.Reply.Get {
        try await self.contract.v3.partnerSettings.get(
            TwilioSendGridContracts3.V3.PartnerSettings.Request.GetQuery(limit: limit, offset: offset),
            TwilioSendGridContracts3.V3.PartnerSettings.Request.GetHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
