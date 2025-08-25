// lib/dfs.mbt

// Corrected Syntax: 'import' instead of 'use'
// Corrected Syntax: fn[T: Trait] name(...)
pub fn[V: Eq + Hash, W: Compare] dfs(g: Graph[V, W], start_node: V) -> Array[V] {
  let visited: @hashset.T[V] = @hashset.new()
  let result: Array[V] = []

  // Inner function - no generic parameters needed since they're inherited from outer function
  fn go(current: V) -> Unit {
    if visited.contains(current) {
      return
    }
    visited.add(current)
    result.push(current)

    match get_neighbors(g, current) {
      Some(neighbors) => {
        for neighbor_data in neighbors {
          let (neighbor, _) = neighbor_data
          go(neighbor)
        }
      }
      None => ()
    }
  }

  // Check if start_node exists in the graph
  if get_neighbors(g, start_node) == None {
    return result // Return empty array if start node doesn't exist
  }

  go(start_node)
  result
} 

