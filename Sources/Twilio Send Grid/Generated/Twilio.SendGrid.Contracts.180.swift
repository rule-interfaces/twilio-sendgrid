public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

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
        _ query: TwilioSendGridContracts3.V3.Categories.Request.ListQuery,
        _ headers: TwilioSendGridContracts3.V3.Categories.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Categories.Reply.List] {
        try await self.contract.v3.categories.list(query, headers)
    }
}
