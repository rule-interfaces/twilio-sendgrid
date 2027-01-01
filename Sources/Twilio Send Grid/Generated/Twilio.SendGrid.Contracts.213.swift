public import Twilio_Send_Grid_Contracts_3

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
        startTime: Int64? = nil,
        endTime: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        email: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Suppression.SpamReports.Reply.ListQuery] {
        try await self.contract.v3.suppression.spamReports.list(
            TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.ListQuery(startTime: startTime, endTime: endTime, limit: limit, offset: offset, email: email),
            TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.ListQueryHeaders(onBehalfOf: onBehalfOf)
        )
    }

    public func delete(deleteAll: Bool? = nil, emails: [String]? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.suppression.spamReports.delete(
            TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.DeleteHeaders2(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.DeleteHeaders(deleteAll: deleteAll, emails: emails)
        )
    }
}
