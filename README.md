# Custom Solana Address Generator

Generate custom Solana wallet addresses with your chosen starting or ending text. Built with Rust for high-performance generation and a clean web interface.

## 🔒 Security & Privacy

**This tool prioritizes your security:**
- ✅ **NO data storage** - Private keys are never saved to disk
- ✅ **NO server logging** - Addresses and private keys are never logged
- ✅ **NO external APIs** - Everything runs locally on your machine
- ✅ **NO mock/demo data** - All addresses are cryptographically generated
- ✅ **100% open source** - Audit the code yourself

**Security audit results:**
- No localStorage, sessionStorage, or cookies used
- No file writing or database connections
- Private keys exist only in memory and are immediately displayed
- Server logs contain only attempt counts, never sensitive data

## Features

- 🚀 **Fast Generation** - Multi-threaded Rust implementation
- 🎯 **Custom Patterns** - Choose any text for address prefix or suffix
- 🌐 **Web Interface** - User-friendly browser-based interface
- 🔐 **Fully Local** - Run everything on your own machine
- 📊 **Real-time Progress** - Live wallet counter during generation

## Installation

### Prerequisites

1. **Rust** (for building the generators)
```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```

2. **Python 3** (for the web server)
```bash
python3 --version  # Should be 3.7+
```

3. **Flask** (Python web framework)
```bash
pip install flask flask-cors
```

### Build the Project

1. Clone the repository:
```bash
git clone https://github.com/yourusername/custom-crypto-addresses.git
cd custom-crypto-addresses
```

2. Build the Rust generators:
```bash
cargo build --release
```

This creates optimized binaries in `target/release/`

## Usage

### Option 1: Web Interface (Recommended)

1. Start the web server:
```bash
python server.py
```

2. Open your browser and navigate to:
```
http://localhost:8080
```

3. Enter your desired custom text and click "Generate Custom Addresses"

4. **IMPORTANT:** Copy and save your private keys immediately! They are shown only once.

### Option 2: Command Line

Run the generator directly from terminal:

```bash
# Generate 5 addresses ending with "moon"
./target/release/solana-generator moon 5 suffix

# Generate 3 addresses starting with "sol"
./target/release/solana-generator sol 3 prefix
```

**Output format (JSON):**
```json
{
  "type": "found",
  "address": "7xKXtg2CW87d97TXJSDpbD5jBkheTqA83TZRuJosmoon",
  "private_key": "base58_private_key_here",
  "attempts": 1234567
}
```

## How It Works

1. **Cryptographic Generation**: Uses `solana-sdk` to generate real keypairs
2. **Pattern Matching**: Checks each generated address for your pattern
3. **Multi-threading**: Utilizes all CPU cores for parallel generation
4. **Streaming Updates**: Sends progress updates every 10,000 attempts
5. **Dual Generation**: Creates both prefix and suffix versions

### Performance

- **Short patterns (1-3 chars)**: Usually found in seconds
- **Medium patterns (4 chars)**: 10-30 seconds typical
- **Long patterns (5+ chars)**: Can take several minutes
- **Prefix vs Suffix**: Prefixes are generally harder to find

**Note:** Each additional character increases difficulty exponentially.

## Technical Details

### Architecture

```
┌─────────────┐     ┌─────────────┐     ┌──────────────┐
│   Browser   │────▶│ Flask Server│────▶│Rust Generator│
│  (UI/Display)│◀────│   (Router)  │◀────│  (Fast Gen)  │
└─────────────┘     └─────────────┘     └──────────────┘
     SSE Stream         Subprocess          JSON Output
```

### File Structure

```
custom-crypto-addresses/
├── src/
│   ├── solana_generator.rs   # Main generator (no file I/O)
│   ├── ethereum_generator.rs  # Ethereum version (unused)
│   ├── main.rs               # Old CLI version (not used by web)
│   └── ethereum.rs           # Old CLI version (not used by web)
├── web/
│   └── index.html            # Web interface
├── server.py                 # Flask web server
├── Cargo.toml               # Rust dependencies
└── README.md                # This file
```

### Dependencies

**Rust:**
- `solana-sdk` - Solana keypair generation
- `bs58` - Base58 encoding
- `serde_json` - JSON output
- `rand` - Random number generation

**Python:**
- `flask` - Web framework
- `flask-cors` - CORS support

## Troubleshooting

### Port Already in Use
If port 8080 is busy:
```bash
# Check what's using port 8080
lsof -i :8080

# Use a different port
python server.py  # Then modify the port in server.py
```

### Slow Generation
- Shorter patterns are exponentially easier to find
- Suffix patterns are typically faster than prefix
- Close other CPU-intensive applications
- Build with `--release` flag for optimized performance

### Browser Not Updating
- Hard refresh the page (Cmd+Shift+R or Ctrl+Shift+F5)
- Check browser console for errors (F12)
- Ensure JavaScript is enabled

## Security Considerations

1. **Save Private Keys Immediately** - They're shown only once
2. **Never Share Private Keys** - Anyone with the key owns the wallet
3. **Run Locally** - Don't use hosted versions for real wallets
4. **Verify Source Code** - Audit before generating valuable wallets
5. **Test First** - Try with test patterns before important addresses

## Contributing

Contributions are welcome! Please ensure:
- No data persistence mechanisms
- No external API calls
- Clear security warnings for users
- Maintain the "no storage" principle

## License

MIT License - See LICENSE file for details

## Disclaimer

This tool generates real cryptocurrency wallets. The authors are not responsible for:
- Lost private keys
- Stolen funds due to key exposure
- Any financial losses

**USE AT YOUR OWN RISK. ALWAYS SAVE YOUR PRIVATE KEYS SECURELY.**