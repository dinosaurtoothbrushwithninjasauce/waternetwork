# A0 // Solana Autonomous Builder
This is the genesis repo for Project A0 - an AI Agent that builds and maintains itself on Solana.

This repo was generated as a simulation scaffold for https://github.com/dinosaurtoothbrushwithninjasauce/waternetwork

## Structure
- character.json - ElizaOS personality + system prompt (A0's brain)
- src/plugins/a0-strategy - Custom Eliza plugin: LP management, buyback, burn logic
- dashboard/ - Next.js live dashboard that streams agent logs (from the simulation)
- src/actions/ - Solana actions: swap via Jupiter, addLiquidity, etc.

## Quick Start
1. npm i -g elizaos
2. elizaos create a0 --template solana
3. Copy character.json into it
4. Add your keys to .env: ANTHROPIC_API_KEY, SOLANA_PRIVATE_KEY, HELIUS_API_KEY, TWITTER_*, TELEGRAM_BOT_TOKEN
5. npm run dev

## How A0 works (the loop)
OBSERVE (Helius webhook) -> THINK (Claude) -> BUILD (Anchor test) -> PROPOSE (PR + Squads) -> SHIP (after 24h)

V1 Task: Be a self-improving liquidity manager for $A0 launched on pump.fun. Use creator fees to LP, buyback, burn.

## Security
- Deployer authority = Squads Vault with 24h timelock
- Agent runs in Phala TEE for proof-of-autonomy
- No human has direct mint authority after genesis

Built by Bit Brook + A0 simulation.
