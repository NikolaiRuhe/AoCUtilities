import Testing
import AoCUtilities

struct PriorityQueueTests {
    @Test func inOrder() async throws {
        var sut = PriorityQueue<Int>(0 ... 5)
        #expect(sut.pop() == 0)
        #expect(sut.pop() == 1)
        #expect(sut.pop() == 2)
        #expect(sut.pop() == 3)
        #expect(sut.pop() == 4)
        #expect(sut.pop() == 5)
        #expect(sut.pop() == nil)
    }

    @Test func inReverseOrder() async throws {
        var sut = PriorityQueue<Int>(stride(from: 5, through: 0, by: -1))
        #expect(sut.pop() == 0)
        #expect(sut.pop() == 1)
        #expect(sut.pop() == 2)
        #expect(sut.pop() == 3)
        #expect(sut.pop() == 4)
        #expect(sut.pop() == 5)
        #expect(sut.pop() == nil)
    }

    @Test func strings() async throws {
        var sut = PriorityQueue(["first", "second", "third"])
        #expect(sut.pop() == "first")
        #expect(sut.pop() == "second")
        #expect(sut.pop() == "third")
        #expect(sut.pop() == nil)
    }

    @Test func random() async throws {
        var sut = PriorityQueue(["first", "second", "third"])
        #expect(sut.pop() == "first")
        sut.push("a")
        sut.push("x")
        #expect(sut.pop() == "a")
        #expect(sut.pop() == "second")
        sut.push("y")
        #expect(sut.pop() == "third")
        #expect(sut.pop() == "x")
        #expect(sut.pop() == "y")
        #expect(sut.pop() == nil)
    }
}
