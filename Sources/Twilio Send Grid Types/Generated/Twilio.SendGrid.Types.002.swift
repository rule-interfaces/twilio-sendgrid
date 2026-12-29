public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountProvisioningOfferingV1: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Twilio.SendGrid.AccountProvisioningOfferingV1.TypeValue
        public var quantity: Int64?

        public init(name: String, type: Twilio.SendGrid.AccountProvisioningOfferingV1.TypeValue, quantity: Int64? = nil) {
            self.name = name
            self.type = type
            self.quantity = quantity
        }
    }
}

extension Twilio.SendGrid.AccountProvisioningOfferingV1.TypeValue {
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

extension Twilio.SendGrid.AccountProvisioningOfferingV1 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case package
        case addon
        case other(String)
    }
}
