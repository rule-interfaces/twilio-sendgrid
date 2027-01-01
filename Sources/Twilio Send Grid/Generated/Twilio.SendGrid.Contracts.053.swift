import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User.Webhooks.Event {
    public struct Test: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Event {
    public var test: Twilio.SendGrid.Path.V3.User.Webhooks.Event.Test { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Event.Test {
    public func create(
        url: String,
        id: String? = nil,
        oauthClientId: String? = nil,
        oauthClientSecret: String? = nil,
        oauthTokenUrl: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.user.webhooks.event.test.create(
            TwilioSendGridContracts1.V3.User.Webhooks.Event.Test.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.User.Webhooks.Event.Test.Request.Create(url: url, id: id, oauthClientId: oauthClientId, oauthClientSecret: oauthClientSecret, oauthTokenUrl: oauthTokenUrl)
        )
    }
}
