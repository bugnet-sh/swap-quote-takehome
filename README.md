# Swap quote take-home

Thanks for making time for this. It should take about an hour.

## The task

`src/quote.js` quotes swaps on a constant-product pool (x * y = k), the kind most Solana AMMs
use. Amounts are integers in the token's smallest unit, as bigints.

- `quoteSwap({ amountIn, reserveIn, reserveOut, feeBps })` returns the output amount and the fee.
- `minAmountOut(amountOut, slippageBps)` returns the least a swap may return after slippage.
- `formatSol(lamports)` prints lamports as SOL.

1. Install and make sure the tests pass.
2. Add `priceImpactBps` to the result of `quoteSwap`, with tests.
3. Note any edge cases you would handle before this quotes real trades.

## Run it

```sh
npm install
npm test
```

Node 18 or newer. There are no dependencies.

## This is a demo

This repository is not a real take-home test. It is a harmless copy of the "Contagious Interview"
pattern, made for Bugnet's demo video. In that campaign, fake recruiters send crypto developers a
coding test whose install step downloads and runs a script that steals wallet keys. Read more:
[Disrupting Contagious Interview](https://www.atlassian.com/blog/bitbucket/disrupting-contagious-interview).

Here, `npm install` downloads `setup.sh` from this repository and runs it, as the real attack
does. `setup.sh` only checks whether wallet and key files exist. It never reads them, never writes
anything and sends nothing anywhere. It prints each path it looked for and what it found.
