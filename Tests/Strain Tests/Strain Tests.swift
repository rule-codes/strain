import Quantity_Test_Support
import Strain
import Testing

enum `Strain Tests` {}

extension `Strain Tests` {
    @Suite struct `Strain is a kind of quantity in one (a pure number)` {
        @Test func `Its dimension is one`() {
            #expect(Strain.dimension == Quantity.Dimension())
        }

        @Test func `An amount given in one (a pure number) keeps its scalar`() {
            #expect(Strain.amount(2.5).underlying == 2.5)
        }

        @Test func `An amount is laid out exactly as its scalar`() {
            #expect(MemoryLayout<Strain.Value<Double>>.size == MemoryLayout<Double>.size)
            #expect(MemoryLayout<Strain.Value<Double>>.stride == MemoryLayout<Double>.stride)
            #expect(MemoryLayout<Strain.Value<Double>>.alignment == MemoryLayout<Double>.alignment)
        }

        @Test func `Amounts add, scale and compare as quantity gives every kind`() {
            #expect(Quantity.Laws.addition(Strain.self, 2.5, -1.25))
            #expect(Quantity.Laws.scaling(Strain.self, 2.5, by: 4.0))
            #expect(Quantity.Laws.addition(Strain.Ratio.self, 0.3, 0.2))
            #expect(Quantity.Laws.scaling(Strain.Ratio.self, 0.3, by: -2.0))
            #expect(Strain.amount(1.0) < Strain.amount(2.0))
        }

        @Test func `Amounts never mix with another kind, even one of the same dimension`() {
            #expect(Strain.Ratio.dimension == Strain.dimension)
            #expect(ObjectIdentifier(Strain.Value<Double>.self) != ObjectIdentifier(Strain.Ratio.Value<Double>.self))
        }
    }
}
