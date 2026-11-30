# noqeri-cli

The Noqeri library package supplies portable argument helpers. The SDK's native
`noqeri pkg` commands are the canonical Nodules client; the host integration
in `host/` remains a compatibility adapter and uses the same Nodule (`.ndl`)
format.

## Commands

Set `NOQERI_NODULES_URL` to the Nodules API. `NOQERI_REGISTRY_API_URL` remains
an accepted compatibility alias.

- noqeri search json
- noqeri add noqeri/json
- noqeri install
- noqeri publish --nodules-url URL --token TOKEN --archive package.ndl --namespace noqeri --name json --version 0.1.5.2 --entry src/json.noqeri

Publishing sends the canonical `.ndl` bytes to the Nodules `/v1/publish` endpoint. The server may persist metadata in Supabase and archives in object storage/CDN; the CLI never stores bearer tokens.

For package authors using the native SDK:

```sh
noqeri pkg pack ./my-library target/my-library-0.1.0.ndl
NOQERI_PRIVATE_REGISTRY_URL=https://registry-private.example \
NOQERI_REGISTRY_TOKEN=nq_... \
noqeri pkg publish ./my-library target/my-library-0.1.0.ndl
```

Framework packages use the same `.nqon` project manifest and `.ndl` archive
contract. For example, from the Tern repository:

```sh
noqeri check src/tern.noqeri
noqeri pkg pack . target/noqeri-tern-0.1.0.ndl
noqeri pkg publish . target/noqeri-tern-0.1.0.ndl
```

The Noqeri-UI repository follows the identical flow for
`noqeri/components@0.3.0`. The package contains Noqeri source, design-token
CSS and native tests; it does not install a Node.js or JavaScript runtime.
