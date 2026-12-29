public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountProvisioningAssignedOfferingV1: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Twilio.SendGrid.AccountProvisioningAssignedOfferingV1.TypeValue
        public var quantity: Int64?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            type: Twilio.SendGrid.AccountProvisioningAssignedOfferingV1.TypeValue,
            quantity: Int64? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.type = type
            self.quantity = quantity
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension Twilio.SendGrid.AccountProvisioningAssignedOfferingV1.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "package": .package
            case "addon": .addon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .package: "package"
        case .addon: "addon"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.AccountProvisioningAssignedOfferingV1 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case package
        case addon
        case other(String)
    }
}
