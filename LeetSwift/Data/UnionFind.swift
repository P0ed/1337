struct UnionFind {
	private var parent: [Int]
	private var rank: [Int]
	var count: Int

	init(size: Int) {
		parent = Array(0..<size)
		rank = [Int](repeating: 0, count: size)
		count = size
	}

	mutating func find(_ x: Int) -> Int {
		if parent[x] != x {
			parent[x] = find(parent[x])
		}
		return parent[x]
	}

	mutating func union(_ x: Int, _ y: Int) -> Bool {
		let rootX = find(x)
		let rootY = find(y)

		if rootX == rootY { return false }

		if rank[rootX] < rank[rootY] {
			parent[rootX] = rootY
		} else if rank[rootX] > rank[rootY] {
			parent[rootY] = rootX
		} else {
			parent[rootY] = rootX
			rank[rootX] += 1
		}

		count -= 1
		return true
	}

	func isConnected(_ x: Int, _ y: Int) -> Bool {
		var copy = self
		return copy.find(x) == copy.find(y)
	}
}
