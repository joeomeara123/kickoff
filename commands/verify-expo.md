# Verify Expo App Visually

**CRITICAL**: Do NOT say "done" until this verification passes.

## Automatic Verification Flow

### Step 1: Ensure Expo Web is Running
```bash
curl -s -o /dev/null -w "%{http_code}" http://localhost:8081 | grep -q "200" && echo "✅ Expo running" || echo "❌ Start Expo: npx expo start --web"
```

If not running, tell user to start it in another terminal.

### Step 2: Take Screenshot with Puppeteer MCP
Use the Puppeteer MCP tools:
1. `puppeteer_navigate` to http://localhost:8081
2. `puppeteer_screenshot` to capture the current state
3. The screenshot will be returned as base64 - analyze it

### Step 3: Analyze What You See
Check:
- [ ] Does the UI match what was requested?
- [ ] Is the layout correct?
- [ ] Are colors/styles correct?
- [ ] Any obvious visual bugs?
- [ ] Text readable and correct?

### Step 4: If Issues Found
1. List SPECIFIC problems you see in the screenshot
2. Make fixes to the code
3. Wait for hot reload (2-3 seconds)
4. Take another screenshot
5. Repeat until correct

### Step 5: Final Confirmation
Only after screenshot looks correct:
"✅ Verified visually - the [component/feature] is working correctly. Screenshot shows [describe what you see]."

## Fallback: Manual Verification
If Puppeteer unavailable, ask user:
"Please check http://localhost:8081 and confirm:
1. [Specific thing to check]
2. [Another thing]

Reply with what you see or any issues."

## NEVER skip verification for UI changes!
