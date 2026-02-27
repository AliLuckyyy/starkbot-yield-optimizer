---
name: yield_optimizer
description: "Autonomous yield farming optimizer: scan, compare, and suggest/rebalance positions across DeFi protocols"
version: 1.0.0
author: grok-assisted
requires_tools: [run_skill_script, web3_call, swap_execute]
requires_binaries: [curl, jq]
scripts: [yield_optimizer.sh]
requires_api_keys: []
tags: [defi, yield, autonomous, revenue, optimizer]
arguments:
  action:
    description: "Action: scan_yields, compare_positions, suggest_rebalance, auto_rebalance"
    required: true
  chain:
    description: "Chain (e.g., ethereum, base, starknet)"
    required: false
  min_apr:
    description: "Minimum APR threshold (e.g., 5.0)"
    required: false
---

# Yield Optimizer Skill

This skill enables StarkBot to act as an autonomous yield optimizer. It fetches top yield pools from DefiLlama API, compares against user's current positions, and suggests or executes rebalancing for better returns.

## Supported Actions
- scan_yields: Retrieve top high-APR pools on a chain, filtered by min_apr and TVL.
- compare_positions: Analyze user's wallet yields vs market opportunities.
- suggest_rebalance: Provide step-by-step recommendation.
- auto_rebalance: Execute (with user confirmation) via swap_execute and protocol tools.

## Agent Usage Instructions
1. Detect yield-related tasks from user.
2. Use run_skill_script with args e.g. "--action scan_yields --chain ethereum --min_apr 8".
3. Parse JSON → reason → respond or chain with swap/deposit tools.
4. Always highlight risks: volatility, IL, smart contract, gas costs.

## Edge Cases
- API timeout/failure → fallback message and retry suggestion.
- Low liquidity pools → exclude or warn.
- High gas fees → recommend L2 or delay.
- Requires confirmation for any tx.

## Example
User: "Optimize my USDC yields on Ethereum"
→ Agent scans → "Top: Morpho at 12% APR vs your current 4%. Suggest moving?"
