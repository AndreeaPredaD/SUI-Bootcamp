module 0x0::counter_tests {
    use 0x0::counter;

    #[test]
    fun test_checked_increment_value_from_tests_file() {
        let r = counter::checked_increment_value(5u64);
        assert!(r == 6u64, 1);
    }

    #[test]
    fun test_smoke_from_tests_file() {
        // simple sanity check from tests/ directory
        let x = 2u64;
        let y = 3u64;
        assert!(x + y == 5u64, 1);
    }

    #[test]
    fun test_would_overflow() {
        // max u64 should report would_overflow == true
        assert!(counter::would_overflow(18446744073709551615u64), 1);
        // zero should not overflow
        assert!(!counter::would_overflow(0u64), 1);
    }

    #[test]
    fun test_is_owner_u64() {
        // use numeric aliases for addresses in unit tests
        let a = 1u64;
        let b = 1u64;
        let c = 2u64;
        assert!(counter::is_owner_u64(a, b), 1);
        assert!(!counter::is_owner_u64(a, c), 1);
    }
}
// Placeholder test file removed — tests are implemented inside `sources/Counter.move`.

