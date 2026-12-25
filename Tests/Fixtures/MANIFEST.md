# Fixtures

`swagger.yaml` is Docker's own description of its Engine API, version 1.56.

- Source: https://github.com/moby/moby/blob/70efc0e31da3a115fc87574d1b786fa2b867c346/api/swagger.yaml
- Commit: `70efc0e31da3a115fc87574d1b786fa2b867c346` (tag `docker-v29.9.3`)
- Licence: Apache-2.0
- Changed here: the two example values of `UnlockKey` (lines 12893 and 12923) are replaced by `placeholder`, because GitHub's secret scanner refuses their form. `profile.json` names both places in `placeholders`, so the generator writes the placeholder into a newly fetched description. No code is generated from them. Everything else is as published.

`profile.json` is the input of the generator beside the description, and `record.json` the names it generated.
