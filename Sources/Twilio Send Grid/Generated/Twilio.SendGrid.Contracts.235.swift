public import Twilio_Send_Grid_Contracts_1

extension Twilio.SendGrid.Path.V3 {
    public struct Alert: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let alertId: Int64
    }
}

extension Twilio.SendGrid.Path.V3 {
    public func alert(_ alertId: Int64) -> Twilio.SendGrid.Path.V3.Alert { .init(contract: contract, alertId: alertId) }
}

extension Twilio.SendGrid.Path.V3.Alert {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Alerts.Reply.Get {
        try await self.contract.v3.alerts.get(alertId: self.alertId, TwilioSendGridContracts1.V3.Alerts.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        emailTo: String? = nil,
        frequency: String? = nil,
        percentage: Int64? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Alerts.Reply.Update {
        try await self.contract.v3.alerts.update(
            alertId: self.alertId,
            TwilioSendGridContracts1.V3.Alerts.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.Alerts.Request.Update(emailTo: emailTo, frequency: frequency, percentage: percentage)
        )
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.alerts.delete(alertId: self.alertId, TwilioSendGridContracts1.V3.Alerts.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }
}
