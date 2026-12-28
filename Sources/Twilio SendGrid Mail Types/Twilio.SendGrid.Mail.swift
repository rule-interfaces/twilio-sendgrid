public import Twilio_SendGrid_Access

extension Twilio.SendGrid {
    public enum Mail {}
}

extension Twilio.SendGrid.Mail {
    public typealias Failure = Twilio.SendGrid.Access.Failure
}
