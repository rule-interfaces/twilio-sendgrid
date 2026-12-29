public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Suppression {
    public struct Bounces: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Suppression {
    public var bounces: Twilio.SendGrid.Path.V3.Suppression.Bounces { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Suppression.Bounces {
    public func list(
        _ query: TwilioSendGridContracts3.V3.Suppression.Bounces.Request.ListQuery,
        _ headers: TwilioSendGridContracts3.V3.Suppression.Bounces.Request.ListQueryHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.BounceResponse] {
        try await self.contract.v3.suppression.bounces.list(query, headers)
    }

    public func delete(
        _ headers: TwilioSendGridContracts3.V3.Suppression.Bounces.Request.DeleteHeaders2,
        _ request: TwilioSendGridContracts3.V3.Suppression.Bounces.Request.DeleteHeaders
    ) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.suppression.bounces.delete(headers, request)
    }
}
