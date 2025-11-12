private func count(_ value: Int) -> Int {
	1 << (30 - value.nonzeroBitCount)
}

func CountConformingBitmasks(_ A : Int, _ B : Int, _ C : Int) -> Int {
	count(A) + count(B) + count(C)
	- count(A | B) - count(A | C) - count(B | C)
	+ count(A | B | C)
}

private let testCases: [(A: Int, B: Int, C: Int, expected: Int, description: String)] = [
	(
		A: 0b11_1111_1111_1111_1111_1111_1001_1111,
		B: 0b11_1111_1111_1111_1111_1111_0011_1111,
		C: 0b11_1111_1111_1111_1111_1111_0110_1111,
		expected: 8,
		description: "Original example - overlapping high bits"
	),
	(
		A: 0b00_0000_0000_0000_0000_0000_0000_0000,
		B: 0b00_0000_0000_0000_0000_0000_0000_0000,
		C: 0b00_0000_0000_0000_0000_0000_0000_0000,
		expected: 1 << 30,
		description: "All zeros - any 30-bit integer conforms"
	),
	(
		A: 0b11_1111_1111_1111_1111_1111_1111_1111,
		B: 0b11_1111_1111_1111_1111_1111_1111_1111,
		C: 0b11_1111_1111_1111_1111_1111_1111_1111,
		expected: 1,
		description: "All bits set - only one number conforms (itself)"
	),
	(
		A: 0b00_0000_0000_0000_0000_0000_0000_0001,
		B: 0b00_0000_0000_0000_0000_0000_0000_0010,
		C: 0b00_0000_0000_0000_0000_0000_0000_0100,
		expected: 1 << 29 * 3 - 1 << 28 * 3 + 1 << 27,
		description: "Disjoint bits - three separate single bits"
	),
	(
		A: 0b00_0000_0000_0000_0000_0000_1111_0000,
		B: 0b00_0000_0000_0000_0000_0000_1111_0000,
		C: 0b00_0000_0000_0000_0000_0000_0000_1111,
		expected: 1 << 26 * 2 - 1 << 22,
		description: "Two identical, one different - no bit overlap"
	),
	(
		A: 0b00_0000_0000_0000_0000_0000_1111_1111,
		B: 0b00_0000_0000_0000_0000_0000_1111_0000,
		C: 0b00_0000_0000_0000_0000_0000_1100_0000,
		expected: 1 << 28,
		description: "Nested subsets - C ⊂ B ⊂ A"
	),
	(
		A: 0b00_0000_0000_0000_0000_1111_0000_0000,
		B: 0b00_0000_0000_0000_0000_0000_1111_0000,
		C: 0b00_0000_0000_0000_0000_0000_0000_1111,
		expected: 1 << 26 * 3 - 1 << 22 * 3 + 1 << 18,
		description: "Disjoint bit ranges - no overlap"
	),
	(
		A: 0b10_0000_0000_0000_0000_0000_0000_0000,
		B: 0b00_0000_0000_0000_0000_0001_0000_0000,
		C: 0b00_0000_0000_0000_0000_0000_0000_0001,
		expected: 1 << 29 * 3 - 1 << 28 * 3 + 1 << 27,
		description: "Single bits in different positions (edges and middle)"
	)
]

func TestCountConformingBitmasks() {
	print("Running Conforms Test Cases")
	print(String.init(repeating: "=", count: 80))

	for (index, test) in testCases.enumerated() {
		let result = CountConformingBitmasks(test.A, test.B, test.C)
		let passed = result == test.expected

		print("\nTest \(index + 1): \(test.description)")
		print("A = \(String(test.A).rightPad(12, " ")) (0b\(String(test.A, radix: 2).leftPad(30, "0")))")
		print("B = \(String(test.B).rightPad(12, " ")) (0b\(String(test.B, radix: 2).leftPad(30, "0")))")
		print("C = \(String(test.C).rightPad(12, " ")) (0b\(String(test.C, radix: 2).leftPad(30, "0")))")
		print("Expected: \(test.expected)")
		print("Got:      \(result)")
		print("Status:   \(passed ? "PASS" : "FAIL")")
	}
}

private extension String {

	func leftPad(_ length: Int, _ pad: String) -> String {
		count >= length ? self : String(repeating: pad, count: length - count) + self
	}

	func rightPad(_ length: Int, _ pad: String) -> String {
		count >= length ? self : self + String(repeating: pad, count: length - count)
	}
}
