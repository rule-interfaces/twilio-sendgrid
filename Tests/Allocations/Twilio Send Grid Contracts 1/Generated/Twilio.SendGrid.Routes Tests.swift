#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_Send_Grid_Contracts_1

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioSendGridContracts1.V3.Partners.Accounts.Offerings.List.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Partners.Accounts.Offerings.List.route) }
            Self.record("TwilioSendGridContracts1.V3.Partners.Accounts.Offerings.Replace.route", expected: 3) {
                Benchmark.consume(TwilioSendGridContracts1.V3.Partners.Accounts.Offerings.Replace.route)
            }
            Self.record("TwilioSendGridContracts1.V3.Partners.Accounts.State.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Partners.Accounts.State.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.Partners.Accounts.State.Replace.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Partners.Accounts.State.Replace.route) }
            Self.record("TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Create.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Create.route) }
            Self.record("TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Delete.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Delete.route) }
            Self.record("TwilioSendGridContracts1.V3.Partners.Accounts.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Partners.Accounts.List.route) }
            Self.record("TwilioSendGridContracts1.V3.Partners.Accounts.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Partners.Accounts.Create.route) }
            Self.record("TwilioSendGridContracts1.V3.Partners.Accounts.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Partners.Accounts.Delete.route) }
            Self.record("TwilioSendGridContracts1.V3.Partners.Accounts.Sso.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Partners.Accounts.Sso.route) }
            Self.record("TwilioSendGridContracts1.V3.Partners.Offerings.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Partners.Offerings.List.route) }
            Self.record("TwilioSendGridContracts1.V3.Alerts.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Alerts.List.route) }
            Self.record("TwilioSendGridContracts1.V3.Alerts.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Alerts.Create.route) }
            Self.record("TwilioSendGridContracts1.V3.Alerts.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Alerts.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.Alerts.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Alerts.Update.route) }
            Self.record("TwilioSendGridContracts1.V3.Alerts.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Alerts.Delete.route) }
            Self.record("TwilioSendGridContracts1.V3.ApiKeys.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.ApiKeys.List.route) }
            Self.record("TwilioSendGridContracts1.V3.ApiKeys.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.ApiKeys.Create.route) }
            Self.record("TwilioSendGridContracts1.V3.ApiKeys.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.ApiKeys.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.ApiKeys.Replace.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.ApiKeys.Replace.route) }
            Self.record("TwilioSendGridContracts1.V3.ApiKeys.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.ApiKeys.Update.route) }
            Self.record("TwilioSendGridContracts1.V3.ApiKeys.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.ApiKeys.Delete.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Dns.Email.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Dns.Email.Create.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Create.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Create.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Delete.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Delete.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.List.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.All.List.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.All.List.route)
            }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.DeleteQuery.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.DeleteQuery.route)
            }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Create.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Create.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.DeleteId.route", expected: 3) {
                Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.DeleteId.route)
            }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Domains.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Domains.List.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Domains.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Domains.Create.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Domains.Validate.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Domains.Validate.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Domains.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Domains.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Domains.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Domains.Update.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Domains.Delete.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Domains.Delete.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Domains.SubuserAdd.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Domains.SubuserAdd.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Links.Default.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Links.Default.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser.Delete.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Links.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Links.List.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Links.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Links.Create.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Links.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Links.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Links.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Links.Update.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Links.Delete.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Links.Delete.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Links.Validate.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Links.Validate.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Links.SubuserId.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Links.SubuserId.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Ips.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Ips.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Ips.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Ips.Create.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Ips.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Ips.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Ips.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Ips.Delete.route) }
            Self.record("TwilioSendGridContracts1.V3.Whitelabel.Ips.Validate.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.Whitelabel.Ips.Validate.route) }
            Self.record("TwilioSendGridContracts1.V3.Messages.Download.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Messages.Download.Create.route) }
            Self.record("TwilioSendGridContracts1.V3.Messages.Download.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Messages.Download.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.Messages.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Messages.List.route) }
            Self.record("TwilioSendGridContracts1.V3.Messages.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Messages.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.Validations.Email.Jobs.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Validations.Email.Jobs.List.route) }
            Self.record("TwilioSendGridContracts1.V3.Validations.Email.Jobs.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Validations.Email.Jobs.Create.route) }
            Self.record("TwilioSendGridContracts1.V3.Validations.Email.Jobs.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Validations.Email.Jobs.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.Validations.Email.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.Validations.Email.Create.route) }
            Self.record("TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Update.route) }
            Self.record("TwilioSendGridContracts1.V3.User.ScheduledSends.ListHeaders.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.ScheduledSends.ListHeaders.route) }
            Self.record("TwilioSendGridContracts1.V3.User.ScheduledSends.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.ScheduledSends.Create.route) }
            Self.record("TwilioSendGridContracts1.V3.User.ScheduledSends.ListBatchId.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.ScheduledSends.ListBatchId.route) }
            Self.record("TwilioSendGridContracts1.V3.User.ScheduledSends.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.ScheduledSends.Update.route) }
            Self.record("TwilioSendGridContracts1.V3.User.ScheduledSends.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.ScheduledSends.Delete.route) }
            Self.record("TwilioSendGridContracts1.V3.User.Account.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.Account.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.User.Credits.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.Credits.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.User.Email.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.Email.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.User.Email.Replace.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.Email.Replace.route) }
            Self.record("TwilioSendGridContracts1.V3.User.Password.Replace.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.Password.Replace.route) }
            Self.record("TwilioSendGridContracts1.V3.User.Profile.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.Profile.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.User.Profile.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.Profile.Update.route) }
            Self.record("TwilioSendGridContracts1.V3.User.Username.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.Username.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.User.Username.Replace.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.Username.Replace.route) }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.All.Get.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.All.Get.route)
            }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Get.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Get.route)
            }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Update.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Update.route)
            }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Create.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Create.route)
            }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Update.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Update.route)
            }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Delete.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Delete.route)
            }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Event.Test.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Event.Test.Create.route) }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.List.route) }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Create.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Create.route)
            }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Get.route) }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Update.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Update.route)
            }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Delete.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Delete.route)
            }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.List.route) }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.List.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.List.route)
            }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Create.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Create.route)
            }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Get.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Get.route)
            }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Update.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Update.route)
            }
            Self.record("TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Delete.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Delete.route)
            }
        }
    }
#endif
