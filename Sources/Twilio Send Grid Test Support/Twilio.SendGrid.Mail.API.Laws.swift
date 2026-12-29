public import Twilio_Send_Grid_Mail

extension Twilio.SendGrid.Mail.API {
    public enum Laws {}
}

extension Twilio.SendGrid.Mail.API.Laws {
    public static func reads(_ call: Twilio.SendGrid.Mail.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.SendGrid.Mail.API.router)
    }
}
