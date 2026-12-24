# Lumaframe add-ons

The official add-on catalog of [Lumaframe Server](https://github.com/klucon/lumaframe-server).

Lumaframe Server has this catalog built in – after installation, the add-ons are listed in
**Administration → Add-ons → Catalog**, and the server checks it daily for updates.

- Catalog: `https://klucon.github.io/lumaframe-addons/v1/catalog.json`
- Packages: `v1/extensions/<id>/<version>/`

Every package is signed. The server installs a package only when its signature, SHA-256 and descriptor match the
catalog entry, and the administrator confirms the permissions the add-on asks for (network domains, tools,
folders). Isolated add-ons run in the add-on runner, never inside the server process.

How add-ons work, how to write your own and how to publish your own catalog:
[docs.klucon.cz/lumaframe-server/develop](https://docs.klucon.cz/lumaframe-server/develop/).

Author: Ondřej Klučka · [klucon.cz](https://klucon.cz/)
