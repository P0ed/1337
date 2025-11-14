protocol Identity {
	static var identity: Self { get }
}

struct CircleBuffer<A: Identity> {
	private var storage: [A]
	private var next: Int
	private(set) var count: Int

	var first: A? {
		count == 0 ? nil : storage[(next - 1 + storage.count) % storage.count]
	}

	var last: A? {
		count == 0 ? nil : storage[(next - count + storage.count) % storage.count]
	}

	var array: [A] {
		(0..<count).map { [length = storage.count] i in
			storage[(next - count + i + length) % length]
		}
	}

	init(length: Int) {
		storage = .init(repeating: .identity, count: length)
		next = 0
		count = 0
	}

	mutating func insert(_ element: A) {
		defer {
			next = (next + 1) % storage.count
			count = min(storage.count, count + 1)
		}
		storage[next] = element
	}

	mutating func removeLast() {
		count = max(0, count - 1)
	}

	mutating func removeFirst() {
		count = max(0, count - 1)
		next = (next - 1) % storage.count
	}
}
