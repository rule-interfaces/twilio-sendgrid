# Notice

The `tsg_*.json` files in this folder are Twilio's description of the SendGrid API, copied from
https://github.com/twilio/sendgrid-oai, where they stand in the folder `spec/json` under the same names. The weekly update (`.github/workflows/update.yml`)
copies them again, from the addresses in `source.json`, so the history of each file says when its copy was
made. A file that Twilio adds there is not taken until it is named in `source.json` and in a profile. They are unchanged.

They are Copyright (c) 2024 Twilio and licensed under the MIT License, whose text stands in `LICENSE` beside them as it
stands in that repository; the update stops when that text changes. No file stated other terms when the package was
made. This package is not affiliated with Twilio or SendGrid.

## Parts

| Namespace | Files |
|---|---|
| `Twilio.SendGrid.Mail` | `tsg_mail_v3` |
| `Twilio.SendGrid` | the other forty-five, joined with the profile's `also` |

Every file is sent to `api.sendgrid.com`, and most also to `api.eu.sendgrid.com`. Sending mail has a namespace of its
own, so that a program that only sends mail builds little more than that.

## Corrections

The generator reads the descriptions with the corrections of `profile.json`. No description is changed.

| Correction | Source |
|---|---|
| `EmailLogsGetMessageByIdResponse.category` has no `examples` | the file states them as an object where the schema keyword takes a list |
| the `ids` of `DELETE /v3/marketing/integrations` are a comma-delimited list of strings | the parameter's own description; its schema `Id` states no type for its member |
| the parameters `teammate_name`, `domain_id`, `link_id`, `contact_id` and `integration_id` have the name of the neighbouring path at the same place (`username`, `id`) | the other paths of the same files |

A schema that two files give one name and two shapes has a name of its own for the later one (`renames`).
