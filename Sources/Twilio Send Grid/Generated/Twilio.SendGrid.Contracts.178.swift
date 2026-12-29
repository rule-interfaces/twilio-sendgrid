public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Browsers: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var browsers: Twilio.SendGrid.Path.V3.Browsers { .init(contract: contract) }
}
