# Functional Programming in Haskell

## Project Description
This project contains Haskell examples demonstrating functional programming concepts across two files: `ex.hs` and `ex1.hs`.


## Installation
Ensure you have GHC (Glasgow Haskell Compiler) installed:
```bash
# On Ubuntu/Debian
sudo apt-get install ghc

# On macOS with Homebrew
brew install ghc

# On Windows
# Download from https://www.haskell.org/platform/
```

## Usage

### Running the Programs

1. **Start GHCi**:
```bash
ghci
```

2. **Load and run ex.hs**:
```haskell
:l ex.hs
main1()
```

3. **Load and run ex1.hs**:
```haskell
:l ex1.hs
main2()
```

4. **Run both modules** (from ex1.hs):
```haskell
:l ex1.hs
main()
```

### Quick Commands
```haskell
-- Reload after changes
:r

-- Load specific file
:l ex.hs

-- Run main functions
main1()   -- from ex.hs
main2()   -- from ex1.hs
```