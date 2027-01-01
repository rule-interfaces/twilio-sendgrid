public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3.Suppression.Bounces {
    public struct Classifications: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Suppression.Bounces {
    public var classifications: Twilio.SendGrid.Path.V3.Suppression.Bounces.Classifications { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Suppression.Bounces.Classifications {
    public func get(
        startDate: String? = nil,
        endDate: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetQuery {
        try await self.contract.v3.suppression.bounces.classifications.get(
            TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetQuery(startDate: startDate, endDate: endDate),
            TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetQueryHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
