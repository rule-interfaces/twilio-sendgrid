public import JSON
public import Twilio_Send_Grid_Mail_Types

extension Twilio.SendGrid.Mail.Path.V3.Mail {
    public struct Send: Sendable {
        package let contract: TwilioSendGridMailContracts.API
    }
}

extension Twilio.SendGrid.Mail.Path.V3.Mail {
    public var send: Twilio.SendGrid.Mail.Path.V3.Mail.Send { .init(contract: contract) }
}

extension Twilio.SendGrid.Mail.Path.V3.Mail.Send {
    public func create(
        personalizations: [TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.Personalizations],
        from: Twilio.SendGrid.Mail.MailFrom,
        replyTo: Twilio.SendGrid.Mail.MailTo? = nil,
        replyToList: [Twilio.SendGrid.Mail.MailTo]? = nil,
        subject: String? = nil,
        content: [TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.Content]? = nil,
        attachments: [TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.Attachments]? = nil,
        templateId: String? = nil,
        headers: JSON? = nil,
        categories: [String]? = nil,
        customArgs: String? = nil,
        sendAt: Int64? = nil,
        batchId: String? = nil,
        asm: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.Asm? = nil,
        ipPoolName: String? = nil,
        mailSettings: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings? = nil,
        trackingSettings: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.TrackingSettings? = nil,
        contentEncoding: String? = nil
    ) async throws(Twilio.SendGrid.Mail.Failure) {
        try await self.contract.v3.mail.send.create(
            TwilioSendGridMailContracts.API.V3.Mail.Send.Request.CreateHeaders(contentEncoding: contentEncoding),
            TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create(
                personalizations: personalizations,
                from: from,
                replyTo: replyTo,
                replyToList: replyToList,
                subject: subject,
                content: content,
                attachments: attachments,
                templateId: templateId,
                headers: headers,
                categories: categories,
                customArgs: customArgs,
                sendAt: sendAt,
                batchId: batchId,
                asm: asm,
                ipPoolName: ipPoolName,
                mailSettings: mailSettings,
                trackingSettings: trackingSettings
            )
        )
    }
}
