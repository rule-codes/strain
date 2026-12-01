import Strain
import Testing

enum `Strain.Ratio Tests` {}

extension `Strain.Ratio Tests` {
    @Suite struct `Strain.Ratio is a kind of quantity in one (a pure number)` {
        @Test func `Its dimension is one`() {
            #expect(Strain.Ratio.dimension == Quantity.Dimension())
        }

        @Test func `An amount given in one (a pure number) keeps its scalar`() {
            #expect(Strain.Ratio.amount(0.3).underlying == 0.3)
        }
    }
}
