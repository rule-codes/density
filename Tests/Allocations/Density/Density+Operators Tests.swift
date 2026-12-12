#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Density
    import Testing

    extension Allocations {
        @Test
        func `A density times its extent makes no allocation`() {
            let volume = Space::Space.Volume<Space.Physical>.amount(2.0)
            let area = Space::Space.Area<Space.Physical>.amount(2.0)
            let length = Space.Physical.metres(2.0)
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) { Benchmark.consume(Density.amount(3.0) * volume) }
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) { Benchmark.consume(Density.Surface.amount(3.0) * area) }
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) { Benchmark.consume(Density.Linear.amount(3.0) * length) }
        }

        @Test
        func `A mass over an extent makes no allocation`() {
            let mass = Mass.kilograms(6.0)
            let volume = Space::Space.Volume<Space.Physical>.amount(2.0)
            let area = Space::Space.Area<Space.Physical>.amount(2.0)
            let length = Space.Physical.metres(2.0)
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) { Benchmark.consume(mass / volume) }
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) { Benchmark.consume(mass / area) }
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) { Benchmark.consume(mass / length) }
        }
    }
#endif
