public import Twilio_Send_Grid

extension Twilio.SendGrid.API {
    public enum Laws {}
}

extension Twilio.SendGrid.API.Laws {
    public static func reads(_ call: Twilio.SendGrid.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.SendGrid.API.router)
    }
}
