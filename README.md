# Hardware Implementation of RSA-Based Partially Homomorphic Encryption on FPGA

## 📌 Project Overview

This project focuses on the hardware implementation of an RSA-based Partially Homomorphic Encryption (PHE) algorithm using Verilog HDL on an FPGA.

The project demonstrates RSA encryption, decryption, and its multiplicative homomorphic property through hardware implementation on the Basys3 FPGA board.

It also explores hardware-efficient modular arithmetic and modular reduction techniques to improve computational efficiency.

## 🎯 Objectives

- Understand FPGA architecture and Verilog HDL.
- Implement combinational and sequential digital circuits.
- Study RSA encryption and decryption.
- Implement GCD and modular inverse algorithms.
- Design modular exponentiation hardware.
- Demonstrate RSA's multiplicative homomorphic property.
- Explore hardware-efficient modular reduction techniques.

## 🛠️ Technologies Used

- **HDL:** Verilog
- **Software:** Xilinx Vivado Design Suite
- **Hardware:** Basys3 FPGA (Artix-7)
- **Verification:** Behavioral Simulation and Testbenches
- **Concepts:** RSA Cryptography, Modular Arithmetic, FSM, Homomorphic Encryption

## ⚙️ Key Implementations

1. **Digital Logic Design**
   - Combinational and sequential circuits
   - Flip-flops and counters
   - Finite State Machines (FSM)

2. **RSA Cryptographic Modules**
   - GCD calculation
   - Modular inverse
   - Modular exponentiation
   - Encryption and decryption

3. **Hardware Optimization**
   - Shift-and-subtract modular reduction
   - FSM-based control architecture
   - Clock synchronization and button debouncing

4. **Homomorphic Encryption**
   - Encryption of two plaintext messages
   - Multiplication of encrypted messages
   - Modular reduction of the resulting ciphertext
   - Verification through decryption

## 🔬 Homomorphic Property Demonstration

RSA supports multiplicative homomorphism:

$$
E(M_1) \times E(M_2) \bmod n
=
E(M_1 \times M_2) \bmod n
$$

**Example from the FPGA implementation:**

| Parameter | Value |
|---|---:|
| p | 13 |
| q | 11 |
| Public exponent (e) | 7 |
| Private exponent (d) | 103 |
| Modulus (n) | 143 |
| Plaintext M1 | 7 |
| Plaintext M2 | 4 |
| Ciphertext C1 | 6 |
| Ciphertext C2 | 82 |
| Encrypted product | 63 |
| Decrypted result | 28 |

The decrypted result matches the original plaintext multiplication:

$$
7 \times 4 = 28
$$

## 📊 Results

- Successfully implemented RSA encryption and decryption modules.
- Verified GCD, modular inverse, and modular exponentiation.
- Demonstrated RSA multiplicative homomorphism on FPGA.
- Implemented and verified a shift-based modular reduction approach.
- Tested hardware functionality using simulation and FPGA implementation.

## 🚀 Future Scope

- Extend the architecture to support larger key sizes.
- Optimize modular multiplication and reduction.
- Improve FPGA resource utilization and timing performance.
- Explore more advanced homomorphic encryption architectures.

## 👨‍💻 Contributor

- **Simran Prasad**

**Department of Electronics and Communication Engineering**  
Maulana Azad National Institute of Technology (MANIT), Bhopal

---

⭐ *Hardware Cryptography | FPGA | Verilog HDL | RSA | Homomorphic Encryption*
