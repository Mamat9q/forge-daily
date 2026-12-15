# Forge Daily

Daily check-in and streaks on the **LitVM LiteForge** testnet.

One check-in per wallet per UTC day. Come back tomorrow to grow your streak.
You only pay a small amount of testnet zkLTC for gas.

**Live app:** https://mamat9q.github.io/forge-daily/

## Contract

| Item | Value |
| --- | --- |
| Network | LitVM LiteForge (chain ID 4441) |
| Contract | [`0x73a6E5c41048E60d6753F7425d8239fDFda950Ac`](https://explorer.testnet.liteforge.zeeve.net/address/0x73a6E5c41048E60d6753F7425d8239fDFda950Ac) |
| Source | [`contracts/ForgeDaily.sol`](contracts/ForgeDaily.sol) |

The contract is intentionally small: no owner, no admin functions, and it
holds no funds. It only records check-in days, current/best streaks, and
totals per wallet.

### Interface

- `checkIn()` — check in for the current UTC day; reverts if already done today.
- `stats(address)` — streak, best streak, total check-ins, last day, checked-in-today flag.
- `totalUsers()` / `totalCheckIns()` — global counters.
- `currentDay()` — current UTC day number.

## Run locally

The site is a single static file. Open `index.html` in a browser, or serve it:

```bash
python3 -m http.server 8000
```

Then connect an EVM wallet. The app adds/switches to LitVM LiteForge
(chain 4441, RPC `https://rpc.testnet.liteforge.zeeve.net/`) automatically.
Need testnet gas? Use the [zkLTC faucet](https://faucet.testnet.liteforge.zeeve.net/).

## Links

- [LiteForge Testnet Hub](https://testnet.litvm.com)
- [Block explorer](https://explorer.testnet.liteforge.zeeve.net/)
- [LitVM documentation](https://docs.litvm.com/)
- [Telegram](https://t.me/litecoinvm) · [X](https://x.com/litecoinvm)

## Safety

Testnet only. zkLTC on LiteForge has no monetary value. Use a fresh test
wallet and never share your seed phrase or private key with anyone.

## License

MIT
