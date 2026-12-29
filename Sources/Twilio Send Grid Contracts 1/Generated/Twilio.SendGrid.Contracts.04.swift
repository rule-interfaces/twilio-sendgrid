import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts1.V3.Partners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var offerings: TwilioSendGridContracts1.V3.Partners.Accounts.Offerings { get }
            var state: TwilioSendGridContracts1.V3.Partners.Accounts.State { get }
            var ips: TwilioSendGridContracts1.V3.Partners.Accounts.Ips { get }
            func list(_ query: TwilioSendGridContracts1.V3.Partners.Accounts.Request.ListQuery) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Partners.Accounts.Reply.List
            func create(
                _ headers: TwilioSendGridContracts1.V3.Partners.Accounts.Request.CreateHeaders,
                _ request: TwilioSendGridContracts1.V3.Partners.Accounts.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AccountProvisioningAccountId
            func delete(accountId: String) async throws(Twilio.SendGrid.Failure)
            func sso(accountId: String) async throws(Twilio.SendGrid.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Partners.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/partners/accounts"
        HTTP.Query.form(TwilioSendGridContracts1.V3.Partners.Accounts.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/partners/accounts"
        HTTP.Header.record(TwilioSendGridContracts1.V3.Partners.Accounts.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.Partners.Accounts.Request.Create.self)
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/partners/accounts"
        \.accountId
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Sso: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/partners/accounts"
        \.accountId
        "sso"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Twilio.SendGrid.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing(), redirects: true), or: Twilio.SendGrid.Failure.refusal)
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: String?
        public var limit: Int64?

        public init(offset: String? = nil, limit: Int64? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var tTestAccount: String?

        public init(tTestAccount: String? = nil) {
            self.tTestAccount = tTestAccount
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var offerings: [Twilio.SendGrid.AccountProvisioningOfferingV1]
        public var profile: Twilio.SendGrid.AccountProvisioningProfile?

        public init(offerings: [Twilio.SendGrid.AccountProvisioningOfferingV1], profile: Twilio.SendGrid.AccountProvisioningProfile? = nil) {
            self.offerings = offerings
            self.profile = profile
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var accounts: [Twilio.SendGrid.AccountProvisioningAccount]?
        public var pages: Twilio.SendGrid.AccountProvisioningPagination?

        public init(accounts: [Twilio.SendGrid.AccountProvisioningAccount]? = nil, pages: Twilio.SendGrid.AccountProvisioningPagination? = nil) {
            self.accounts = accounts
            self.pages = pages
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Request.CreateHeaders {
    public static var names: [String] { ["T-Test-Account"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(tTestAccount: values.tTestAccount)
    }

    public var values: Values { .init(tTestAccount: tTestAccount) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("T-Test-Account")
        public var tTestAccount: String?

        public init(tTestAccount: String? = nil) {
            self.tTestAccount = tTestAccount
        }
    }
}
