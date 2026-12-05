# Radiant apps for umbrelOS

An Umbrel Community App Store with two apps:

- **Radiant Core**: a full node of the Radiant blockchain (RXD) with a dashboard that shows synchronisation, a globe of the node's peers, the mempool, the latest blocks, the network hashrate and difficulty, the block reward and the next halving.
- **Radiant Solo Pool**: a solo mining pool on that node for SHA512/256d miners such as the IceRiver RX0. Each miner logs in with its own Radiant address, and a block it finds pays that address the whole reward.

## Installing

In umbrelOS, open the App Store, choose the menu at the top right, then **Community App Stores**, and add:

```
https://github.com/Radiant-Core/umbrel-app-store
```

Both apps then appear under the Radiant store.

The whole chain takes about 31 GB of disk space (December 2026) and grows with use, and the first sync takes a long time, longest on a Raspberry Pi. To use less space, set the node to prune old blocks on the dashboard's Settings tab.

## Radiant Core

| Service | Image | Source |
|---|---|---|
| `node` | `ghcr.io/radiant-core/radiant-core` | [Radiant-Core/radiant-core-docker](https://github.com/Radiant-Core/radiant-core-docker): `radiantd` built from a signed release tag |
| `web` | `ghcr.io/radiant-core/radiant-core-ui` | [Radiant-Core/radiant-core-ui](https://github.com/Radiant-Core/radiant-core-ui): the dashboard |

- P2P port 7333 is published for inbound peers. Forward it on your router to accept peers from outside your network.
- RPC (7332) and ZMQ (29000) stay on the Umbrel network. Other apps get the node's host, ports, user and password from `exports.sh` (`APP_RADIANT_NODE_HOST`, `APP_RADIANT_RPC_PORT`, `APP_RADIANT_ZMQ_PORT`, `APP_RADIANT_RPC_USER`, `APP_RADIANT_RPC_PASS`).
- Radiant Core answers RPC only for host names it knows, as a guard against DNS rebinding. The app lets in `APP_RADIANT_NODE_HOST`, so other apps must connect by that name or by address.
- Umbrel backups leave out blocks, chain state, indexes and `debug.log`.
- Your own `radiantd` settings go in `user.conf` in the app's data directory.

## Radiant Solo Pool

Install Radiant Core first and let it synchronise; the pool cannot hand out work before then.

| Service | Image | Source |
|---|---|---|
| `pool` | `ghcr.io/radiant-core/radiant-solo-pool` | [Radiant-Core/radiant-solo-pool-docker](https://github.com/Radiant-Core/radiant-solo-pool-docker): the stratum server and its page |

- Miners connect to port 54321 on your Umbrel, for example `stratum+tcp://umbrel.local:54321` with the username `RXD_ADDRESS.worker`.
- The pool talks only to the node: no price lookups, notifications or other outside connections.
- Blocks found and best shares are kept in the app's data directory.

## Updating an app

1. Publish the app's images for the new version with their publish workflows.
2. Put each tag and its multi-arch digest (`tag@sha256:...`) into the app's `docker-compose.yml`.
3. Raise `version` and set `releaseNotes` in the app's `umbrel-app.yml`.

## Licence

MIT, see [LICENSE](LICENSE).
