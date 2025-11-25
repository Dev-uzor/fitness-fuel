# Fitness Fuel 💪⚡

A decentralized tip jar smart contract built on the Stacks blockchain for fitness coaches and workout content creators.

## Overview

Fitness Fuel enables fitness enthusiasts to directly support their favorite coaches and content creators with STX tokens. The contract facilitates peer-to-peer tipping without intermediaries, ensuring creators receive 100% of the support from their community.

## Features

- ✅ **Zero Platform Fees** - Direct coach-to-supporter transfers
- ✅ **Transparent Statistics** - Track all tips and support history
- ✅ **Simple Registration** - Easy onboarding for coaches
- ✅ **Profile Management** - Activate/deactivate receiving tips
- ✅ **Supporter Recognition** - Track individual supporter contributions

## Smart Contract Functions

### Public Functions

#### `register-as-coach`
Allows a fitness coach to register on the platform to receive tips.

```clarity
(contract-call? .fitness-fuel register-as-coach)
```

**Returns:** `(ok true)`

---

#### `tip-coach`
Send STX tips to a registered fitness coach.

```clarity
(contract-call? .fitness-fuel tip-coach <coach-principal> <amount-in-microstacks>)
```

**Parameters:**
- `coach` (principal) - The coach's wallet address
- `amount` (uint) - Tip amount in microSTX (1 STX = 1,000,000 microSTX)

**Returns:** `(ok amount)` on success

**Example:**
```clarity
;; Tip 5 STX to a coach
(contract-call? .fitness-fuel tip-coach 'SP2J6ZY48GV1EZ5V2V5RB9MP66SW86PYKKNRV9EJ7 u5000000)
```

---

#### `deactivate-coach`
Temporarily stop receiving tips (coaches only).

```clarity
(contract-call? .fitness-fuel deactivate-coach)
```

**Returns:** `(ok true)`

---

#### `reactivate-coach`
Resume receiving tips after deactivation (coaches only).

```clarity
(contract-call? .fitness-fuel reactivate-coach)
```

**Returns:** `(ok true)`

---

### Read-Only Functions

#### `get-coach-info`
Retrieve statistics for a specific coach.

```clarity
(contract-call? .fitness-fuel get-coach-info <coach-principal>)
```

**Returns:**
```clarity
{
  total-tips: uint,    ;; Total STX received (in microSTX)
  tip-count: uint,     ;; Number of tips received
  active: bool         ;; Whether coach is accepting tips
}
```

---

#### `get-supporter-info`
View a supporter's tipping history with a specific coach.

```clarity
(contract-call? .fitness-fuel get-supporter-info <supporter-principal> <coach-principal>)
```

**Returns:**
```clarity
{
  total-tipped: uint,  ;; Total STX tipped (in microSTX)
  tip-count: uint      ;; Number of times tipped
}
```

---

#### `get-contract-owner`
Returns the contract deployer's principal.

```clarity
(contract-call? .fitness-fuel get-contract-owner)
```

## Error Codes

| Code | Constant | Description |
|------|----------|-------------|
| u100 | ERR-INVALID-AMOUNT | Tip amount must be greater than 0 |
| u101 | ERR-INVALID-COACH | Coach not registered or inactive |
| u102 | ERR-TRANSFER-FAILED | STX transfer failed |

## Usage Examples

### For Coaches

**1. Register as a Coach**
```clarity
(contract-call? .fitness-fuel register-as-coach)
```

**2. Check Your Stats**
```clarity
(contract-call? .fitness-fuel get-coach-info tx-sender)
```

**3. Temporarily Pause Tips**
```clarity
(contract-call? .fitness-fuel deactivate-coach)
```

### For Supporters

**1. Tip Your Favorite Coach 10 STX**
```clarity
(contract-call? .fitness-fuel tip-coach 'SP2J6ZY48GV1EZ5V2V5RB9MP66SW86PYKKNRV9EJ7 u10000000)
```

**2. Check Your Support History**
```clarity
(contract-call? .fitness-fuel get-supporter-info tx-sender 'SP2J6ZY48GV1EZ5V2V5RB9MP66SW86PYKKNRV9EJ7)
```

## Deployment

### Prerequisites
- [Clarinet](https://github.com/hirosystems/clarinet) installed
- Stacks wallet with STX for deployment

### Steps

1. **Initialize Clarinet Project**
```bash
clarinet new fitness-fuel-project
cd fitness-fuel-project
```

2. **Add Contract**
```bash
# Copy the contract code to contracts/fitness-fuel.clar
```

3. **Test Locally**
```bash
clarinet console
```

4. **Deploy to Testnet**
```bash
clarinet deploy --testnet
```

5. **Deploy to Mainnet**
```bash
clarinet deploy --mainnet
```

## Testing

Run unit tests with Clarinet:

```bash
clarinet test
```

## Security Considerations

- ✅ Direct transfers eliminate custody risks
- ✅ Amount validation prevents zero-value transactions
- ✅ Coach verification ensures tips go to registered users
- ✅ No admin functions that could compromise funds
- ✅ Immutable core logic after deployment

## Use Cases

- 💪 Personal trainers receiving client appreciation
- 🎥 Fitness YouTubers/content creators
- 📱 Instagram fitness influencers
- 🏋️ Gym coaches and instructors
- 🧘 Yoga and wellness instructors
- 🏃 Running coaches and mentors

## Roadmap

- [ ] Multi-token support (SIP-010 fungible tokens)
- [ ] Recurring subscription tips
- [ ] Coach verification badges
- [ ] Supporter leaderboards
- [ ] Integration with fitness apps

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## Support

For questions or support, please open an issue on GitHub or reach out to the community.

---

Built with ❤️ for the fitness community on Stacks blockchain