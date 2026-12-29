public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Suppression {
    public struct Unsubscribes: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Suppression {
    public var unsubscribes: Twilio.SendGrid.Path.V3.Suppression.Unsubscribes { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Suppression.Unsubscribes {
    public func list(
        _ query: TwilioSendGridContracts3.V3.Suppression.Unsubscribes.Request.ListQuery,
        _ headers: TwilioSendGridContracts3.V3.Suppression.Unsubscribes.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Suppression.Unsubscribes.Reply.List] {
        try await self.contract.v3.suppression.unsubscribes.list(query, headers)
    }
}
