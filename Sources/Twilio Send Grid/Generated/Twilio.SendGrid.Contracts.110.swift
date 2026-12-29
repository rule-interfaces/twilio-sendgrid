public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.AccessSettings {
    public struct Activity: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.AccessSettings {
    public var activity: Twilio.SendGrid.Path.V3.AccessSettings.Activity { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.AccessSettings.Activity {
    public func list(
        _ query: TwilioSendGridContracts2.V3.AccessSettings.Activity.Request.ListQuery,
        _ headers: TwilioSendGridContracts2.V3.AccessSettings.Activity.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.AccessSettings.Activity.Reply.List {
        try await self.contract.v3.accessSettings.activity.list(query, headers)
    }
}
