struct Counters {
	private(set) var storage: [Int]
	private(set) var count: Int

	init(count: Int) {
		self.count = count
		storage = .init(repeating: 0, count: count)
	}

	subscript(_ index: Int) -> Int {
		index >= 0 && index < count ? storage[index] : 0
	}

	mutating func increment(_ index: Int) {
		index >= 0 && index < count ? storage[index] += 1 : ()
	}
}
