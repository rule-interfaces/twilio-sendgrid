public import Coder
public import Email
import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Suppression {
    public struct InvalidEmails: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Suppression {
    public var invalidEmails: Twilio.SendGrid.Path.V3.Suppression.InvalidEmails { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Suppression.InvalidEmails {
    public func list(
        startTime: Int64? = nil,
        endTime: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        email: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.InvalidEmail] {
        try await self.contract.v3.suppression.invalidEmails.list(
            TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.ListQuery(startTime: startTime, endTime: endTime, limit: limit, offset: offset, email: email),
            TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.ListQueryHeaders(onBehalfOf: onBehalfOf)
        )
    }

    public func delete(deleteAll: Bool? = nil, emails: [Coder::Coder.Text<Email::Email.Address>]? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.suppression.invalidEmails.delete(
            TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.DeleteHeaders2(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.DeleteHeaders(deleteAll: deleteAll, emails: emails)
        )
    }
}
