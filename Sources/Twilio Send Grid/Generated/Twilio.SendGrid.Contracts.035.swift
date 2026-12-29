public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Validations.Email {
    public struct Jobs: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Validations.Email {
    public var jobs: Twilio.SendGrid.Path.V3.Validations.Email.Jobs { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Validations.Email.Jobs {
    public func list() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.GetValidationsEmailJobs200Response { try await self.contract.v3.validations.email.jobs.list() }

    public func create(
        fileType: TwilioSendGridContracts1.V3.Validations.Email.Jobs.Request.Create.FileType
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.PutValidationsEmailJobs200Response {
        try await self.contract.v3.validations.email.jobs.create(TwilioSendGridContracts1.V3.Validations.Email.Jobs.Request.Create(fileType: fileType))
    }
}
