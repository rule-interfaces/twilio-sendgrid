public import Twilio_Send_Grid_Contracts_1

extension Twilio.SendGrid.Path.V3.User {
    public struct ScheduledSend: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let batchId: String
    }
}

extension Twilio.SendGrid.Path.V3.User {
    public func scheduledSend(_ batchId: String) -> Twilio.SendGrid.Path.V3.User.ScheduledSend { .init(contract: contract, batchId: batchId) }
}

extension Twilio.SendGrid.Path.V3.User.ScheduledSend {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.ScheduledSendStatus] {
        try await self.contract.v3.user.scheduledSends.list(batchId: self.batchId, TwilioSendGridContracts1.V3.User.ScheduledSends.Request.ListBatchIdHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(status: TwilioSendGridContracts1.V3.User.ScheduledSends.Request.Update.Status, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.user.scheduledSends.update(
            batchId: self.batchId,
            TwilioSendGridContracts1.V3.User.ScheduledSends.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.User.ScheduledSends.Request.Update(status: status)
        )
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.user.scheduledSends.delete(batchId: self.batchId, TwilioSendGridContracts1.V3.User.ScheduledSends.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }
}
