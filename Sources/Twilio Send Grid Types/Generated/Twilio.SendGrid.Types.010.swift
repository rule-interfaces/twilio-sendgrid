public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountProvisioningCatalog: Hashable, Sendable, JSON.Coded {
        public var catalog: [Twilio.SendGrid.AccountProvisioningCatalog.Catalog]

        public init(catalog: [Twilio.SendGrid.AccountProvisioningCatalog.Catalog]) {
            self.catalog = catalog
        }
    }
}

extension Twilio.SendGrid.AccountProvisioningCatalog.Catalog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entitlements: Hashable, Sendable, JSON.Coded {
        public var emailSendsMaxMonthly: Int64?
        public var ipCount: Int64?
        public var teammatesMaxTotal: Int64?
        public var usersMaxTotal: Int64?

        public init(emailSendsMaxMonthly: Int64? = nil, ipCount: Int64? = nil, teammatesMaxTotal: Int64? = nil, usersMaxTotal: Int64? = nil) {
            self.emailSendsMaxMonthly = emailSendsMaxMonthly
            self.ipCount = ipCount
            self.teammatesMaxTotal = teammatesMaxTotal
            self.usersMaxTotal = usersMaxTotal
        }
    }
}

extension Twilio.SendGrid.AccountProvisioningCatalog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Catalog: Hashable, Sendable, JSON.Coded {
        public var offering: Twilio.SendGrid.AccountProvisioningOfferingV1?
        public var entitlements: Twilio.SendGrid.AccountProvisioningCatalog.Catalog.Entitlements?

        public init(offering: Twilio.SendGrid.AccountProvisioningOfferingV1? = nil, entitlements: Twilio.SendGrid.AccountProvisioningCatalog.Catalog.Entitlements? = nil) {
            self.offering = offering
            self.entitlements = entitlements
        }
    }
}
