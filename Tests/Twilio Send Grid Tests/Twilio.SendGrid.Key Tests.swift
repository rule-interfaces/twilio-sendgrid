import Testing
import Twilio_Send_Grid

@Suite struct `Twilio.SendGrid.Key Tests` {}

extension `Twilio.SendGrid.Key Tests` {
    @Test
    func `a description that is not a literal makes the same value`() {
        let text: Swift.String = "key"

        #expect(Twilio.SendGrid.Key(text).rawValue == text)
    }
}
