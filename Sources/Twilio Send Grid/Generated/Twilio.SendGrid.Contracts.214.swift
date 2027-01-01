public import Twilio_Send_Grid_Contracts_3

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
        startTime: Int64? = nil,
        endTime: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        email: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Suppression.Unsubscribes.Reply.List] {
        try await self.contract.v3.suppression.unsubscribes.list(
            TwilioSendGridContracts3.V3.Suppression.Unsubscribes.Request.ListQuery(startTime: startTime, endTime: endTime, limit: limit, offset: offset, email: email),
            TwilioSendGridContracts3.V3.Suppression.Unsubscribes.Request.ListHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
