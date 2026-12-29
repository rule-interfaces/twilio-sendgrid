import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Validations.Email {
    public struct Job: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let jobId: String
    }
}

extension Twilio.SendGrid.Path.V3.Validations.Email {
    public func job(_ jobId: String) -> Twilio.SendGrid.Path.V3.Validations.Email.Job { .init(contract: contract, jobId: jobId) }
}

extension Twilio.SendGrid.Path.V3.Validations.Email.Job {
    public func get() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.GetValidationsEmailJobsJobId200Response { try await self.contract.v3.validations.email.jobs.get(jobId: self.jobId) }
}
