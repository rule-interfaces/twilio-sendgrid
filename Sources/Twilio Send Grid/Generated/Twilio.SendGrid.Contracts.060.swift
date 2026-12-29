public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User.Webhooks.Security {
    public struct Policies: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Security {
    public var policies: Twilio.SendGrid.Path.V3.User.Webhooks.Security.Policies { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Security.Policies {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.List {
        try await self.contract.v3.user.webhooks.security.policies.list(TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.ListHeaders(onBehalfOf: onBehalfOf))
    }

    public func create(
        _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.CreateHeaders,
        _ request: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Create {
        try await self.contract.v3.user.webhooks.security.policies.create(headers, request)
    }
}
