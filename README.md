# twilio-sendgrid

An unofficial interface for the Twilio SendGrid API. Not affiliated with or endorsed by Twilio SendGrid.

The whole API of SendGrid in Swift, written from the vendor's own OpenAPI description

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/twilio-sendgrid", branch: "main")`
- `.product(name: "Twilio Send Grid", package: "twilio-sendgrid")`
- `.product(name: "Twilio Send Grid Mail", package: "twilio-sendgrid")`
- `.product(name: "Twilio Send Grid HTTP Client", package: "twilio-sendgrid")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Twilio Send Grid Test Support", package: "twilio-sendgrid")`

## Start

`Twilio Send Grid Mail` holds the three calls under `/v3/mail`. A program that only sends mail takes this product
alone and builds none of the other calls. Every other call is in `Twilio Send Grid`.

A call for a subuser takes the header `on-behalf-of` as an argument.

## Products

- `Twilio Send Grid` (library)
- `Twilio Send Grid Mail` (library)
- `Twilio Send Grid HTTP Client` (library)
- `Twilio Send Grid Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `TwilioSendGridContracts1.V3.Alerts`

- `list(_:)`: `GET /v3/alerts`
- `create(_:_:)`: `POST /v3/alerts`
- `get(alertId:_:)`: `GET /v3/alerts/{alertId}`
- `update(alertId:_:_:)`: `PATCH /v3/alerts/{alertId}`
- `delete(alertId:_:)`: `DELETE /v3/alerts/{alertId}`

### `TwilioSendGridContracts1.V3.ApiKeys`

- `list(_:_:)`: `GET /v3/api_keys`
- `create(_:_:)`: `POST /v3/api_keys`
- `get(apiKeyId:_:)`: `GET /v3/api_keys/{apiKeyId}`
- `replace(apiKeyId:_:_:)`: `PUT /v3/api_keys/{apiKeyId}`
- `update(apiKeyId:_:_:)`: `PATCH /v3/api_keys/{apiKeyId}`
- `delete(apiKeyId:_:)`: `DELETE /v3/api_keys/{apiKeyId}`

### `TwilioSendGridContracts1.V3.Messages`

- `list(_:)`: `GET /v3/messages`
- `get(msgId:)`: `GET /v3/messages/{msgId}`

### `TwilioSendGridContracts1.V3.Messages.Download`

- `create(_:)`: `POST /v3/messages/download`
- `get(downloadUuid:)`: `GET /v3/messages/download/{downloadUuid}`

### `TwilioSendGridContracts1.V3.Partners.Accounts`

- `list(_:)`: `GET /v3/partners/accounts`
- `create(_:_:)`: `POST /v3/partners/accounts`
- `delete(accountId:)`: `DELETE /v3/partners/accounts/{accountId}`
- `sso(accountId:)`: `POST /v3/partners/accounts/{accountId}/sso`

### `TwilioSendGridContracts1.V3.Partners.Accounts.Ips`

- `get(accountId:_:)`: `GET /v3/partners/accounts/{accountId}/ips`
- `create(accountId:_:)`: `POST /v3/partners/accounts/{accountId}/ips`
- `delete(accountId:_:)`: `DELETE /v3/partners/accounts/{accountId}/ips`

### `TwilioSendGridContracts1.V3.Partners.Accounts.Offerings`

- `list(accountId:)`: `GET /v3/partners/accounts/{accountId}/offerings`
- `replace(accountId:_:)`: `PUT /v3/partners/accounts/{accountId}/offerings`

### `TwilioSendGridContracts1.V3.Partners.Accounts.State`

- `get(accountId:)`: `GET /v3/partners/accounts/{accountId}/state`
- `replace(accountId:_:)`: `PUT /v3/partners/accounts/{accountId}/state`

### `TwilioSendGridContracts1.V3.Partners.Offerings`

- `list()`: `GET /v3/partners/offerings`

### `TwilioSendGridContracts1.V3.User.Account`

- `get(_:)`: `GET /v3/user/account`

### `TwilioSendGridContracts1.V3.User.Credits`

- `get(_:)`: `GET /v3/user/credits`

### `TwilioSendGridContracts1.V3.User.Email`

- `get(_:)`: `GET /v3/user/email`
- `replace(_:_:)`: `PUT /v3/user/email`

### `TwilioSendGridContracts1.V3.User.Password`

- `replace(_:_:)`: `PUT /v3/user/password`

### `TwilioSendGridContracts1.V3.User.Profile`

- `get(_:)`: `GET /v3/user/profile`
- `update(_:_:)`: `PATCH /v3/user/profile`

### `TwilioSendGridContracts1.V3.User.ScheduledSends`

- `list(_:)`: `GET /v3/user/scheduled_sends`
- `create(_:_:)`: `POST /v3/user/scheduled_sends`
- `list(batchId:_:)`: `GET /v3/user/scheduled_sends/{batchId}`
- `update(batchId:_:_:)`: `PATCH /v3/user/scheduled_sends/{batchId}`
- `delete(batchId:_:)`: `DELETE /v3/user/scheduled_sends/{batchId}`

### `TwilioSendGridContracts1.V3.User.Settings.EnforcedTls`

- `get(_:)`: `GET /v3/user/settings/enforced_tls`
- `update(_:_:)`: `PATCH /v3/user/settings/enforced_tls`

### `TwilioSendGridContracts1.V3.User.Username`

- `get(_:)`: `GET /v3/user/username`
- `replace(_:_:)`: `PUT /v3/user/username`

### `TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings`

- `create(_:_:)`: `POST /v3/user/webhooks/event/settings`
- `get(id:_:_:)`: `GET /v3/user/webhooks/event/settings/{id}`
- `update(id:_:_:_:)`: `PATCH /v3/user/webhooks/event/settings/{id}`
- `delete(id:_:)`: `DELETE /v3/user/webhooks/event/settings/{id}`

### `TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.All`

- `get(_:_:)`: `GET /v3/user/webhooks/event/settings/all`

### `TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed`

- `get(id:_:)`: `GET /v3/user/webhooks/event/settings/signed/{id}`
- `update(id:_:_:)`: `PATCH /v3/user/webhooks/event/settings/signed/{id}`

### `TwilioSendGridContracts1.V3.User.Webhooks.Event.Test`

- `create(_:_:)`: `POST /v3/user/webhooks/event/test`

### `TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings`

- `list(_:)`: `GET /v3/user/webhooks/parse/settings`
- `create(_:_:)`: `POST /v3/user/webhooks/parse/settings`
- `get(hostname:_:)`: `GET /v3/user/webhooks/parse/settings/{hostname}`
- `update(hostname:_:_:)`: `PATCH /v3/user/webhooks/parse/settings/{hostname}`
- `delete(hostname:_:)`: `DELETE /v3/user/webhooks/parse/settings/{hostname}`

### `TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats`

- `list(_:_:)`: `GET /v3/user/webhooks/parse/stats`

### `TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies`

- `list(_:)`: `GET /v3/user/webhooks/security/policies`
- `create(_:_:)`: `POST /v3/user/webhooks/security/policies`
- `get(id:_:)`: `GET /v3/user/webhooks/security/policies/{id}`
- `update(id:_:_:)`: `PATCH /v3/user/webhooks/security/policies/{id}`
- `delete(id:_:_:)`: `DELETE /v3/user/webhooks/security/policies/{id}`

### `TwilioSendGridContracts1.V3.Validations.Email`

- `create(_:)`: `POST /v3/validations/email`

### `TwilioSendGridContracts1.V3.Validations.Email.Jobs`

- `list()`: `GET /v3/validations/email/jobs`
- `create(_:)`: `PUT /v3/validations/email/jobs`
- `get(jobId:)`: `GET /v3/validations/email/jobs/{jobId}`

### `TwilioSendGridContracts1.V3.Whitelabel.Dns.Email`

- `create(_:)`: `POST /v3/whitelabel/dns/email`

### `TwilioSendGridContracts1.V3.Whitelabel.Domains`

- `list(_:_:)`: `GET /v3/whitelabel/domains`
- `create(_:_:)`: `POST /v3/whitelabel/domains`
- `validate(id:_:)`: `POST /v3/whitelabel/domains/{id}/validate`
- `get(id:_:)`: `GET /v3/whitelabel/domains/{id}`
- `update(id:_:_:)`: `PATCH /v3/whitelabel/domains/{id}`
- `delete(id:_:)`: `DELETE /v3/whitelabel/domains/{id}`
- `subuserAdd(id:_:)`: `POST /v3/whitelabel/domains/{id}/subuser:add`

### `TwilioSendGridContracts1.V3.Whitelabel.Domains.Default`

- `list(_:_:)`: `GET /v3/whitelabel/domains/default`

### `TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips`

- `create(id:_:_:)`: `POST /v3/whitelabel/domains/{id}/ips`
- `delete(id:ip:_:)`: `DELETE /v3/whitelabel/domains/{id}/ips/{ip}`

### `TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser`

- `get(_:)`: `GET /v3/whitelabel/domains/subuser`
- `delete(_:)`: `DELETE /v3/whitelabel/domains/subuser`
- `create(id:_:)`: `POST /v3/whitelabel/domains/{id}/subuser`
- `delete(id:_:)`: `DELETE /v3/whitelabel/domains/{id}/subuser`

### `TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.All`

- `list(_:)`: `GET /v3/whitelabel/domains/subuser/all`

### `TwilioSendGridContracts1.V3.Whitelabel.Ips`

- `list(_:_:)`: `GET /v3/whitelabel/ips`
- `create(_:_:)`: `POST /v3/whitelabel/ips`
- `get(id:_:)`: `GET /v3/whitelabel/ips/{id}`
- `delete(id:_:)`: `DELETE /v3/whitelabel/ips/{id}`
- `validate(id:_:)`: `POST /v3/whitelabel/ips/{id}/validate`

### `TwilioSendGridContracts1.V3.Whitelabel.Links`

- `list(_:_:)`: `GET /v3/whitelabel/links`
- `create(_:_:)`: `POST /v3/whitelabel/links`
- `get(id:_:)`: `GET /v3/whitelabel/links/{id}`
- `update(id:_:_:)`: `PATCH /v3/whitelabel/links/{id}`
- `delete(id:_:)`: `DELETE /v3/whitelabel/links/{id}`
- `validate(id:_:)`: `POST /v3/whitelabel/links/{id}/validate`
- `subuserId(id:_:)`: `POST /v3/whitelabel/links/{id}/subuser`

### `TwilioSendGridContracts1.V3.Whitelabel.Links.Default`

- `get(_:_:)`: `GET /v3/whitelabel/links/default`

### `TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser`

- `get(_:)`: `GET /v3/whitelabel/links/subuser`
- `delete(_:)`: `DELETE /v3/whitelabel/links/subuser`

### `TwilioSendGridContracts2.V3.AccessSettings.Activity`

- `list(_:_:)`: `GET /v3/access_settings/activity`

### `TwilioSendGridContracts2.V3.AccessSettings.Whitelist`

- `list(_:)`: `GET /v3/access_settings/whitelist`
- `create(_:_:)`: `POST /v3/access_settings/whitelist`
- `delete(_:_:)`: `DELETE /v3/access_settings/whitelist`
- `get(ruleId:_:)`: `GET /v3/access_settings/whitelist/{ruleId}`
- `delete(ruleId:_:)`: `DELETE /v3/access_settings/whitelist/{ruleId}`

### `TwilioSendGridContracts2.V3.Campaigns`

- `list(_:_:)`: `GET /v3/campaigns`
- `create(_:_:)`: `POST /v3/campaigns`
- `get(campaignId:_:)`: `GET /v3/campaigns/{campaignId}`
- `update(campaignId:_:_:)`: `PATCH /v3/campaigns/{campaignId}`
- `delete(campaignId:_:)`: `DELETE /v3/campaigns/{campaignId}`

### `TwilioSendGridContracts2.V3.Campaigns.Schedules`

- `get(campaignId:_:)`: `GET /v3/campaigns/{campaignId}/schedules`
- `create(campaignId:_:_:)`: `POST /v3/campaigns/{campaignId}/schedules`
- `update(campaignId:_:_:)`: `PATCH /v3/campaigns/{campaignId}/schedules`
- `delete(campaignId:_:)`: `DELETE /v3/campaigns/{campaignId}/schedules`

### `TwilioSendGridContracts2.V3.Campaigns.Schedules.Now`

- `create(campaignId:_:)`: `POST /v3/campaigns/{campaignId}/schedules/now`

### `TwilioSendGridContracts2.V3.Campaigns.Schedules.Test`

- `create(campaignId:_:_:)`: `POST /v3/campaigns/{campaignId}/schedules/test`

### `TwilioSendGridContracts2.V3.Contactdb.CustomFields`

- `list(_:)`: `GET /v3/contactdb/custom_fields`
- `create(_:_:)`: `POST /v3/contactdb/custom_fields`
- `get(customFieldId:_:)`: `GET /v3/contactdb/custom_fields/{customFieldId}`
- `delete(customFieldId:_:)`: `DELETE /v3/contactdb/custom_fields/{customFieldId}`

### `TwilioSendGridContracts2.V3.Contactdb.Exports`

- `list()`: `GET /v3/contactdb/exports`
- `create(_:)`: `POST /v3/contactdb/exports`
- `get(id:)`: `GET /v3/contactdb/exports/{id}`

### `TwilioSendGridContracts2.V3.Contactdb.Lists`

- `list(_:)`: `GET /v3/contactdb/lists`
- `create(_:_:)`: `POST /v3/contactdb/lists`
- `delete(_:_:)`: `DELETE /v3/contactdb/lists`
- `get(listId:_:)`: `GET /v3/contactdb/lists/{listId}`
- `update(listId:_:_:)`: `PATCH /v3/contactdb/lists/{listId}`
- `delete(listId:_:_:)`: `DELETE /v3/contactdb/lists/{listId}`

### `TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients`

- `list(listId:_:_:)`: `GET /v3/contactdb/lists/{listId}/recipients`
- `create(listId:_:_:)`: `POST /v3/contactdb/lists/{listId}/recipients`
- `add(listId:recipientId:_:)`: `POST /v3/contactdb/lists/{listId}/recipients/{recipientId}`
- `delete(listId:recipientId:_:)`: `DELETE /v3/contactdb/lists/{listId}/recipients/{recipientId}`

### `TwilioSendGridContracts2.V3.Contactdb.Recipients`

- `list(_:_:)`: `GET /v3/contactdb/recipients`
- `create(_:_:)`: `POST /v3/contactdb/recipients`
- `update(_:_:)`: `PATCH /v3/contactdb/recipients`
- `delete(_:_:)`: `DELETE /v3/contactdb/recipients`
- `get(recipientId:_:)`: `GET /v3/contactdb/recipients/{recipientId}`
- `delete(recipientId:_:)`: `DELETE /v3/contactdb/recipients/{recipientId}`

### `TwilioSendGridContracts2.V3.Contactdb.Recipients.BillableCount`

- `get(_:)`: `GET /v3/contactdb/recipients/billable_count`

### `TwilioSendGridContracts2.V3.Contactdb.Recipients.Count`

- `get(_:)`: `GET /v3/contactdb/recipients/count`

### `TwilioSendGridContracts2.V3.Contactdb.Recipients.Lists`

- `list(recipientId:_:)`: `GET /v3/contactdb/recipients/{recipientId}/lists`

### `TwilioSendGridContracts2.V3.Contactdb.Recipients.Search`

- `get(_:_:)`: `GET /v3/contactdb/recipients/search`
- `create(_:)`: `POST /v3/contactdb/recipients/search`

### `TwilioSendGridContracts2.V3.Contactdb.ReservedFields`

- `get(_:)`: `GET /v3/contactdb/reserved_fields`

### `TwilioSendGridContracts2.V3.Contactdb.Segments`

- `list(_:)`: `GET /v3/contactdb/segments`
- `create(_:_:)`: `POST /v3/contactdb/segments`
- `get(segmentId:_:)`: `GET /v3/contactdb/segments/{segmentId}`
- `update(segmentId:_:_:)`: `PATCH /v3/contactdb/segments/{segmentId}`
- `delete(segmentId:_:_:)`: `DELETE /v3/contactdb/segments/{segmentId}`

### `TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients`

- `list(segmentId:_:_:)`: `GET /v3/contactdb/segments/{segmentId}/recipients`

### `TwilioSendGridContracts2.V3.Contactdb.Status`

- `get(_:)`: `GET /v3/contactdb/status`

### `TwilioSendGridContracts2.V3.Ips`

- `list(_:)`: `GET /v3/ips`
- `create(_:)`: `POST /v3/ips`
- `get(ipAddress:)`: `GET /v3/ips/{ipAddress}`

### `TwilioSendGridContracts2.V3.Ips.Assigned`

- `list()`: `GET /v3/ips/assigned`

### `TwilioSendGridContracts2.V3.Ips.Pools`

- `list()`: `GET /v3/ips/pools`
- `create(_:)`: `POST /v3/ips/pools`
- `get(poolName:)`: `GET /v3/ips/pools/{poolName}`
- `replace(poolName:_:)`: `PUT /v3/ips/pools/{poolName}`
- `delete(poolName:)`: `DELETE /v3/ips/pools/{poolName}`

### `TwilioSendGridContracts2.V3.Ips.Pools.Ips`

- `create(poolName:_:)`: `POST /v3/ips/pools/{poolName}/ips`
- `delete(poolName:ip:)`: `DELETE /v3/ips/pools/{poolName}/ips/{ip}`

### `TwilioSendGridContracts2.V3.Ips.Remaining`

- `get()`: `GET /v3/ips/remaining`

### `TwilioSendGridContracts2.V3.Ips.Warmup`

- `list()`: `GET /v3/ips/warmup`
- `create(_:)`: `POST /v3/ips/warmup`
- `get(ipAddress:)`: `GET /v3/ips/warmup/{ipAddress}`
- `delete(ipAddress:)`: `DELETE /v3/ips/warmup/{ipAddress}`

### `TwilioSendGridContracts2.V3.Marketing.Contacts`

- `get()`: `GET /v3/marketing/contacts`
- `addOrUpdate(_:)`: `PUT /v3/marketing/contacts`
- `delete(_:)`: `DELETE /v3/marketing/contacts`
- `get(id:)`: `GET /v3/marketing/contacts/{id}`

### `TwilioSendGridContracts2.V3.Marketing.Contacts.Batch`

- `get(_:)`: `POST /v3/marketing/contacts/batch`

### `TwilioSendGridContracts2.V3.Marketing.Contacts.Count`

- `get()`: `GET /v3/marketing/contacts/count`

### `TwilioSendGridContracts2.V3.Marketing.Contacts.Exports`

- `list()`: `GET /v3/marketing/contacts/exports`
- `create(_:)`: `POST /v3/marketing/contacts/exports`
- `get(id:)`: `GET /v3/marketing/contacts/exports/{id}`

### `TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers`

- `delete(id:_:)`: `DELETE /v3/marketing/contacts/{id}/identifiers`

### `TwilioSendGridContracts2.V3.Marketing.Contacts.Imports`

- `create(_:)`: `PUT /v3/marketing/contacts/imports`
- `get(id:)`: `GET /v3/marketing/contacts/imports/{id}`

### `TwilioSendGridContracts2.V3.Marketing.Contacts.Search`

- `create(_:)`: `POST /v3/marketing/contacts/search`

### `TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Emails`

- `get(_:)`: `POST /v3/marketing/contacts/search/emails`

### `TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers`

- `get(identifierType:_:)`: `POST /v3/marketing/contacts/search/identifiers/{identifierType}`

### `TwilioSendGridContracts2.V3.Marketing.FieldDefinitions`

- `get()`: `GET /v3/marketing/field_definitions`
- `create(_:)`: `POST /v3/marketing/field_definitions`
- `update(customFieldId:_:)`: `PATCH /v3/marketing/field_definitions/{customFieldId}`
- `delete(customFieldId:)`: `DELETE /v3/marketing/field_definitions/{customFieldId}`

### `TwilioSendGridContracts2.V3.Marketing.Integrations`

- `list()`: `GET /v3/marketing/integrations`
- `create(_:)`: `POST /v3/marketing/integrations`
- `delete(_:)`: `DELETE /v3/marketing/integrations`
- `get(id:)`: `GET /v3/marketing/integrations/{id}`
- `update(id:_:)`: `PATCH /v3/marketing/integrations/{id}`

### `TwilioSendGridContracts2.V3.Marketing.Lists`

- `list(_:)`: `GET /v3/marketing/lists`
- `create(_:)`: `POST /v3/marketing/lists`
- `get(id:_:)`: `GET /v3/marketing/lists/{id}`
- `update(id:_:)`: `PATCH /v3/marketing/lists/{id}`
- `delete(id:_:)`: `DELETE /v3/marketing/lists/{id}`

### `TwilioSendGridContracts2.V3.Marketing.Lists.Contacts`

- `delete(id:_:)`: `DELETE /v3/marketing/lists/{id}/contacts`

### `TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Count`

- `get(id:)`: `GET /v3/marketing/lists/{id}/contacts/count`

### `TwilioSendGridContracts2.V3.Marketing.Segments`

- `list(_:)`: `GET /v3/marketing/segments`
- `get(segmentId:_:)`: `GET /v3/marketing/segments/{segmentId}`
- `delete(segmentId:)`: `DELETE /v3/marketing/segments/{segmentId}`

### `TwilioSendGridContracts2.V3.Marketing.Segments.V2`

- `list(_:)`: `GET /v3/marketing/segments/2.0`
- `create(_:)`: `POST /v3/marketing/segments/2.0`
- `get(segmentId:_:)`: `GET /v3/marketing/segments/2.0/{segmentId}`
- `update(segmentId:_:)`: `PATCH /v3/marketing/segments/2.0/{segmentId}`
- `delete(segmentId:)`: `DELETE /v3/marketing/segments/2.0/{segmentId}`

### `TwilioSendGridContracts2.V3.Marketing.Segments.V2.Refresh`

- `refresh(segmentId:_:)`: `POST /v3/marketing/segments/2.0/refresh/{segmentId}`

### `TwilioSendGridContracts2.V3.Marketing.Senders`

- `list(_:)`: `GET /v3/marketing/senders`
- `create(_:_:)`: `POST /v3/marketing/senders`
- `get(id:_:)`: `GET /v3/marketing/senders/{id}`
- `update(id:_:_:)`: `PATCH /v3/marketing/senders/{id}`
- `delete(id:_:)`: `DELETE /v3/marketing/senders/{id}`
- `resendVerification(id:_:)`: `POST /v3/marketing/senders/{id}/resend_verification`

### `TwilioSendGridContracts2.V3.Marketing.Singlesends`

- `list(_:)`: `GET /v3/marketing/singlesends`
- `create(_:)`: `POST /v3/marketing/singlesends`
- `delete(_:)`: `DELETE /v3/marketing/singlesends`
- `get(id:)`: `GET /v3/marketing/singlesends/{id}`
- `duplicate(id:_:)`: `POST /v3/marketing/singlesends/{id}`
- `update(id:_:)`: `PATCH /v3/marketing/singlesends/{id}`
- `delete(id:)`: `DELETE /v3/marketing/singlesends/{id}`

### `TwilioSendGridContracts2.V3.Marketing.Singlesends.Categories`

- `list()`: `GET /v3/marketing/singlesends/categories`

### `TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule`

- `create(id:_:)`: `PUT /v3/marketing/singlesends/{id}/schedule`
- `delete(id:)`: `DELETE /v3/marketing/singlesends/{id}/schedule`

### `TwilioSendGridContracts2.V3.Marketing.Singlesends.Search`

- `create(_:_:)`: `POST /v3/marketing/singlesends/search`

### `TwilioSendGridContracts2.V3.Marketing.Stats.Automations`

- `list(_:)`: `GET /v3/marketing/stats/automations`
- `get(id:_:)`: `GET /v3/marketing/stats/automations/{id}`

### `TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Export`

- `get(_:)`: `GET /v3/marketing/stats/automations/export`

### `TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Links`

- `list(id:_:)`: `GET /v3/marketing/stats/automations/{id}/links`

### `TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends`

- `list(_:)`: `GET /v3/marketing/stats/singlesends`
- `get(id:_:)`: `GET /v3/marketing/stats/singlesends/{id}`

### `TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Export`

- `get(_:)`: `GET /v3/marketing/stats/singlesends/export`

### `TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links`

- `list(id:_:)`: `GET /v3/marketing/stats/singlesends/{id}/links`

### `TwilioSendGridContracts2.V3.Marketing.Test.SendEmail`

- `create(_:)`: `POST /v3/marketing/test/send_email`

### `TwilioSendGridContracts2.V3.SendIps.Ips`

- `list(_:)`: `GET /v3/send_ips/ips`
- `create(_:)`: `POST /v3/send_ips/ips`
- `get(ip:_:)`: `GET /v3/send_ips/ips/{ip}`
- `update(ip:_:)`: `PATCH /v3/send_ips/ips/{ip}`
- `subusersBatchAdd(ip:_:)`: `POST /v3/send_ips/ips/{ip}/subusers:batchAdd`
- `subusersBatchDelete(ip:_:)`: `POST /v3/send_ips/ips/{ip}/subusers:batchDelete`

### `TwilioSendGridContracts2.V3.SendIps.Ips.Subusers`

- `list(ip:_:)`: `GET /v3/send_ips/ips/{ip}/subusers`

### `TwilioSendGridContracts2.V3.SendIps.Pools`

- `list(_:)`: `GET /v3/send_ips/pools`
- `create(_:)`: `POST /v3/send_ips/pools`
- `get(poolid:_:)`: `GET /v3/send_ips/pools/{poolid}`
- `replace(poolid:_:)`: `PUT /v3/send_ips/pools/{poolid}`
- `delete(poolid:)`: `DELETE /v3/send_ips/pools/{poolid}`
- `ipsBatchAdd(poolid:_:)`: `POST /v3/send_ips/pools/{poolid}/ips:batchAdd`
- `ipsBatchDelete(poolid:_:)`: `POST /v3/send_ips/pools/{poolid}/ips:batchDelete`

### `TwilioSendGridContracts2.V3.SendIps.Pools.Ips`

- `list(poolid:_:)`: `GET /v3/send_ips/pools/{poolid}/ips`

### `TwilioSendGridContracts3.V3.Asm.Groups`

- `list(_:_:)`: `GET /v3/asm/groups`
- `create(_:_:)`: `POST /v3/asm/groups`
- `get(groupId:_:)`: `GET /v3/asm/groups/{groupId}`
- `update(groupId:_:_:)`: `PATCH /v3/asm/groups/{groupId}`
- `delete(groupId:_:)`: `DELETE /v3/asm/groups/{groupId}`

### `TwilioSendGridContracts3.V3.Asm.Groups.Suppressions`

- `list(groupId:_:)`: `GET /v3/asm/groups/{groupId}/suppressions`
- `create(groupId:_:_:)`: `POST /v3/asm/groups/{groupId}/suppressions`
- `delete(groupId:email:_:)`: `DELETE /v3/asm/groups/{groupId}/suppressions/{email}`

### `TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Search`

- `create(groupId:_:_:)`: `POST /v3/asm/groups/{groupId}/suppressions/search`

### `TwilioSendGridContracts3.V3.Asm.Suppressions`

- `list(_:)`: `GET /v3/asm/suppressions`
- `get(email:_:)`: `GET /v3/asm/suppressions/{email}`

### `TwilioSendGridContracts3.V3.Asm.Suppressions.Global`

- `create(_:_:)`: `POST /v3/asm/suppressions/global`
- `get(email:_:)`: `GET /v3/asm/suppressions/global/{email}`
- `delete(email:_:)`: `DELETE /v3/asm/suppressions/global/{email}`

### `TwilioSendGridContracts3.V3.Browsers.Stats`

- `list(_:_:)`: `GET /v3/browsers/stats`

### `TwilioSendGridContracts3.V3.Categories`

- `list(_:_:)`: `GET /v3/categories`

### `TwilioSendGridContracts3.V3.Categories.Stats`

- `list(_:_:)`: `GET /v3/categories/stats`

### `TwilioSendGridContracts3.V3.Categories.Stats.Sums`

- `get(_:_:)`: `GET /v3/categories/stats/sums`

### `TwilioSendGridContracts3.V3.Clients.Stats`

- `list(_:_:)`: `GET /v3/clients/stats`
- `list(clientType:_:_:)`: `GET /v3/clients/{clientType}/stats`

### `TwilioSendGridContracts3.V3.Designs`

- `list(_:)`: `GET /v3/designs`
- `create(_:)`: `POST /v3/designs`
- `get(id:)`: `GET /v3/designs/{id}`
- `duplicate(id:_:)`: `POST /v3/designs/{id}`
- `update(id:_:)`: `PATCH /v3/designs/{id}`
- `delete(id:)`: `DELETE /v3/designs/{id}`

### `TwilioSendGridContracts3.V3.Designs.PreBuilts`

- `list(_:)`: `GET /v3/designs/pre-builts`
- `get(id:)`: `GET /v3/designs/pre-builts/{id}`
- `duplicate(id:_:)`: `POST /v3/designs/pre-builts/{id}`

### `TwilioSendGridContracts3.V3.Devices.Stats`

- `list(_:_:)`: `GET /v3/devices/stats`

### `TwilioSendGridContracts3.V3.Engagementquality.Scores`

- `get(_:_:)`: `GET /v3/engagementquality/scores`

### `TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores`

- `get(_:_:)`: `GET /v3/engagementquality/subusers/scores`

### `TwilioSendGridContracts3.V3.Geo.Stats`

- `list(_:_:)`: `GET /v3/geo/stats`

### `TwilioSendGridContracts3.V3.Logs`

- `get(sgMessageId:_:)`: `GET /v3/logs/{sgMessageId}`
- `search(_:)`: `POST /v3/logs`

### `TwilioSendGridContracts3.V3.MailSettings`

- `get(_:_:)`: `GET /v3/mail_settings`

### `TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist`

- `get(_:)`: `GET /v3/mail_settings/address_whitelist`
- `update(_:_:)`: `PATCH /v3/mail_settings/address_whitelist`

### `TwilioSendGridContracts3.V3.MailSettings.BouncePurge`

- `get(_:)`: `GET /v3/mail_settings/bounce_purge`
- `update(_:_:)`: `PATCH /v3/mail_settings/bounce_purge`

### `TwilioSendGridContracts3.V3.MailSettings.Footer`

- `get(_:)`: `GET /v3/mail_settings/footer`
- `update(_:_:)`: `PATCH /v3/mail_settings/footer`

### `TwilioSendGridContracts3.V3.MailSettings.ForwardBounce`

- `get(_:)`: `GET /v3/mail_settings/forward_bounce`
- `update(_:_:)`: `PATCH /v3/mail_settings/forward_bounce`

### `TwilioSendGridContracts3.V3.MailSettings.ForwardSpam`

- `get(_:)`: `GET /v3/mail_settings/forward_spam`
- `update(_:_:)`: `PATCH /v3/mail_settings/forward_spam`

### `TwilioSendGridContracts3.V3.MailSettings.Template`

- `get(_:)`: `GET /v3/mail_settings/template`
- `update(_:_:)`: `PATCH /v3/mail_settings/template`

### `TwilioSendGridContracts3.V3.MailboxProviders.Stats`

- `list(_:_:)`: `GET /v3/mailbox_providers/stats`

### `TwilioSendGridContracts3.V3.PartnerSettings`

- `get(_:_:)`: `GET /v3/partner_settings`

### `TwilioSendGridContracts3.V3.Recipients.Erasejob`

- `create(_:_:)`: `POST /v3/recipients/erasejob`

### `TwilioSendGridContracts3.V3.Scopes`

- `get(_:)`: `GET /v3/scopes`

### `TwilioSendGridContracts3.V3.Senders`

- `list(_:)`: `GET /v3/senders`
- `create(_:_:)`: `POST /v3/senders`
- `get(senderId:_:)`: `GET /v3/senders/{senderId}`
- `update(senderId:_:_:)`: `PATCH /v3/senders/{senderId}`
- `delete(senderId:_:)`: `DELETE /v3/senders/{senderId}`
- `resendVerification(senderId:_:)`: `POST /v3/senders/{senderId}/resend_verification`

### `TwilioSendGridContracts3.V3.Sso.Certificates`

- `create(_:)`: `POST /v3/sso/certificates`
- `get(certId:)`: `GET /v3/sso/certificates/{certId}`
- `update(certId:_:)`: `PATCH /v3/sso/certificates/{certId}`
- `delete(certId:)`: `DELETE /v3/sso/certificates/{certId}`

### `TwilioSendGridContracts3.V3.Sso.Integrations`

- `list(_:)`: `GET /v3/sso/integrations`
- `create(_:)`: `POST /v3/sso/integrations`
- `get(id:_:)`: `GET /v3/sso/integrations/{id}`
- `update(id:_:_:)`: `PATCH /v3/sso/integrations/{id}`
- `delete(id:)`: `DELETE /v3/sso/integrations/{id}`

### `TwilioSendGridContracts3.V3.Sso.Integrations.Certificates`

- `list(id:)`: `GET /v3/sso/integrations/{id}/certificates`

### `TwilioSendGridContracts3.V3.Sso.Teammates`

- `create(_:)`: `POST /v3/sso/teammates`
- `update(username:_:)`: `PATCH /v3/sso/teammates/{username}`

### `TwilioSendGridContracts3.V3.Stats`

- `list(_:_:)`: `GET /v3/stats`

### `TwilioSendGridContracts3.V3.Subusers`

- `list(_:)`: `GET /v3/subusers`
- `create(_:)`: `POST /v3/subusers`
- `update(subuserName:_:)`: `PATCH /v3/subusers/{subuserName}`
- `delete(subuserName:)`: `DELETE /v3/subusers/{subuserName}`

### `TwilioSendGridContracts3.V3.Subusers.Credits`

- `get(subuserName:)`: `GET /v3/subusers/{subuserName}/credits`
- `replace(subuserName:_:)`: `PUT /v3/subusers/{subuserName}/credits`

### `TwilioSendGridContracts3.V3.Subusers.Credits.Remaining`

- `update(subuserName:_:)`: `PATCH /v3/subusers/{subuserName}/credits/remaining`

### `TwilioSendGridContracts3.V3.Subusers.Ips`

- `replace(subuserName:_:)`: `PUT /v3/subusers/{subuserName}/ips`

### `TwilioSendGridContracts3.V3.Subusers.Reputations`

- `list(_:)`: `GET /v3/subusers/reputations`

### `TwilioSendGridContracts3.V3.Subusers.Stats`

- `list(_:)`: `GET /v3/subusers/stats`

### `TwilioSendGridContracts3.V3.Subusers.Stats.Monthly`

- `get(subuserName:_:)`: `GET /v3/subusers/{subuserName}/stats/monthly`
- `get(_:)`: `GET /v3/subusers/stats/monthly`

### `TwilioSendGridContracts3.V3.Subusers.Stats.Sums`

- `get(_:)`: `GET /v3/subusers/stats/sums`

### `TwilioSendGridContracts3.V3.Subusers.WebsiteAccess`

- `update(subuserName:_:)`: `PATCH /v3/subusers/{subuserName}/website_access`

### `TwilioSendGridContracts3.V3.Suppression.Blocks`

- `list(_:_:)`: `GET /v3/suppression/blocks`
- `delete(_:_:)`: `DELETE /v3/suppression/blocks`
- `list(email:_:)`: `GET /v3/suppression/blocks/{email}`
- `delete(email:_:)`: `DELETE /v3/suppression/blocks/{email}`

### `TwilioSendGridContracts3.V3.Suppression.Bounces`

- `list(_:_:)`: `GET /v3/suppression/bounces`
- `delete(_:_:)`: `DELETE /v3/suppression/bounces`
- `list(email:_:)`: `GET /v3/suppression/bounces/{email}`
- `delete(email:_:)`: `DELETE /v3/suppression/bounces/{email}`

### `TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications`

- `get(_:_:)`: `GET /v3/suppression/bounces/classifications`
- `get(classification:_:_:)`: `GET /v3/suppression/bounces/classifications/{classification}`

### `TwilioSendGridContracts3.V3.Suppression.InvalidEmails`

- `list(_:_:)`: `GET /v3/suppression/invalid_emails`
- `delete(_:_:)`: `DELETE /v3/suppression/invalid_emails`
- `list(email:_:)`: `GET /v3/suppression/invalid_emails/{email}`
- `delete(email:_:)`: `DELETE /v3/suppression/invalid_emails/{email}`

### `TwilioSendGridContracts3.V3.Suppression.SpamReports`

- `list(_:_:)`: `GET /v3/suppression/spam_reports`
- `delete(_:_:)`: `DELETE /v3/suppression/spam_reports`
- `list(email:_:)`: `GET /v3/suppression/spam_reports/{email}`
- `delete(email:_:)`: `DELETE /v3/suppression/spam_reports/{email}`

### `TwilioSendGridContracts3.V3.Suppression.Unsubscribes`

- `list(_:_:)`: `GET /v3/suppression/unsubscribes`

### `TwilioSendGridContracts3.V3.Teammates`

- `list(_:_:)`: `GET /v3/teammates`
- `create(_:_:)`: `POST /v3/teammates`
- `get(username:_:)`: `GET /v3/teammates/{username}`
- `update(username:_:_:)`: `PATCH /v3/teammates/{username}`
- `delete(username:_:)`: `DELETE /v3/teammates/{username}`

### `TwilioSendGridContracts3.V3.Teammates.Pending`

- `list(_:)`: `GET /v3/teammates/pending`
- `delete(token:_:)`: `DELETE /v3/teammates/pending/{token}`
- `resend(token:_:)`: `POST /v3/teammates/pending/{token}/resend`

### `TwilioSendGridContracts3.V3.Teammates.SubuserAccess`

- `get(username:_:)`: `GET /v3/teammates/{username}/subuser_access`

### `TwilioSendGridContracts3.V3.Templates`

- `list(_:_:)`: `GET /v3/templates`
- `create(_:_:)`: `POST /v3/templates`
- `get(templateId:_:)`: `GET /v3/templates/{templateId}`
- `duplicate(templateId:_:_:)`: `POST /v3/templates/{templateId}`
- `update(templateId:_:_:)`: `PATCH /v3/templates/{templateId}`
- `delete(templateId:_:)`: `DELETE /v3/templates/{templateId}`

### `TwilioSendGridContracts3.V3.Templates.Versions`

- `create(templateId:_:_:)`: `POST /v3/templates/{templateId}/versions`
- `get(templateId:versionId:_:)`: `GET /v3/templates/{templateId}/versions/{versionId}`
- `update(templateId:versionId:_:_:)`: `PATCH /v3/templates/{templateId}/versions/{versionId}`
- `delete(templateId:versionId:_:)`: `DELETE /v3/templates/{templateId}/versions/{versionId}`
- `activate(templateId:versionId:_:)`: `POST /v3/templates/{templateId}/versions/{versionId}/activate`

### `TwilioSendGridContracts4.V3.TrackingSettings`

- `get(_:)`: `GET /v3/tracking_settings`

### `TwilioSendGridContracts4.V3.TrackingSettings.Click`

- `get(_:)`: `GET /v3/tracking_settings/click`
- `update(_:_:)`: `PATCH /v3/tracking_settings/click`

### `TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics`

- `get(_:)`: `GET /v3/tracking_settings/google_analytics`
- `update(_:_:)`: `PATCH /v3/tracking_settings/google_analytics`

### `TwilioSendGridContracts4.V3.TrackingSettings.Open`

- `get(_:)`: `GET /v3/tracking_settings/open`
- `update(_:_:)`: `PATCH /v3/tracking_settings/open`

### `TwilioSendGridContracts4.V3.TrackingSettings.Subscription`

- `get(_:)`: `GET /v3/tracking_settings/subscription`
- `update(_:_:)`: `PATCH /v3/tracking_settings/subscription`

### `TwilioSendGridContracts4.V3.VerifiedSenders`

- `list(_:)`: `GET /v3/verified_senders`
- `create(_:)`: `POST /v3/verified_senders`
- `update(id:_:)`: `PATCH /v3/verified_senders/{id}`
- `delete(id:)`: `DELETE /v3/verified_senders/{id}`

### `TwilioSendGridContracts4.V3.VerifiedSenders.Domains`

- `get()`: `GET /v3/verified_senders/domains`

### `TwilioSendGridContracts4.V3.VerifiedSenders.Resend`

- `send(id:)`: `POST /v3/verified_senders/resend/{id}`

### `TwilioSendGridContracts4.V3.VerifiedSenders.StepsCompleted`

- `get()`: `GET /v3/verified_senders/steps_completed`

### `TwilioSendGridContracts4.V3.VerifiedSenders.Verify`

- `get(token:)`: `GET /v3/verified_senders/verify/{token}`

### `TwilioSendGridMailContracts.API.V3.Mail.Batch`

- `create(_:)`: `POST /v3/mail/batch`
- `get(batchId:_:)`: `GET /v3/mail/batch/{batchId}`

### `TwilioSendGridMailContracts.API.V3.Mail.Send`

- `create(_:_:)`: `POST /v3/mail/send`

## Laws

- `Twilio.SendGrid.API.Laws.reads(_:)`
- `Twilio.SendGrid.Mail.API.Laws.reads(_:)`

## Left out

- Webhooks that SendGrid sends to you (event, inbound parse) are no calls of this description and are not read.
- The reply of `GET /v3/messages/download/{download_uuid}` is what the description states: an address, not the file.

## Notice

The descriptions in `Tests/Fixtures` are Twilio's, under the MIT License, which stands beside them, and keep that
licence. Our AGPL and commercial licence cover only what we add. This package is independent of Twilio and SendGrid and
is not affiliated with them.
