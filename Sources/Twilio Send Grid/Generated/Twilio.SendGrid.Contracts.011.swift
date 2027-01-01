public import Coder
public import Email
public import Twilio_Send_Grid_Contracts_1

extension Twilio.SendGrid.Path.V3 {
    public struct Alerts: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var alerts: Twilio.SendGrid.Path.V3.Alerts { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Alerts {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts1.V3.Alerts.Reply.List] {
        try await self.contract.v3.alerts.list(TwilioSendGridContracts1.V3.Alerts.Request.ListHeaders(onBehalfOf: onBehalfOf))
    }

    public func create(
        type: TwilioSendGridContracts1.V3.Alerts.Request.Create.TypeValue,
        emailTo: Coder::Coder.Text<Email::Email.Address>? = nil,
        frequency: String? = nil,
        percentage: Int64? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Alerts.Reply.Create {
        try await self.contract.v3.alerts.create(
            TwilioSendGridContracts1.V3.Alerts.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.Alerts.Request.Create(type: type, emailTo: emailTo, frequency: frequency, percentage: percentage)
        )
    }
}
