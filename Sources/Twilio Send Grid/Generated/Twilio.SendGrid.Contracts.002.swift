public import HTTP
public import HTTP_Router_Interface
public import Interface
import Twilio_Send_Grid_Contracts_1
import Twilio_Send_Grid_Contracts_2
import Twilio_Send_Grid_Contracts_3
import Twilio_Send_Grid_Contracts_4

extension TwilioSendGridContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v3: TwilioSendGridContracts.API.V3 { get }
        }
    }
}

extension TwilioSendGridContracts.API: HTTP.Interface {}
