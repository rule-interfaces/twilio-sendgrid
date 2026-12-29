public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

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
        _ query: TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetQuery,
        _ headers: TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetQueryHeaders
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetQuery {
        try await self.contract.v3.suppression.bounces.classifications.get(query, headers)
    }
}
