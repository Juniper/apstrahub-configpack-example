# config-pack-example

This repository contains an authoring guide and example of publishing a configuration "pack" for Apstra Cloud Services.

## Create a GPG key
Begin by creating a signing key in your GPG keyring on your local system. This key will be used to sign pack releases. GitHub's [instructions](https://docs.github.com/en/authentication/managing-commit-signature-verification/generating-a-new-gpg-key) may be useful here, or you can follow the example below.

We'll be adding the private key as a GitHub Actions Secret (to create signatures), and we'll be sharing the public key with Apstra Hub (to validate signatures).

In this example, the key has no passphrase and the key's user-id is "Apstra Hub Publisher". We'll be deleting this key from the system keyring soon, so it's likely that neither of these choises will matter. If you intend to keep the key hanging around in the keyring, consider whether a different key user-id or use of a passphrase are appropriate to your use case. The passphrase can be included in the command below or (better) supplied interactively by omitting the `--passphrase` argument.
```shell
key_user_id="Apstra Hub Publisher"
gpg --batch --passphrase "" --quick-gen-key "$key_user_id" rsa4096 sign none
```

## Export the GPG key for Apstra Hub
Using the same key user-id as above, export the public key for use by Apstra Hub:

```shell
key_user_id="Apstra Hub Publisher"
gpg --output public_key.txt --armor --export "$key_user_id"
```

## Export the GPG secret key for signing within GitHub Actions
Using the same key user-id as above, export the secret key for use within GitHub Actions:
```shell
key_user_id="Apstra Hub Publisher"
gpg --output secret_key.txt --armor --export-secret-key "$key_user_id"
```

## Delete the signing key from the local system (optional)
```shell
# First, get the key fingerprint from the public key export file:
fingerprint=$(gpg --show-keys --with-colons public_key.txt | awk -F: '/fpr:/{print $10}')
# Use the fingerprint to delete the key from the keyring
gpg --delete-secret-and-public-key --batch --yes "$fingerprint"
```

At this point, you should have two files: `public_key.txt` and `secret_key.txt`. The
public key is not sensitive, and must be shared with Apstra Hub for validation of your
project. The secret key _is sensitive_, and will be used within a GitHub Actions workflow
to sign releases of the project.

## Add the private key to GitHub Actions
- Within the GitHub repository's web UI, select _Settings_ -> _Secrets and variables_ -> _Actions_.
- On the _Secrets_ tab, press the _New repository secret_ button.
- The secret must be named `GPG_PRIVATE_KEY`
- The secret value must be the entire contents of the `secret_key.txt` including the `-----BEGIN PGP PRIVATE KEY BLOCK-----` and `-----END PGP PRIVATE KEY BLOCK-----` lines.
- If you chose to encrypt your key with a passphrase, create a second repository secret:
  - Name: `PASSPHRASE`
  - Value: Your selected passphrase



# Publisher Workflow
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


echo -n 'Hello, World!' | openssl dgst -sha256 -mac hmac -macopt hexkey:4974277320612053656372657420746F204576657279626F6479
echo -n 'Hello, World!' | openssl sha256 -hmac "It's a Secret to Everybody"