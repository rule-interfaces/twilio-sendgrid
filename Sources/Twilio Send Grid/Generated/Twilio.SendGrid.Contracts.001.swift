public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Contracts_4

extension TwilioSendGridContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var partners: TwilioSendGridContracts1.V3.Partners { get }
            var alerts: TwilioSendGridContracts1.V3.Alerts { get }
            var apiKeys: TwilioSendGridContracts1.V3.ApiKeys { get }
            var whitelabel: TwilioSendGridContracts1.V3.Whitelabel { get }
            var messages: TwilioSendGridContracts1.V3.Messages { get }
            var validations: TwilioSendGridContracts1.V3.Validations { get }
            var user: TwilioSendGridContracts1.V3.User { get }
            var marketing: TwilioSendGridContracts2.V3.Marketing { get }
            var accessSettings: TwilioSendGridContracts2.V3.AccessSettings { get }
            var sendIps: TwilioSendGridContracts2.V3.SendIps { get }
            var ips: TwilioSendGridContracts2.V3.Ips { get }
            var campaigns: TwilioSendGridContracts2.V3.Campaigns { get }
            var contactdb: TwilioSendGridContracts2.V3.Contactdb { get }
            var senders: TwilioSendGridContracts3.V3.Senders { get }
            var logs: TwilioSendGridContracts3.V3.Logs { get }
            var mailSettings: TwilioSendGridContracts3.V3.MailSettings { get }
            var designs: TwilioSendGridContracts3.V3.Designs { get }
            var partnerSettings: TwilioSendGridContracts3.V3.PartnerSettings { get }
            var recipients: TwilioSendGridContracts3.V3.Recipients { get }
            var scopes: TwilioSendGridContracts3.V3.Scopes { get }
            var engagementquality: TwilioSendGridContracts3.V3.Engagementquality { get }
            var sso: TwilioSendGridContracts3.V3.Sso { get }
            var browsers: TwilioSendGridContracts3.V3.Browsers { get }
            var categories: TwilioSendGridContracts3.V3.Categories { get }
            var clients: TwilioSendGridContracts3.V3.Clients { get }
            var devices: TwilioSendGridContracts3.V3.Devices { get }
            var geo: TwilioSendGridContracts3.V3.Geo { get }
            var mailboxProviders: TwilioSendGridContracts3.V3.MailboxProviders { get }
            var stats: TwilioSendGridContracts3.V3.Stats { get }
            var subusers: TwilioSendGridContracts3.V3.Subusers { get }
            var asm: TwilioSendGridContracts3.V3.Asm { get }
            var suppression: TwilioSendGridContracts3.V3.Suppression { get }
            var teammates: TwilioSendGridContracts3.V3.Teammates { get }
            var templates: TwilioSendGridContracts3.V3.Templates { get }
            var trackingSettings: TwilioSendGridContracts4.V3.TrackingSettings { get }
            var verifiedSenders: TwilioSendGridContracts4.V3.VerifiedSenders { get }
        }
    }
}

extension TwilioSendGridContracts.API.V3: HTTP.Interface {}

extension TwilioSendGridContracts.API.V3 {
    public typealias Partners = TwilioSendGridContracts1.V3.Partners
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Alerts = TwilioSendGridContracts1.V3.Alerts
}

extension TwilioSendGridContracts.API.V3 {
    public typealias ApiKeys = TwilioSendGridContracts1.V3.ApiKeys
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Whitelabel = TwilioSendGridContracts1.V3.Whitelabel
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Messages = TwilioSendGridContracts1.V3.Messages
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Validations = TwilioSendGridContracts1.V3.Validations
}

extension TwilioSendGridContracts.API.V3 {
    public typealias User = TwilioSendGridContracts1.V3.User
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Marketing = TwilioSendGridContracts2.V3.Marketing
}

extension TwilioSendGridContracts.API.V3 {
    public typealias AccessSettings = TwilioSendGridContracts2.V3.AccessSettings
}

extension TwilioSendGridContracts.API.V3 {
    public typealias SendIps = TwilioSendGridContracts2.V3.SendIps
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Ips = TwilioSendGridContracts2.V3.Ips
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Campaigns = TwilioSendGridContracts2.V3.Campaigns
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Contactdb = TwilioSendGridContracts2.V3.Contactdb
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Senders = TwilioSendGridContracts3.V3.Senders
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Logs = TwilioSendGridContracts3.V3.Logs
}

extension TwilioSendGridContracts.API.V3 {
    public typealias MailSettings = TwilioSendGridContracts3.V3.MailSettings
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Designs = TwilioSendGridContracts3.V3.Designs
}

extension TwilioSendGridContracts.API.V3 {
    public typealias PartnerSettings = TwilioSendGridContracts3.V3.PartnerSettings
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Recipients = TwilioSendGridContracts3.V3.Recipients
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Scopes = TwilioSendGridContracts3.V3.Scopes
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Engagementquality = TwilioSendGridContracts3.V3.Engagementquality
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Sso = TwilioSendGridContracts3.V3.Sso
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Browsers = TwilioSendGridContracts3.V3.Browsers
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Categories = TwilioSendGridContracts3.V3.Categories
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Clients = TwilioSendGridContracts3.V3.Clients
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Devices = TwilioSendGridContracts3.V3.Devices
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Geo = TwilioSendGridContracts3.V3.Geo
}

extension TwilioSendGridContracts.API.V3 {
    public typealias MailboxProviders = TwilioSendGridContracts3.V3.MailboxProviders
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Stats = TwilioSendGridContracts3.V3.Stats
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Subusers = TwilioSendGridContracts3.V3.Subusers
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Asm = TwilioSendGridContracts3.V3.Asm
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Suppression = TwilioSendGridContracts3.V3.Suppression
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Teammates = TwilioSendGridContracts3.V3.Teammates
}

extension TwilioSendGridContracts.API.V3 {
    public typealias Templates = TwilioSendGridContracts3.V3.Templates
}

extension TwilioSendGridContracts.API.V3 {
    public typealias TrackingSettings = TwilioSendGridContracts4.V3.TrackingSettings
}

extension TwilioSendGridContracts.API.V3 {
    public typealias VerifiedSenders = TwilioSendGridContracts4.V3.VerifiedSenders
}
