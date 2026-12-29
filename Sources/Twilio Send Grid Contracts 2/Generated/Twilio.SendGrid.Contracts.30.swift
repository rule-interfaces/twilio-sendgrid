public import Coder
public import Email
import Email_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing.Test {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SendEmail: SendEmail.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioSendGridContracts2.V3.Marketing.Test.SendEmail.Request.Create) async throws(Twilio.SendGrid.Failure) -> JSON
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Test.SendEmail: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Test.SendEmail.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/marketing/test/send_email"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Test.SendEmail.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Test.SendEmail {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Test.SendEmail.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var emails: [Coder::Coder.Text<Email::Email.Address>]
        public var versionIdOverride: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var senderId: Int64?
        public var customUnsubscribeUrl: String?
        public var suppressionGroupId: Int64?
        public var fromAddress: Coder::Coder.Text<Email::Email.Address>?

        public init(
            templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            emails: [Coder::Coder.Text<Email::Email.Address>],
            versionIdOverride: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            senderId: Int64? = nil,
            customUnsubscribeUrl: String? = nil,
            suppressionGroupId: Int64? = nil,
            fromAddress: Coder::Coder.Text<Email::Email.Address>? = nil
        ) {
            self.templateId = templateId
            self.emails = emails
            self.versionIdOverride = versionIdOverride
            self.senderId = senderId
            self.customUnsubscribeUrl = customUnsubscribeUrl
            self.suppressionGroupId = suppressionGroupId
            self.fromAddress = fromAddress
        }
    }
}
