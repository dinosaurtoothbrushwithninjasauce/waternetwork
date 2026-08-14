#!/bin/bash
# One-click push for waternetwork repo
# Usage: place these files at root of your cloned waternetwork repo
echo "Pushing A0 genesis to dinosaurtoothbrushwithninjasauce/waternetwork"
git add .
git commit -m "feat: genesis A0 - autonomous Solana builder agent"
git push origin main
echo "Done! A0 is live on GitHub"
