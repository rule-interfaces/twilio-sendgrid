public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing.Singlesends {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Categories: Categories.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Singlesends.Categories.Reply.List
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Categories: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Categories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/singlesends/categories"
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Categories {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Categories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var categories: [String]?

        public init(categories: [String]? = nil) {
            self.categories = categories
        }
    }
}
