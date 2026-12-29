public import Twilio_Send_Grid_Mail_Types

extension Twilio.SendGrid.Mail {
    public struct Path: Sendable {
        package let contract: TwilioSendGridMailContracts.API

        public init(_ api: TwilioSendGridMailContracts.API) { contract = api }
    }
}
