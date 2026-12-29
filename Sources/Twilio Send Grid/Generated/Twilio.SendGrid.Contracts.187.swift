public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Geo: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var geo: Twilio.SendGrid.Path.V3.Geo { .init(contract: contract) }
}
