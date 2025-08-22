# Reputation Oracle

## Project Description

The Reputation Oracle is a decentralized reputation scoring system built on the Stacks blockchain using Clarity smart contracts. This system enables users to rate each other based on their interactions and trustworthiness, creating a transparent and immutable reputation network. Users can submit ratings for others on a scale of 1-10, and the system automatically calculates comprehensive reputation metrics including average ratings, total interactions, and reputation levels.

The system prevents self-rating and maintains detailed records of all ratings while providing easy access to reputation data for decision-making in decentralized applications.

## Project Vision

Our vision is to create a foundational trust layer for the decentralized web by providing:

- **Transparent Reputation**: All reputation data is stored on-chain and publicly verifiable
- **Decentralized Trust**: No central authority controls reputation scores - they emerge from community consensus
- **Cross-Platform Integration**: Reputation scores that can be used across multiple dApps and platforms
- **Fraud Resistance**: Immutable ratings that cannot be manipulated or deleted
- **Community Governance**: A system where trust is built through actual interactions and peer validation

We envision this system becoming the backbone for trust-based interactions in DeFi, NFT marketplaces, peer-to-peer trading, and various other blockchain applications where reputation matters.

## Future Scope

### Phase 1 (Current Implementation)
- ✅ Basic rating submission (1-10 scale)
- ✅ Reputation score calculation and retrieval
- ✅ Self-rating prevention
- ✅ Reputation level categorization

### Phase 2 (Near-term Enhancements)
- **Weighted Ratings**: Ratings from users with higher reputation carry more weight
- **Time Decay**: Older ratings have less impact on current reputation scores
- **Category-based Ratings**: Different reputation scores for different interaction types (trading, lending, services)
- **Rating Justification**: Optional text comments with ratings for transparency

### Phase 3 (Medium-term Features)
- **Reputation Staking**: Users can stake tokens to boost their reputation credibility
- **Challenge System**: Ability to challenge unfair ratings with community arbitration
- **Cross-chain Integration**: Expand reputation tracking across multiple blockchains
- **API Integration**: RESTful APIs for easy integration with external applications

### Phase 4 (Long-term Vision)
- **AI-Powered Analytics**: Machine learning to detect fake ratings and manipulation
- **Governance Token**: Community governance for system parameters and upgrades
- **Reputation NFTs**: Unique NFTs representing achievement milestones and reputation levels
- **Enterprise Integration**: B2B reputation tracking for business relationships

### Potential Integrations
- **DeFi Protocols**: Credit scoring for lending platforms
- **Marketplace dApps**: Seller/buyer reputation for e-commerce
- **Social Networks**: Trust scores for social interactions
- **Gaming Platforms**: Player reputation and achievement tracking
- **Professional Networks**: Skill-based reputation for freelance and gig economy

### Deployment Instructions

1. **Prerequisites**
   - Clarinet CLI installed
   - Stacks wallet with STX for deployment

2. **Local Testing**
   ```bash
   clarinet check
   clarinet test
   ```

3. **Testnet Deployment**
   ```bash
   clarinet deploy --testnet
   ```

4. **Mainnet Deployment**
   ```bash
   clarinet deploy --mainnet
   ```

### Key Functions

#### `submit-rating`
Submit a rating (1-10) for another user
```clarity
(contract-call? .reputation-oracle submit-rating 'SP1ABC...XYZ u8)
```

#### `get-user-reputation`
Retrieve comprehensive reputation data for a user
```clarity
(contract-call? .reputation-oracle get-user-reputation 'SP1ABC...XYZ)
```

### Repository Structure
```
reputation-oracle/
├── contracts/
│   └── reputation-oracle.clar
├── tests/
│   └── reputation-oracle_test.ts
├── settings/
│   └── Devnet.toml
├── README.md
└── Clarinet.toml
```
## Contract Address

**Testnet**: `STRC71KX2KEPGDEADDGKZEH8JB7324AMRNCRWTV0.reputations` (To be deployed)

## Screenshots

<img width="1919" height="945" alt="image" src="https://github.com/user-attachments/assets/ada5c294-32e0-4d32-aa0d-dc5e81700a33" />


*Built with ❤️ on Stacks blockchain using Clarity smart contracts*
