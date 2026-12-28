public import Twilio_SendGrid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Engagementquality: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var engagementquality: Twilio.SendGrid.Path.V3.Engagementquality { .init(contract: contract) }
}
