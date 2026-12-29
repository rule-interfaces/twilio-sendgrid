public import Coder
public import Email
public import IETF_RFC_9562
public import JSON
import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Test {
    public struct SendEmail: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Test {
    public var sendEmail: Twilio.SendGrid.Path.V3.Marketing.Test.SendEmail { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Test.SendEmail {
    public func create(
        templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        emails: [Coder::Coder.Text<Email::Email.Address>],
        versionIdOverride: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        senderId: Int64? = nil,
        customUnsubscribeUrl: String? = nil,
        suppressionGroupId: Int64? = nil,
        fromAddress: Coder::Coder.Text<Email::Email.Address>? = nil
    ) async throws(Twilio.SendGrid.Failure) -> JSON {
        try await self.contract.v3.marketing.test.sendEmail.create(
            TwilioSendGridContracts2.V3.Marketing.Test.SendEmail.Request.Create(
                templateId: templateId,
                emails: emails,
                versionIdOverride: versionIdOverride,
                senderId: senderId,
                customUnsubscribeUrl: customUnsubscribeUrl,
                suppressionGroupId: suppressionGroupId,
                fromAddress: fromAddress
            )
        )
    }
}
