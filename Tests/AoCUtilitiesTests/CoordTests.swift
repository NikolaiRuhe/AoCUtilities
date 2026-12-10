import Testing
import AoCUtilities

struct CoordTests {
    @Test func coordOperators() async throws {
        var sut = Coord(row: 42, col: 12)
        #expect(sut.row == 42)
        sut = -sut
        #expect(sut.row == -42)
    }

    @Test func coordRange() async throws {
        let sut = CoordRect(rowWidth: 3, colHeight: 2)
        let result = sut
            .map { String(describing: $0) }
            .joined(separator: ";")
        #expect(result == "0,0;0,1;0,2;1,0;1,1;1,2")
    }

    @Test func coordSubRange() async throws {
        let sut = CoordRect(rowWidth: 3, colHeight: 2)
            .dropFirst()
            .dropLast(2)
        let result = sut
            .map { String(describing: $0) }
            .joined(separator: ";")
        #expect(result == "0,1;0,2;1,0")
    }
}
