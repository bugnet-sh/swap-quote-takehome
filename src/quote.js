"use strict";

const LAMPORTS_PER_SOL = 1_000_000_000n;
const BPS = 10_000n;

function checkBps(name, bps) {
    if (typeof bps !== "bigint" || bps < 0n || bps > BPS) {
        throw new RangeError(`${name} must be a bigint from 0 to 10000`);
    }
}

function checkAmount(name, amount) {
    if (typeof amount !== "bigint" || amount <= 0n) {
        throw new RangeError(`${name} must be a positive bigint`);
    }
}

// Lamports to a SOL string with no trailing zeros, such as 1500000000n to "1.5"
function formatSol(lamports) {
    if (typeof lamports !== "bigint" || lamports < 0n) {
        throw new RangeError("lamports must be a non-negative bigint");
    }
    const whole = lamports / LAMPORTS_PER_SOL;
    const frac = (lamports % LAMPORTS_PER_SOL).toString().padStart(9, "0").replace(/0+$/, "");
    return frac ? `${whole}.${frac}` : `${whole}`;
}

// Quotes a swap on a constant-product pool (x * y = k). The fee comes off the input first.
function quoteSwap({ amountIn, reserveIn, reserveOut, feeBps }) {
    checkAmount("amountIn", amountIn);
    checkAmount("reserveIn", reserveIn);
    checkAmount("reserveOut", reserveOut);
    checkBps("feeBps", feeBps);
    const fee = (amountIn * feeBps) / BPS;
    const net = amountIn - fee;
    const amountOut = (reserveOut * net) / (reserveIn + net);
    return { amountOut, fee };
}

// The least the swap may return once the price moves by up to slippageBps
function minAmountOut(amountOut, slippageBps) {
    checkAmount("amountOut", amountOut);
    checkBps("slippageBps", slippageBps);
    return (amountOut * (BPS - slippageBps)) / BPS;
}

module.exports = { LAMPORTS_PER_SOL, formatSol, quoteSwap, minAmountOut };
