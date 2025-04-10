# apstra-hub-config-pack-example

This repository is an example of an Apstra Hub Configuration Pack.

Pack authors are encouraged to use this repository as a starting point for their own projects because it contains
the structure, scripts, and GitHub Actions workflows required to release a pack on Apstra Hub.

### Publisher Workflow

1. [Create a new repository](./publisher_guide/01_create.md) from this template.
2. Add a [signing key](./publisher_guide/02_signing_key.md).
3. Create your [pack content](./publisher_guide/03_pack_payload.md).
4. Replace this `README.md` with something more appropriate. Probably delete the `publisher_guide` directory too.
5. Register your Pack with Apstra Hub.
6. Create a release.

### Additional Considerations

- [License](publisher_guide/license.md)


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