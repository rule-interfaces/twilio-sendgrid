public import Twilio_Send_Grid_Contracts_3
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
        _ query: TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.ListQuery,
        _ headers: TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.ListQueryHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.InvalidEmail] {
        try await self.contract.v3.suppression.invalidEmails.list(query, headers)
    }

    public func delete(
        _ headers: TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.DeleteHeaders2,
        _ request: TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.DeleteHeaders
    ) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.suppression.invalidEmails.delete(headers, request)
    }
}
