public import JSON
import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User {
    public struct Password: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User {
    public var password: Twilio.SendGrid.Path.V3.User.Password { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.User.Password {
    public func replace(newPassword: String, oldPassword: String, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> JSON {
        try await self.contract.v3.user.password.replace(
            TwilioSendGridContracts1.V3.User.Password.Request.ReplaceHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.User.Password.Request.Replace(newPassword: newPassword, oldPassword: oldPassword)
        )
    }
}
