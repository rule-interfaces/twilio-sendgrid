#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_Send_Grid_Contracts_2

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioSendGridContracts2.V3.Marketing.Integrations.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Integrations.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Integrations.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Integrations.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Integrations.Delete.route", expected: 4) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Integrations.Delete.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Integrations.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Integrations.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Integrations.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Integrations.Update.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Contacts.Batch.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Contacts.Batch.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Contacts.Count.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Contacts.Count.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Emails.Get.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Emails.Get.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers.Get.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers.Get.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers.Delete.route", expected: 3) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers.Delete.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Contacts.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Contacts.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Contacts.AddOrUpdate.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Contacts.AddOrUpdate.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Contacts.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Contacts.Delete.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Contacts.GetId.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Contacts.GetId.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Create.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Update.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Update.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Delete.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Delete.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Count.Get.route", expected: 3) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Count.Get.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Delete.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Delete.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Lists.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Lists.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Lists.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Lists.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Lists.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Lists.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Lists.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Lists.Update.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Lists.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Lists.Delete.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Segments.V2.Refresh.Refresh.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Segments.V2.Refresh.Refresh.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Segments.V2.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Segments.V2.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Segments.V2.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Segments.V2.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Segments.V2.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Segments.V2.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Segments.V2.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Segments.V2.Update.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Segments.V2.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Segments.V2.Delete.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Segments.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Segments.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Segments.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Segments.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Segments.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Segments.Delete.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Senders.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Senders.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Senders.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Senders.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Senders.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Senders.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Senders.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Senders.Update.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Senders.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Senders.Delete.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Senders.ResendVerification.route", expected: 3) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Senders.ResendVerification.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule.Create.route", expected: 3) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule.Create.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule.Delete.route", expected: 3) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule.Delete.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Singlesends.Categories.List.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Singlesends.Categories.List.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Create.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Create.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("TwilioSendGridContracts2.V3.Marketing.Singlesends.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Singlesends.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Singlesends.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Singlesends.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Singlesends.DeleteQuery.route", expected: 4) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Singlesends.DeleteQuery.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Singlesends.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Singlesends.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Singlesends.Duplicate.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Singlesends.Duplicate.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Singlesends.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Singlesends.Update.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Singlesends.DeleteId.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Singlesends.DeleteId.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Links.List.route", expected: 3) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Links.List.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Export.Get.route", expected: 4) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Export.Get.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Stats.Automations.List.route", expected: 4) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Stats.Automations.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links.List.route", expected: 3) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links.List.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Export.Get.route", expected: 4) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Export.Get.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.List.route", expected: 4) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Marketing.Test.SendEmail.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Marketing.Test.SendEmail.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.AccessSettings.Activity.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.AccessSettings.Activity.List.route) }
            Self.record("TwilioSendGridContracts2.V3.AccessSettings.Whitelist.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.AccessSettings.Whitelist.List.route) }
            Self.record("TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.AccessSettings.Whitelist.DeleteHeaders.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts2.V3.AccessSettings.Whitelist.DeleteHeaders.route)
            }
            Self.record("TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.AccessSettings.Whitelist.DeleteRuleId.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts2.V3.AccessSettings.Whitelist.DeleteRuleId.route)
            }
            Self.record("TwilioSendGridContracts2.V3.SendIps.Ips.Subusers.List.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.SendIps.Ips.Subusers.List.route) }
            Self.record("TwilioSendGridContracts2.V3.SendIps.Ips.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.SendIps.Ips.List.route) }
            Self.record("TwilioSendGridContracts2.V3.SendIps.Ips.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.SendIps.Ips.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.SendIps.Ips.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.SendIps.Ips.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.SendIps.Ips.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.SendIps.Ips.Update.route) }
            Self.record("TwilioSendGridContracts2.V3.SendIps.Ips.SubusersBatchAdd.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.SendIps.Ips.SubusersBatchAdd.route) }
            Self.record("TwilioSendGridContracts2.V3.SendIps.Ips.SubusersBatchDelete.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.SendIps.Ips.SubusersBatchDelete.route) }
            Self.record("TwilioSendGridContracts2.V3.SendIps.Pools.Ips.List.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.SendIps.Pools.Ips.List.route) }
            Self.record("TwilioSendGridContracts2.V3.SendIps.Pools.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.SendIps.Pools.List.route) }
            Self.record("TwilioSendGridContracts2.V3.SendIps.Pools.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.SendIps.Pools.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.SendIps.Pools.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.SendIps.Pools.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.SendIps.Pools.Replace.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.SendIps.Pools.Replace.route) }
            Self.record("TwilioSendGridContracts2.V3.SendIps.Pools.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.SendIps.Pools.Delete.route) }
            Self.record("TwilioSendGridContracts2.V3.SendIps.Pools.IpsBatchAdd.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.SendIps.Pools.IpsBatchAdd.route) }
            Self.record("TwilioSendGridContracts2.V3.SendIps.Pools.IpsBatchDelete.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.SendIps.Pools.IpsBatchDelete.route) }
            Self.record("TwilioSendGridContracts2.V3.Ips.Warmup.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Ips.Warmup.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Ips.Warmup.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Ips.Warmup.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Ips.Warmup.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Ips.Warmup.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Ips.Warmup.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Ips.Warmup.Delete.route) }
            Self.record("TwilioSendGridContracts2.V3.Ips.Assigned.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Ips.Assigned.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Ips.Pools.Ips.Create.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Ips.Pools.Ips.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Ips.Pools.Ips.Delete.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Ips.Pools.Ips.Delete.route) }
            Self.record("TwilioSendGridContracts2.V3.Ips.Pools.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Ips.Pools.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Ips.Pools.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Ips.Pools.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Ips.Pools.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Ips.Pools.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Ips.Pools.Replace.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Ips.Pools.Replace.route) }
            Self.record("TwilioSendGridContracts2.V3.Ips.Pools.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Ips.Pools.Delete.route) }
            Self.record("TwilioSendGridContracts2.V3.Ips.Remaining.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Ips.Remaining.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("TwilioSendGridContracts2.V3.Ips.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Ips.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Ips.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Ips.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Ips.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Ips.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Campaigns.Schedules.Now.Create.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Campaigns.Schedules.Now.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Create.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Campaigns.Schedules.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Campaigns.Schedules.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Campaigns.Schedules.Create.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Campaigns.Schedules.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Campaigns.Schedules.Update.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Campaigns.Schedules.Update.route) }
            Self.record("TwilioSendGridContracts2.V3.Campaigns.Schedules.Delete.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Campaigns.Schedules.Delete.route) }
            Self.record("TwilioSendGridContracts2.V3.Campaigns.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Campaigns.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Campaigns.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Campaigns.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Campaigns.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Campaigns.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Campaigns.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Campaigns.Update.route) }
            Self.record("TwilioSendGridContracts2.V3.Campaigns.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Campaigns.Delete.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.CustomFields.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.CustomFields.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.CustomFields.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.CustomFields.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.CustomFields.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.CustomFields.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.CustomFields.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.CustomFields.Delete.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.List.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Create.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Add.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Add.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Delete.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Delete.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Lists.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Lists.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Lists.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Lists.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Lists.DeleteHeaders.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Lists.DeleteHeaders.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Lists.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Lists.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Lists.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Lists.Update.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Lists.DeleteListId.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Lists.DeleteListId.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Recipients.Lists.List.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Recipients.Lists.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Recipients.BillableCount.Get.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Recipients.BillableCount.Get.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Recipients.Count.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Recipients.Count.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Create.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Create.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Recipients.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Recipients.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Recipients.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Recipients.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Recipients.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Recipients.Update.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Recipients.DeleteHeaders.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Recipients.DeleteHeaders.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Recipients.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Recipients.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Recipients.DeleteRecipientId.route", expected: 2) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Recipients.DeleteRecipientId.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.ReservedFields.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.ReservedFields.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients.List.route", expected: 3) {
                Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients.List.route)
            }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Segments.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Segments.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Segments.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Segments.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Segments.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Segments.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Segments.Update.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Segments.Update.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Segments.Delete.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Segments.Delete.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Status.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Status.Get.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Exports.List.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Exports.List.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Exports.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Exports.Create.route) }
            Self.record("TwilioSendGridContracts2.V3.Contactdb.Exports.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridContracts2.V3.Contactdb.Exports.Get.route) }
        }
    }
#endif
