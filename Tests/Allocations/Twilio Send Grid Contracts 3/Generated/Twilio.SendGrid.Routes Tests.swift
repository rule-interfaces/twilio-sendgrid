#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_Send_Grid_Contracts_3

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioSendGridContracts3.V3.Senders.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Senders.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Senders.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Senders.Create.route) }
            Self.record("TwilioSendGridContracts3.V3.Senders.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Senders.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Senders.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Senders.Update.route) }
            Self.record("TwilioSendGridContracts3.V3.Senders.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Senders.Delete.route) }
            Self.record("TwilioSendGridContracts3.V3.Senders.ResendVerification.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Senders.ResendVerification.route) }
            Self.record("TwilioSendGridContracts3.V3.Logs.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Logs.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Logs.Search.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Logs.Search.route) }
            Self.record("TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Update.route", expected: 3) {
                Benchmark.consume(TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Update.route)
            }
            Self.record("TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Update.route) }
            Self.record("TwilioSendGridContracts3.V3.MailSettings.Footer.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.MailSettings.Footer.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.MailSettings.Footer.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.MailSettings.Footer.Update.route) }
            Self.record("TwilioSendGridContracts3.V3.MailSettings.ForwardBounce.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.MailSettings.ForwardBounce.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.MailSettings.ForwardBounce.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.MailSettings.ForwardBounce.Update.route) }
            Self.record("TwilioSendGridContracts3.V3.MailSettings.ForwardSpam.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.MailSettings.ForwardSpam.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.MailSettings.ForwardSpam.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.MailSettings.ForwardSpam.Update.route) }
            Self.record("TwilioSendGridContracts3.V3.MailSettings.Template.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.MailSettings.Template.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.MailSettings.Template.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.MailSettings.Template.Update.route) }
            Self.record("TwilioSendGridContracts3.V3.MailSettings.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.MailSettings.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Designs.PreBuilts.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Designs.PreBuilts.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Designs.PreBuilts.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Designs.PreBuilts.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Designs.PreBuilts.Duplicate.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Designs.PreBuilts.Duplicate.route) }
            Self.record("TwilioSendGridContracts3.V3.Designs.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Designs.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Designs.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Designs.Create.route) }
            Self.record("TwilioSendGridContracts3.V3.Designs.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Designs.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Designs.Duplicate.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Designs.Duplicate.route) }
            Self.record("TwilioSendGridContracts3.V3.Designs.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Designs.Update.route) }
            Self.record("TwilioSendGridContracts3.V3.Designs.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Designs.Delete.route) }
            Self.record("TwilioSendGridContracts3.V3.PartnerSettings.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.PartnerSettings.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Recipients.Erasejob.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Recipients.Erasejob.Create.route) }
            Self.record("TwilioSendGridContracts3.V3.Scopes.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Scopes.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Engagementquality.Scores.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Engagementquality.Scores.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Get.route", expected: 3) {
                Benchmark.consume(TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Get.route)
            }
            Self.record("TwilioSendGridContracts3.V3.Sso.Certificates.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Sso.Certificates.Create.route) }
            Self.record("TwilioSendGridContracts3.V3.Sso.Certificates.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Sso.Certificates.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Sso.Certificates.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Sso.Certificates.Update.route) }
            Self.record("TwilioSendGridContracts3.V3.Sso.Certificates.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Sso.Certificates.Delete.route) }
            Self.record("TwilioSendGridContracts3.V3.Sso.Integrations.Certificates.List.route", expected: 3) {
                Benchmark.consume(TwilioSendGridContracts3.V3.Sso.Integrations.Certificates.List.route)
            }
            Self.record("TwilioSendGridContracts3.V3.Sso.Integrations.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Sso.Integrations.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Sso.Integrations.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Sso.Integrations.Create.route) }
            Self.record("TwilioSendGridContracts3.V3.Sso.Integrations.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Sso.Integrations.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Sso.Integrations.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Sso.Integrations.Update.route) }
            Self.record("TwilioSendGridContracts3.V3.Sso.Integrations.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Sso.Integrations.Delete.route) }
            Self.record("TwilioSendGridContracts3.V3.Sso.Teammates.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Sso.Teammates.Create.route) }
            Self.record("TwilioSendGridContracts3.V3.Sso.Teammates.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Sso.Teammates.Update.route) }
            Self.record("TwilioSendGridContracts3.V3.Browsers.Stats.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Browsers.Stats.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Categories.Stats.Sums.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Categories.Stats.Sums.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Categories.Stats.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Categories.Stats.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("TwilioSendGridContracts3.V3.Categories.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Categories.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Clients.Stats.ListQuery.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Clients.Stats.ListQuery.route) }
            Self.record("TwilioSendGridContracts3.V3.Clients.Stats.ListClientType.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Clients.Stats.ListClientType.route) }
            Self.record("TwilioSendGridContracts3.V3.Devices.Stats.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Devices.Stats.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Geo.Stats.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Geo.Stats.List.route) }
            Self.record("TwilioSendGridContracts3.V3.MailboxProviders.Stats.List.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.MailboxProviders.Stats.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Stats.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Stats.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Subusers.WebsiteAccess.Update.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Subusers.WebsiteAccess.Update.route) }
            Self.record("TwilioSendGridContracts3.V3.Subusers.Credits.Remaining.Update.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Subusers.Credits.Remaining.Update.route) }
            Self.record("TwilioSendGridContracts3.V3.Subusers.Credits.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Subusers.Credits.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Subusers.Credits.Replace.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Subusers.Credits.Replace.route) }
            Self.record("TwilioSendGridContracts3.V3.Subusers.Ips.Replace.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Subusers.Ips.Replace.route) }
            Self.record("TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.GetSubuserName.route", expected: 3) {
                Benchmark.consume(TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.GetSubuserName.route)
            }
            Self.record("TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.GetQuery.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.GetQuery.route) }
            Self.record("TwilioSendGridContracts3.V3.Subusers.Stats.Sums.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Subusers.Stats.Sums.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Subusers.Stats.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Subusers.Stats.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Subusers.Reputations.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Subusers.Reputations.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Subusers.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Subusers.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Subusers.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Subusers.Create.route) }
            Self.record("TwilioSendGridContracts3.V3.Subusers.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Subusers.Update.route) }
            Self.record("TwilioSendGridContracts3.V3.Subusers.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Subusers.Delete.route) }
            Self.record("TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Search.Create.route", expected: 3) {
                Benchmark.consume(TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Search.Create.route)
            }
            Self.record("TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.List.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Create.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Create.route) }
            Self.record("TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Delete.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Delete.route) }
            Self.record("TwilioSendGridContracts3.V3.Asm.Groups.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Asm.Groups.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Asm.Groups.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Asm.Groups.Create.route) }
            Self.record("TwilioSendGridContracts3.V3.Asm.Groups.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Asm.Groups.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Asm.Groups.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Asm.Groups.Update.route) }
            Self.record("TwilioSendGridContracts3.V3.Asm.Groups.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Asm.Groups.Delete.route) }
            Self.record("TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Create.route) }
            Self.record("TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Delete.route) }
            Self.record("TwilioSendGridContracts3.V3.Asm.Suppressions.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Asm.Suppressions.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Asm.Suppressions.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Asm.Suppressions.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Suppression.Blocks.ListQuery.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.Blocks.ListQuery.route) }
            Self.record("TwilioSendGridContracts3.V3.Suppression.Blocks.DeleteHeaders.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.Blocks.DeleteHeaders.route) }
            Self.record("TwilioSendGridContracts3.V3.Suppression.Blocks.ListEmail.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.Blocks.ListEmail.route) }
            Self.record("TwilioSendGridContracts3.V3.Suppression.Blocks.DeleteEmail.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.Blocks.DeleteEmail.route) }
            Self.record("TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.GetQuery.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.GetQuery.route)
            }
            Self.record("TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.GetClassification.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.GetClassification.route)
            }
            Self.record("TwilioSendGridContracts3.V3.Suppression.Bounces.ListQuery.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.Bounces.ListQuery.route) }
            Self.record("TwilioSendGridContracts3.V3.Suppression.Bounces.DeleteHeaders.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.Bounces.DeleteHeaders.route) }
            Self.record("TwilioSendGridContracts3.V3.Suppression.Bounces.ListEmail.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.Bounces.ListEmail.route) }
            Self.record("TwilioSendGridContracts3.V3.Suppression.Bounces.DeleteEmail.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.Bounces.DeleteEmail.route) }
            Self.record("TwilioSendGridContracts3.V3.Suppression.InvalidEmails.ListQuery.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.InvalidEmails.ListQuery.route)
            }
            Self.record("TwilioSendGridContracts3.V3.Suppression.InvalidEmails.DeleteHeaders.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.InvalidEmails.DeleteHeaders.route)
            }
            Self.record("TwilioSendGridContracts3.V3.Suppression.InvalidEmails.ListEmail.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.InvalidEmails.ListEmail.route)
            }
            Self.record("TwilioSendGridContracts3.V3.Suppression.InvalidEmails.DeleteEmail.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.InvalidEmails.DeleteEmail.route)
            }
            Self.record("TwilioSendGridContracts3.V3.Suppression.SpamReports.ListQuery.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.SpamReports.ListQuery.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("TwilioSendGridContracts3.V3.Suppression.SpamReports.DeleteHeaders.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.SpamReports.DeleteHeaders.route)
            }
            Self.record("TwilioSendGridContracts3.V3.Suppression.SpamReports.ListEmail.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.SpamReports.ListEmail.route) }
            Self.record("TwilioSendGridContracts3.V3.Suppression.SpamReports.DeleteEmail.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.SpamReports.DeleteEmail.route)
            }
            Self.record("TwilioSendGridContracts3.V3.Suppression.Unsubscribes.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Suppression.Unsubscribes.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Teammates.Pending.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Teammates.Pending.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Teammates.Pending.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Teammates.Pending.Delete.route) }
            Self.record("TwilioSendGridContracts3.V3.Teammates.Pending.Resend.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Teammates.Pending.Resend.route) }
            Self.record("TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Teammates.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Teammates.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Teammates.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Teammates.Create.route) }
            Self.record("TwilioSendGridContracts3.V3.Teammates.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Teammates.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Teammates.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Teammates.Update.route) }
            Self.record("TwilioSendGridContracts3.V3.Teammates.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Teammates.Delete.route) }
            Self.record("TwilioSendGridContracts3.V3.Templates.Versions.Create.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Templates.Versions.Create.route) }
            Self.record("TwilioSendGridContracts3.V3.Templates.Versions.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Templates.Versions.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Templates.Versions.Update.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Templates.Versions.Update.route) }
            Self.record("TwilioSendGridContracts3.V3.Templates.Versions.Delete.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts3.V3.Templates.Versions.Delete.route) }
            Self.record("TwilioSendGridContracts3.V3.Templates.Versions.Activate.route", expected: 4) { Benchmark.consume(TwilioSendGridContracts3.V3.Templates.Versions.Activate.route) }
            Self.record("TwilioSendGridContracts3.V3.Templates.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Templates.List.route) }
            Self.record("TwilioSendGridContracts3.V3.Templates.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Templates.Create.route) }
            Self.record("TwilioSendGridContracts3.V3.Templates.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Templates.Get.route) }
            Self.record("TwilioSendGridContracts3.V3.Templates.Duplicate.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Templates.Duplicate.route) }
            Self.record("TwilioSendGridContracts3.V3.Templates.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Templates.Update.route) }
            Self.record("TwilioSendGridContracts3.V3.Templates.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts3.V3.Templates.Delete.route) }
        }
    }
#endif
