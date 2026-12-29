import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Mail_Types

extension TwilioSendGridMailContracts.API.V3.Mail {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Send: Send.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.CreateHeaders,
                _ request: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create
            ) async throws(Twilio.SendGrid.Mail.Failure)
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send: HTTP.Interface {}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/mail/send"
        HTTP.Header.record(TwilioSendGridMailContracts.API.V3.Mail.Send.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.self)
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send {
    public enum Request {}
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentEncoding: String?

        public init(contentEncoding: String? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var personalizations: [TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.Personalizations]
        public var from: Twilio.SendGrid.Mail.MailFrom
        public var replyTo: Twilio.SendGrid.Mail.MailTo?
        public var replyToList: [Twilio.SendGrid.Mail.MailTo]?
        public var subject: String?
        public var content: [TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.Content]?
        public var attachments: [TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.Attachments]?
        public var templateId: String?
        public var headers: JSON?
        public var categories: [String]?
        public var customArgs: String?
        public var sendAt: Int64?
        public var batchId: String?
        public var asm: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.Asm?
        public var ipPoolName: String?
        public var mailSettings: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings?
        public var trackingSettings: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.TrackingSettings?

        public init(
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
            trackingSettings: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.TrackingSettings? = nil
        ) {
            self.personalizations = personalizations
            self.from = from
            self.replyTo = replyTo
            self.replyToList = replyToList
            self.subject = subject
            self.content = content
            self.attachments = attachments
            self.templateId = templateId
            self.headers = headers
            self.categories = categories
            self.customArgs = customArgs
            self.sendAt = sendAt
            self.batchId = batchId
            self.asm = asm
            self.ipPoolName = ipPoolName
            self.mailSettings = mailSettings
            self.trackingSettings = trackingSettings
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.CreateHeaders {
    public static var names: [String] { ["Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Encoding")
        public var contentEncoding: String?

        public init(contentEncoding: String? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.Attachments.Disposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inline": .inline
            case "attachment": .attachment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inline: "inline"
        case .attachment: "attachment"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.Attachments {
    public enum Disposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inline
        case attachment
        case other(String)
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BypassListManagement: Hashable, Sendable, JSON.Coded {
        public var enable: Bool?

        public init(enable: Bool? = nil) {
            self.enable = enable
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BypassSpamManagement: Hashable, Sendable, JSON.Coded {
        public var enable: Bool?

        public init(enable: Bool? = nil) {
            self.enable = enable
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BypassBounceManagement: Hashable, Sendable, JSON.Coded {
        public var enable: Bool?

        public init(enable: Bool? = nil) {
            self.enable = enable
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BypassUnsubscribeManagement: Hashable, Sendable, JSON.Coded {
        public var enable: Bool?

        public init(enable: Bool? = nil) {
            self.enable = enable
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Footer: Hashable, Sendable, JSON.Coded {
        public var enable: Bool?
        public var text: String?
        public var html: String?

        public init(enable: Bool? = nil, text: String? = nil, html: String? = nil) {
            self.enable = enable
            self.text = text
            self.html = html
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxMode: Hashable, Sendable, JSON.Coded {
        public var enable: Bool?

        public init(enable: Bool? = nil) {
            self.enable = enable
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.TrackingSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickTracking: Hashable, Sendable, JSON.Coded {
        public var enable: Bool?
        public var enableText: Bool?

        public init(enable: Bool? = nil, enableText: Bool? = nil) {
            self.enable = enable
            self.enableText = enableText
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.TrackingSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenTracking: Hashable, Sendable, JSON.Coded {
        public var enable: Bool?
        public var substitutionTag: String?

        public init(enable: Bool? = nil, substitutionTag: String? = nil) {
            self.enable = enable
            self.substitutionTag = substitutionTag
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.TrackingSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionTracking: Hashable, Sendable, JSON.Coded {
        public var enable: Bool?
        public var text: String?
        public var html: String?
        public var substitutionTag: String?

        public init(enable: Bool? = nil, text: String? = nil, html: String? = nil, substitutionTag: String? = nil) {
            self.enable = enable
            self.text = text
            self.html = html
            self.substitutionTag = substitutionTag
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.TrackingSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ganalytics: Hashable, Sendable, JSON.Coded {
        public var enable: Bool?
        public var utmSource: String?
        public var utmMedium: String?
        public var utmTerm: String?
        public var utmContent: String?
        public var utmCampaign: String?

        public init(enable: Bool? = nil, utmSource: String? = nil, utmMedium: String? = nil, utmTerm: String? = nil, utmContent: String? = nil, utmCampaign: String? = nil) {
            self.enable = enable
            self.utmSource = utmSource
            self.utmMedium = utmMedium
            self.utmTerm = utmTerm
            self.utmContent = utmContent
            self.utmCampaign = utmCampaign
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Personalizations: Hashable, Sendable, JSON.Coded {
        public var to: [Twilio.SendGrid.Mail.MailTo]
        public var from: Twilio.SendGrid.Mail.MailFrom?
        public var cc: [Twilio.SendGrid.Mail.MailTo]?
        public var bcc: [Twilio.SendGrid.Mail.MailTo]?
        public var subject: String?
        public var headers: JSON?
        public var substitutions: [String: String]?
        public var dynamicTemplateData: JSON?
        public var customArgs: JSON?
        public var sendAt: Int64?

        public init(
            to: [Twilio.SendGrid.Mail.MailTo],
            from: Twilio.SendGrid.Mail.MailFrom? = nil,
            cc: [Twilio.SendGrid.Mail.MailTo]? = nil,
            bcc: [Twilio.SendGrid.Mail.MailTo]? = nil,
            subject: String? = nil,
            headers: JSON? = nil,
            substitutions: [String: String]? = nil,
            dynamicTemplateData: JSON? = nil,
            customArgs: JSON? = nil,
            sendAt: Int64? = nil
        ) {
            self.to = to
            self.from = from
            self.cc = cc
            self.bcc = bcc
            self.subject = subject
            self.headers = headers
            self.substitutions = substitutions
            self.dynamicTemplateData = dynamicTemplateData
            self.customArgs = customArgs
            self.sendAt = sendAt
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var value: String

        public init(type: String, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachments: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var filename: String
        public var type: String?
        public var disposition: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.Attachments.Disposition?
        public var contentId: String?

        public init(
            content: String,
            filename: String,
            type: String? = nil,
            disposition: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.Attachments.Disposition? = nil,
            contentId: String? = nil
        ) {
            self.content = content
            self.filename = filename
            self.type = type
            self.disposition = disposition
            self.contentId = contentId
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asm: Hashable, Sendable, JSON.Coded {
        public var groupId: Int64
        public var groupsToDisplay: [Int64]?

        public init(groupId: Int64, groupsToDisplay: [Int64]? = nil) {
            self.groupId = groupId
            self.groupsToDisplay = groupsToDisplay
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MailSettings: Hashable, Sendable, JSON.Coded {
        public var bypassListManagement: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings.BypassListManagement?
        public var bypassSpamManagement: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings.BypassSpamManagement?
        public var bypassBounceManagement: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings.BypassBounceManagement?
        public var bypassUnsubscribeManagement: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings.BypassUnsubscribeManagement?
        public var footer: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings.Footer?
        public var sandboxMode: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings.SandboxMode?

        public init(
            bypassListManagement: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings.BypassListManagement? = nil,
            bypassSpamManagement: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings.BypassSpamManagement? = nil,
            bypassBounceManagement: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings.BypassBounceManagement? = nil,
            bypassUnsubscribeManagement: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings.BypassUnsubscribeManagement? = nil,
            footer: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings.Footer? = nil,
            sandboxMode: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.MailSettings.SandboxMode? = nil
        ) {
            self.bypassListManagement = bypassListManagement
            self.bypassSpamManagement = bypassSpamManagement
            self.bypassBounceManagement = bypassBounceManagement
            self.bypassUnsubscribeManagement = bypassUnsubscribeManagement
            self.footer = footer
            self.sandboxMode = sandboxMode
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingSettings: Hashable, Sendable, JSON.Coded {
        public var clickTracking: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.TrackingSettings.ClickTracking?
        public var openTracking: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.TrackingSettings.OpenTracking?
        public var subscriptionTracking: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.TrackingSettings.SubscriptionTracking?
        public var ganalytics: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.TrackingSettings.Ganalytics?

        public init(
            clickTracking: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.TrackingSettings.ClickTracking? = nil,
            openTracking: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.TrackingSettings.OpenTracking? = nil,
            subscriptionTracking: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.TrackingSettings.SubscriptionTracking? = nil,
            ganalytics: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create.TrackingSettings.Ganalytics? = nil
        ) {
            self.clickTracking = clickTracking
            self.openTracking = openTracking
            self.subscriptionTracking = subscriptionTracking
            self.ganalytics = ganalytics
        }
    }
}
