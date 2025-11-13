# EDR/EPP Detection Test Framework

## Overview
A comprehensive testing framework designed to evaluate EDR/EPP (Endpoint Detection and Response / Endpoint Protection Platform) products' detection capabilities against various shellcode loading and evasion techniques.

## Features
- **Direct Syscall Implementation**: Bypass user-mode hooks using raw system calls
- **Memory Operations**: Direct allocation of executable memory regions
- **Payload Obfuscation**: XOR-encrypted shellcode payload with custom key
- **Thread Injection**: Create remote threads within current process
- **Multiple Techniques**: Various methods to test EDR detection capabilities
- **Cross-Platform Build**: Support for both Visual Studio and GCC toolchains

## Technical Architecture

### Core Components
- **main.cpp**: Primary implementation using Windows API (triggers user-mode hooks)
- **main_fixed.cpp**: Enhanced version with proper NTAPI structures and error handling
- **syscalls.asm**: Raw system call implementations for direct kernel access
- **build scripts**: Automated compilation for different toolchains

### Detection Methods Tested
1. **Direct Syscall Execution** - Bypassing user-mode API hooks
2. **Memory Allocation** - Executable memory region creation
3. **Thread Creation** - Remote thread injection techniques
4. **Process Manipulation** - Direct process memory operations
5. **Payload Obfuscation** - Encrypted shellcode execution

## Build Instructions

### Prerequisites
- Visual Studio 2022 with C++ development tools
- Windows 10/11 SDK
- NASM (Netwide Assembler) for assembly compilation
- MinGW-w64 or Cygwin for alternative toolchain

### Using Visual Studio (Recommended)
```bash
build_simple.bat
```

### Using NASM + GCC (Alternative Toolchain)
```bash
build.bat
```

### PowerShell Build Script
```powershell
.\compile.ps1
```

## Usage

### Basic Execution
```bash
# Compile and run the test
build_simple.bat
working_test.exe
```

### Expected Behavior
- Successful execution launches Calculator application (calc.exe)
- EDR/EPP products should detect and log memory operations
- Thread creation and memory allocation should trigger security alerts
- Blocking behavior indicates effective endpoint protection

### Testing Methodology
1. Execute the test program in controlled environment
2. Monitor EDR/EPP detection logs and alerts
3. Analyze triggered security events and blocking behavior
4. Evaluate detection effectiveness across different techniques

## Shellcode Details

### Encryption
- **Algorithm**: XOR encryption
- **Key**: 0xAA (170 decimal)
- **Purpose**: Basic obfuscation to evade signature-based detection

### Payload Functionality
- Position-independent shellcode
- Spawns Calculator application (calc.exe)
- Clean exit after execution

## Legal and Ethical Use

### Intended Purposes
- Security research and product evaluation
- EDR/EPP capability testing and benchmarking
- Authorized red team exercises and penetration testing
- Defensive security training and education
- Product development and quality assurance

### Restrictions
- **For authorized testing only**
- **Not for malicious purposes**
- **Comply with local laws and regulations**
- **Use in controlled environments only**

## Technical Specifications

### Supported Platforms
- Windows 10 x64
- Windows 11 x64
- Windows Server 2016/2019/2022

### System Requirements
- x64 architecture required
- Administrator privileges recommended
- 4GB RAM minimum
- 500MB disk space

### Dependencies
- Windows API libraries
- C++ Standard Library
- NASM for assembly compilation

## Development

### Code Structure
```
project/
├── main.cpp              # Primary implementation
├── main_fixed.cpp        # Enhanced version
├── main_improved.cpp     # Optimized implementation
├── syscalls.asm          # Raw system calls
├── build.bat             # GCC build script
├── build_simple.bat      # Visual Studio build
├── build_vs.bat         # Alternative VS build
├── compile.ps1          # PowerShell build
└── README.md            # Documentation
```

### Building from Source
1. Install required development tools
2. Clone the repository
3. Run appropriate build script
4. Test the compiled executable

## Contributing

### Guidelines
- Follow C++ best practices
- Maintain cross-platform compatibility
- Include comprehensive documentation
- Test on multiple Windows versions
- Ensure ethical usage compliance

### Reporting Issues
- Create detailed bug reports
- Include environment information
- Provide reproduction steps
- Suggest potential fixes

## License

This project is intended for educational and research purposes. Users are responsible for ensuring compliance with local laws and regulations regarding security testing tools.

## Disclaimer

This tool is provided for educational and research purposes only. The authors are not responsible for any misuse or damage caused by this software. Always obtain proper authorization before conducting security testing.

## Support

For questions about legitimate usage or technical support:
- Review the documentation
- Check existing issues
- Contact for authorized usage inquiries

---

*Last Updated: 2025-11-13*
*Version: 1.0.0*