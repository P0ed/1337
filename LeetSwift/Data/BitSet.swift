struct BitSet {
	private static var width: Int { 8 }

	private(set) var storage: [UInt8]
	private(set) var count: Int

	init(count: Int) {
		self.count = count
		storage = .init(repeating: 0, count: (count + Self.width - 1) / Self.width)
	}

	subscript(_ index: Int) -> Bool {
		get {
			index >= 0 && index < count
			? storage[index / Self.width] & 1 << (index % Self.width) != 0
			: false
		}
		set {
			if newValue {
				storage[index / Self.width] |= 1 << (index % Self.width)
			} else {
				storage[index / Self.width] &= ~(1 << (index % Self.width))
			}
		}
	}
}

struct Bits {
	private var value: UInt64

	private static var width: Int { 64 }

	init(_ value: UInt64) {
		self.value = value
	}

	subscript(_ bit: Int) -> Bool {
		get { value & 1 << bit != 0 }
		set {
			if newValue {
				value |= 1 << bit
			} else {
				value &= ~(1 << bit)
			}
		}
	}

	var zeroes: Int {
		Self.width - value.nonzeroBitCount
	}
}
