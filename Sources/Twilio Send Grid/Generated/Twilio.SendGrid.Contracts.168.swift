public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Engagementquality {
    public struct Subusers: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Engagementquality {
    public var subusers: Twilio.SendGrid.Path.V3.Engagementquality.Subusers { .init(contract: contract) }
}
