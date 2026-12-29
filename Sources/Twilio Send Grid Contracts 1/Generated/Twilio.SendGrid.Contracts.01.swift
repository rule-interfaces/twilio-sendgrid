public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts1.V3.Partners.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Offerings: Offerings.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AccountProvisioningAssignedOfferingList
            func replace(
                accountId: String,
                _ request: TwilioSendGridContracts1.V3.Partners.Accounts.Offerings.Request.Replace
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AccountProvisioningOfferingList
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Offerings: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Offerings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/partners/accounts"
        \.accountId
        "offerings"
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Offerings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/partners/accounts"
        \.accountId
        "offerings"
        HTTP.Body.json(TwilioSendGridContracts1.V3.Partners.Accounts.Offerings.Request.Replace.self)
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Offerings {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Offerings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var offerings: [Twilio.SendGrid.AccountProvisioningOfferingV1]

        public init(offerings: [Twilio.SendGrid.AccountProvisioningOfferingV1]) {
            self.offerings = offerings
        }
    }
}
