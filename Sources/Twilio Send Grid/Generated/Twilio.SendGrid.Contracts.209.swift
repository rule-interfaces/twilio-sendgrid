import Twilio_Send_Grid_Contracts_3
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
        startTime: Int64? = nil,
        endTime: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        email: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.BounceResponse] {
        try await self.contract.v3.suppression.bounces.list(
            TwilioSendGridContracts3.V3.Suppression.Bounces.Request.ListQuery(startTime: startTime, endTime: endTime, limit: limit, offset: offset, email: email),
            TwilioSendGridContracts3.V3.Suppression.Bounces.Request.ListQueryHeaders(onBehalfOf: onBehalfOf)
        )
    }

    public func delete(deleteAll: Bool? = nil, emails: [String]? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.suppression.bounces.delete(
            TwilioSendGridContracts3.V3.Suppression.Bounces.Request.DeleteHeaders2(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.Suppression.Bounces.Request.DeleteHeaders(deleteAll: deleteAll, emails: emails)
        )
    }
}
