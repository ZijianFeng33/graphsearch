// lib/bfs.mbt

// Corrected Syntax: 'import' instead of 'use'
// Corrected Syntax: fn[T: Trait] name(...)
// Add the missing imports at the top of the file
// These should be added to the existing imports in bfs.mbt

pub fn [V: Eq + Hash, W: Compare] bfs(g: Graph[V, W], start_node: V) -> Array[V] {
  let visited: @hashset.T[V] = @hashset.new()
  let queue: @deque.T[V] = @deque.new()
  let result: Array[V] = []

  if get_neighbors(g, start_node) == None {
    return result // 如果起始顶点不存在于图中，返回空数组
  }

  queue.push_back(start_node)
  visited.add(start_node)

  while not(queue.is_empty()) {
    let current = queue.pop_front().unwrap()
    result.push(current)

    match get_neighbors(g, current) {
      Some(neighbors) => {
        for neighbor_data in neighbors {
          let (neighbor, _) = neighbor_data
          if not(visited.contains(neighbor)) {
            visited.add(neighbor)
            queue.push_back(neighbor)
          }
        }
      }
      None => ()
    }
  }
  result
}
