public import Twilio_Send_Grid_Access

extension Twilio.SendGrid {
    public enum Mail {}
}

extension Twilio.SendGrid.Mail {
    public typealias Failure = Twilio.SendGrid.Access.Failure
}
