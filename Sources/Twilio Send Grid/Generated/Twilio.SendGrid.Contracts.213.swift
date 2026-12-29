public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Suppression {
    public struct SpamReports: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Suppression {
    public var spamReports: Twilio.SendGrid.Path.V3.Suppression.SpamReports { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Suppression.SpamReports {
    public func list(
        _ query: TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.ListQuery,
        _ headers: TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.ListQueryHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Suppression.SpamReports.Reply.ListQuery] {
        try await self.contract.v3.suppression.spamReports.list(query, headers)
    }

    public func delete(
        _ headers: TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.DeleteHeaders2,
        _ request: TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.DeleteHeaders
    ) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.suppression.spamReports.delete(headers, request)
    }
}
