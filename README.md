# Decentralized Disaster Relief and Humanitarian Aid Distribution System

A blockchain-based system for transparent, efficient, and fraud-resistant disaster relief operations built on the Stacks blockchain using Clarity smart contracts.

## Overview

This system provides a complete solution for managing disaster relief operations through five interconnected smart contracts that ensure transparency, accountability, and efficient distribution of aid.

## System Architecture

### Core Contracts

1. **Donation Tracking Contract** (`donation-tracker.clar`)
    - Records all monetary and in-kind donations
    - Tracks donation sources and amounts
    - Manages donation allocation and distribution
    - Provides transparent donation history

2. **Needs Assessment Contract** (`needs-assessment.clar`)
    - Evaluates disaster-affected community needs
    - Prioritizes aid distribution based on urgency
    - Manages assessment data and updates
    - Calculates resource requirements

3. **Beneficiary Verification Contract** (`beneficiary-verification.clar`)
    - Verifies legitimate aid recipients
    - Prevents fraud and duplicate claims
    - Manages beneficiary registration and status
    - Tracks aid received per beneficiary

4. **Supply Chain Management Contract** (`supply-chain.clar`)
    - Tracks relief supplies from donors to beneficiaries
    - Manages inventory and logistics
    - Records supply movement and delivery
    - Ensures supply chain transparency

5. **Impact Measurement Contract** (`impact-measurement.clar`)
    - Assesses aid program effectiveness
    - Tracks key performance indicators
    - Identifies improvement areas
    - Generates impact reports

## Key Features

- **Transparency**: All transactions and distributions are recorded on-chain
- **Fraud Prevention**: Multi-layer verification system prevents duplicate claims
- **Efficient Distribution**: Automated prioritization based on needs assessment
- **Real-time Tracking**: Complete supply chain visibility
- **Impact Analysis**: Data-driven program evaluation and optimization

## Contract Interactions

The contracts work together to create a comprehensive aid distribution ecosystem:

1. Donations are recorded and tracked
2. Community needs are assessed and prioritized
3. Beneficiaries are verified and registered
4. Supplies are tracked through the distribution chain
5. Impact is measured and analyzed for continuous improvement

## Getting Started

### Prerequisites

- Clarinet CLI installed
- Node.js and npm
- Stacks wallet for testing

### Installation

1. Clone the repository
2. Install dependencies: \`npm install\`
3. Run tests: \`npm test\`
4. Deploy contracts: \`clarinet deploy\`

### Testing

The system includes comprehensive tests using Vitest:

\`\`\`bash
npm test
\`\`\`

## Usage Examples

### Recording a Donation

\`\`\`clarity
(contract-call? .donation-tracker record-donation u1000000 "Emergency Food Supplies")
\`\`\`

### Registering a Beneficiary

\`\`\`clarity
(contract-call? .beneficiary-verification register-beneficiary 'SP1234... "John Doe" "Flood victim")
\`\`\`

### Assessing Community Needs

\`\`\`clarity
(contract-call? .needs-assessment create-assessment "Hurricane Maria Relief" u5 u1000 u500)
\`\`\`

## Security Considerations

- All contracts include proper access controls
- Input validation prevents malicious data
- Emergency pause functionality for critical situations
- Multi-signature requirements for large distributions

## Contributing

Please read our contribution guidelines and submit pull requests for any improvements.

## License

This project is licensed under the MIT License.
