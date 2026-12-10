import Testing
import AoCUtilities

struct GridTests {
    @Test func transposedArray() async throws {
        let sut    = [[1, 2, 3], [4, 5, 6]]
        let expect = [[1, 4], [2, 5], [3, 6]]
        #expect(sut.transposed == expect)
    }

    @Test func transposed() async throws {
        let input = """
            XXX
            ABC
            """
        let expect = """
            XA
            XB
            XC
            """
        #expect(input.characterGrid.transposed.string == expect)
    }

    @Test func verticallyFlipped() async throws {
        let input = """
            XXX
            ABC
            """
        let expect = """
            ABC
            XXX
            """
        #expect(input.characterGrid.verticallyFlipped.string == expect)
    }

    @Test func horizontallyFlipped() async throws {
        let input = """
            XXX
            ABC
            """
        let expect = """
            XXX
            CBA
            """
        #expect(input.characterGrid.horizontallyFlipped.string == expect)
    }

    @Test func turnedCW() async throws {
        let input = """
            XXX
            ABC
            """
        let expect = """
            AX
            BX
            CX
            """
        #expect(input.characterGrid.turnedCW.string == expect)
    }

    @Test func turnedCCW() async throws {
        let input = """
            XXX
            ABC
            """
        let expect = """
            XC
            XB
            XA
            """
        #expect(input.characterGrid.turnedCCW.string == expect)
    }

    @Test func render() async throws {
        let input = """
            XXX
            ABC
            """
        let expect = """
            0xx
            abc
            """
        let result = input.characterGrid.render { coord, char in
            coord == .zero ? "0" : char.lowercased().first!
        }
        #expect(result == expect)
    }
}
