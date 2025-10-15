# Noir

**main.nr**

```rust
fn main(x: Field, y: Field, z: pub Field) {
    assert(x + y == z);
}

#[test]
fn test_main() {
    main(1, 2, 3);

}
```

**기본 설정**

```rust
nargo check
```

nargo check할 시 프로젝트를 분석하며 Prover.toml 파일이 생겨 입력값을 받게 된다.

```rust
x = "1"
y = "2"
z = "3"
```

입력값을 넣을 수 있다.

```rust
nargo execute
```

컴파일하여 중간표현인 ACIR인 json 파일을 생성하며 동시에 witness인 witness.gz가 target 디렉터리 밑에 생긴다.

nargo compile을 통해 ACIR인 json 파일만 도출 가능하다.

**검증 키 생성**

```rust
bb write_vk -b ./target/test.json -o ./target --oracle_hash keccak 
```

**verify contract 생성**

```rust
forge create --rpc-url wss://sepolia.drpc.org --private-key {$pk} circuit/target/verifier.sol:HonkVerifier --optimize --optimizer-runs 20 --broadcast
```

**proof 생성**

```rust
bb prove -b ./target/circuit.json -w ./target/circuit.gz -o ./target --oracle_hash keccak
```

**환경 변수 저장**

```rust
PROOF_HEX="0x$(xxd -p -c 10000 target/proof | tr -d '\n')"
PUBLIC_INPUTS_HEX="0x$(xxd -p -c 10000 target/public_inputs | tr -d '\n')"
CONTRACT_ADDRESS="0x1Bafaf40053BB3EE0f24Bb578546D8fE12E7c20A"
```

**확인**

```rust
cast call "$CONTRACT_ADDRESS" \                      
  "verify(bytes,bytes32[])" \
  "$PROOF_HEX" \
  "[$PUBLIC_INPUTS_HEX]" \
  --rpc-url "$RPC_SEPOLIA"
```