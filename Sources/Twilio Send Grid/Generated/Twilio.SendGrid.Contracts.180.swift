public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3 {
    public struct Categories: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var categories: Twilio.SendGrid.Path.V3.Categories { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Categories {
    public func list(
        limit: Int64? = nil,
        category: String? = nil,
        offset: Int64? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Categories.Reply.List] {
        try await self.contract.v3.categories.list(
            TwilioSendGridContracts3.V3.Categories.Request.ListQuery(limit: limit, category: category, offset: offset),
            TwilioSendGridContracts3.V3.Categories.Request.ListHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
