
pub struct Graph[V, W] {
  adj: Map[V, Array[(V, W)]] // 邻接表
}

// Add a constructor function
pub fn [V : Hash + Eq, W]graph_new() -> Graph[V, W] {
  { adj: Map::new() }
}

fn main {
  println("--- Initializing Graph ---")
  
  // 使用 @graph 别名调用您在 lib/graph.mbt 中定义的函数
  let g = @lib.graph_new()

  // 调用 add_edge 函数
  @lib.add_edge(g, "A", "B", 1)
  @lib.add_edge(g, "A", "C", 4)
  @lib.add_edge(g, "B", "C", 2)
  
  @lib.add_edge(g, "B", "D", 5)
  @lib.add_edge(g, "C", "D", 1)
  @lib.add_edge(g, "D", "A", 7) // 创建一个环路

  println("Graph created with vertices and edges.")

  // --- 深度优先搜索 (DFS) 示例 ---
  println("\n--- DFS starting from node A ---")
  let dfs_path_array = @lib.dfs(g, "A")
  // 将结果数组转换为字符串以便打印
  println(dfs_path_array.join(" -> "))

  // --- 广度优先搜索 (BFS) 示例 ---
  println("\n--- BFS starting from node A ---")
  let bfs_path_array = @lib.bfs(g, "A")
  println(bfs_path_array.join(" -> "))

  // --- Dijkstra 算法示例 ---
  println("\n--- Dijkstra's algorithm starting from node A ---")
  let distances = @lib.dijkstra(g, "A")

  for entry in distances.iter() {
    let vertex = entry.0
    let distance = entry.1
    println("Shortest distance from A to " + vertex + ": " + distance.to_string())
  }
}
