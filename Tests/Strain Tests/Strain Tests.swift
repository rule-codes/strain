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
    }
}
