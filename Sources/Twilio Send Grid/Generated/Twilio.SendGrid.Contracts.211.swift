public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3.Suppression.Bounces {
    public struct Classification: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let classification: String
    }
}

extension Twilio.SendGrid.Path.V3.Suppression.Bounces {
    public func classification(_ classification: String) -> Twilio.SendGrid.Path.V3.Suppression.Bounces.Classification { .init(contract: contract, classification: classification) }
}

extension Twilio.SendGrid.Path.V3.Suppression.Bounces.Classification {
    public func get(
        startDate: String? = nil,
        endDate: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetClassification {
        try await self.contract.v3.suppression.bounces.classifications.get(
            classification: self.classification,
            TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetClassificationQuery(startDate: startDate, endDate: endDate),
            TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetClassificationHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
