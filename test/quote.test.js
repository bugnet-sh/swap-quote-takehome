"use strict";

const test = require("node:test");
const assert = require("node:assert/strict");
const { formatSol, quoteSwap, minAmountOut } = require("../src/quote.js");

test("formatSol turns lamports into SOL", () => {
    assert.equal(formatSol(1_500_000_000n), "1.5");
    assert.equal(formatSol(1n), "0.000000001");
    assert.equal(formatSol(0n), "0");
    assert.equal(formatSol(42_000_000_000n), "42");
});

test("quoteSwap takes the fee in basis points from the input", () => {
    const { fee } = quoteSwap({
        amountIn: 1_000_000n,
        reserveIn: 1_000_000_000n,
        reserveOut: 1_000_000_000n,
        feeBps: 30n,
    });
    assert.equal(fee, 3_000n);
});

test("quoteSwap follows the constant-product curve", () => {
    const { amountOut } = quoteSwap({
        amountIn: 1_000_000n,
        reserveIn: 1_000_000_000n,
        reserveOut: 1_000_000_000n,
        feeBps: 0n,
    });
    assert.equal(amountOut, 999_000n);
});

test("minAmountOut applies slippage in basis points", () => {
    assert.equal(minAmountOut(999_000n, 50n), 994_005n);
    assert.equal(minAmountOut(999_000n, 0n), 999_000n);
});

test("bad input is refused", () => {
    const pool = { amountIn: 1n, reserveIn: 10n, reserveOut: 10n };
    assert.throws(() => quoteSwap({ ...pool, feeBps: 10_001n }), RangeError);
    assert.throws(() => quoteSwap({ ...pool, amountIn: 0n, feeBps: 30n }), RangeError);
    assert.throws(() => formatSol(-1n), RangeError);
});
