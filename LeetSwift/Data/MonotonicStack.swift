struct MonotonicStack<A: Comparable> {
	private(set) var storage: [A] = []
	private let isIncreasing: Bool

	init(increasing: Bool = true) {
		self.isIncreasing = increasing
	}

	mutating func push(_ value: A) {
		if isIncreasing {
			while let top = storage.last, top >= value {
				storage.removeLast()
			}
		} else {
			while let top = storage.last, top <= value {
				storage.removeLast()
			}
		}
		storage.append(value)
	}
}
