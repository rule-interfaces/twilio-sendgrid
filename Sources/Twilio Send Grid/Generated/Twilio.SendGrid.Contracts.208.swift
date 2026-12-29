public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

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
        _ query: TwilioSendGridContracts3.V3.Suppression.Blocks.Request.ListQuery,
        _ headers: TwilioSendGridContracts3.V3.Suppression.Blocks.Request.ListQueryHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Suppression.Blocks.Reply.ListQuery] {
        try await self.contract.v3.suppression.blocks.list(query, headers)
    }

    public func delete(
        _ headers: TwilioSendGridContracts3.V3.Suppression.Blocks.Request.DeleteHeaders2,
        _ request: TwilioSendGridContracts3.V3.Suppression.Blocks.Request.DeleteHeaders
    ) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.suppression.blocks.delete(headers, request)
    }
}
