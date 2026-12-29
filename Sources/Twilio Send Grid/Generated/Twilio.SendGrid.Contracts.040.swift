public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User {
    public struct ScheduledSends: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User {
    public var scheduledSends: Twilio.SendGrid.Path.V3.User.ScheduledSends { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.User.ScheduledSends {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.ScheduledSendStatus] {
        try await self.contract.v3.user.scheduledSends.list(TwilioSendGridContracts1.V3.User.ScheduledSends.Request.ListHeaders(onBehalfOf: onBehalfOf))
    }

    public func create(
        _ headers: TwilioSendGridContracts1.V3.User.ScheduledSends.Request.CreateHeaders,
        _ request: TwilioSendGridContracts1.V3.User.ScheduledSends.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ScheduledSendStatus {
        try await self.contract.v3.user.scheduledSends.create(headers, request)
    }
}
