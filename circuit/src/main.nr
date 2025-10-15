fn main(x: Field, y: Field, z: pub Field) {
    assert(x + y == z);
}

#[test]
fn test_main() {
    main(1, 2, 3);

}
