public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Template {
    public struct Versions: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let templateId: String
    }
}

extension Twilio.SendGrid.Path.V3.Template {
    public var versions: Twilio.SendGrid.Path.V3.Template.Versions { .init(contract: contract, templateId: templateId) }
}

extension Twilio.SendGrid.Path.V3.Template.Versions {
    public func create(
        _ headers: TwilioSendGridContracts3.V3.Templates.Versions.Request.CreateHeaders,
        _ request: TwilioSendGridContracts3.V3.Templates.Versions.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplateVersionOutput {
        try await self.contract.v3.templates.versions.create(templateId: self.templateId, headers, request)
    }
}
