public import Twilio_Send_Grid_Contracts_3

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
        name: String,
        subject: String,
        active: Int64? = nil,
        htmlContent: String? = nil,
        plainContent: String? = nil,
        generatePlainContent: Bool? = nil,
        editor: TwilioSendGridContracts3.V3.Templates.Versions.Request.Create.Editor? = nil,
        testData: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplateVersionOutput {
        try await self.contract.v3.templates.versions.create(
            templateId: self.templateId,
            TwilioSendGridContracts3.V3.Templates.Versions.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.Templates.Versions.Request.Create(
                name: name,
                subject: subject,
                active: active,
                htmlContent: htmlContent,
                plainContent: plainContent,
                generatePlainContent: generatePlainContent,
                editor: editor,
                testData: testData
            )
        )
    }
}
