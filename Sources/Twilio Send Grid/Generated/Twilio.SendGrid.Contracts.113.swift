public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct SendIps: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var sendIps: Twilio.SendGrid.Path.V3.SendIps { .init(contract: contract) }
}
