public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3.Suppression {
    public struct Blocks: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Suppression {
    public var blocks: Twilio.SendGrid.Path.V3.Suppression.Blocks { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Suppression.Blocks {
    public func list(
        startTime: Int64? = nil,
        endTime: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        email: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Suppression.Blocks.Reply.ListQuery] {
        try await self.contract.v3.suppression.blocks.list(
            TwilioSendGridContracts3.V3.Suppression.Blocks.Request.ListQuery(startTime: startTime, endTime: endTime, limit: limit, offset: offset, email: email),
            TwilioSendGridContracts3.V3.Suppression.Blocks.Request.ListQueryHeaders(onBehalfOf: onBehalfOf)
        )
    }

    public func delete(deleteAll: Bool? = nil, emails: [String]? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.suppression.blocks.delete(
            TwilioSendGridContracts3.V3.Suppression.Blocks.Request.DeleteHeaders2(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.Suppression.Blocks.Request.DeleteHeaders(deleteAll: deleteAll, emails: emails)
        )
    }
}
