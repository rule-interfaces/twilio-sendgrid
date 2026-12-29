public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Client: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let clientType: String
    }
}

extension Twilio.SendGrid.Path.V3 {
    public func client(_ clientType: String) -> Twilio.SendGrid.Path.V3.Client { .init(contract: contract, clientType: clientType) }
}
