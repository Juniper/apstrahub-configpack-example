# config-pack-example

This repository contains an authoring guide and example of publishing a configuration "pack" for Apstra Cloud Services.

### Publisher Workflow
- Collect pack location on Github from user, e.g. chrismarget-j/webhook-experiment
- Collect signing key from user: -----BEGIN PGP PUBLIC KEY BLOCK-----...
- Please [click here](https://github.com/chrismarget-j/webhook-experiment/settings/hooks/new) to configure a webhook for your repository using the following values:
  - Payload URL: `https://webhook.apstrahub.juniper.net/chrismarget-j/webhook-experiment`
  - Content-Type: `application/json`
  - Secret: `adlkjadkl;aja;ldskj`
- The webhook will be delivered immediately. Verify it:
  - check originating IP against [github meta api](https://docs.github.com/en/rest/meta/meta?apiVersion=2022-11-28):
    ```shell
    curl -L \
    -H "Accept: application/vnd.github+json" \
    -H "X-GitHub-Api-Version: 2022-11-28" \
    https://api.github.com/meta | jq .hooks
    ```
  - check signature for correct secret
- // todo: how do we know the incoming webhook isn't fake? - validate via https://docs.github.com/en/rest/meta?apiVersion=2022-11-28
- ACS/Hub validates incoming webhook with secret

# Test of markdown embedding

<!--include:../docs/README.md-->

# Some other topic