#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stiffness
    import Testing

    extension Allocations {
        @Test
        func `Tagged product of stiffness and length`() {
            let stiffness = Stiffness.amount(3.0)
            let length = Space.Physical.metres(2.0)
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) { Benchmark.consume(stiffness * length) }
        }

        @Test
        func `Tagged quotient of force and length`() {
            let force = Force.newtons(6.0)
            let length = Space.Physical.metres(2.0)
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) { Benchmark.consume(force / length) }
        }
    }
#endif
