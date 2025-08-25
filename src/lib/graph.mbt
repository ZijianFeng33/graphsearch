// lib/graph.mbt

pub struct Graph[V, W] {
  adj: Map[V, Array[(V, W)]] // 邻接表
}

// 修正: 为 V 添加了必要的 Eq + Hash 约束，因为 Map 的键需要这些特性。
pub fn[V: Eq + Hash, W] graph_new() -> Graph[V, W] {
  { adj: Map::new() }
}

// 修正: 移除了未使用的 W: Compare 约束。
pub fn[V: Eq + Hash, W] add_vertex(g: Graph[V, W], v: V) -> Unit {
  if not(g.adj.contains(v)) {
    g.adj.set(v, [])
  }
}

// 修正: 1. 移除了未使用的 W: Compare 约束。
// 修正: 2. 更改了更新 Map 的逻辑。必须将修改后的数组重新 set 回去。
pub fn[V: Eq + Hash, W] add_edge(g: Graph[V, W], from: V, to: V, weight: W) -> Unit {
  add_vertex(g, from)
  add_vertex(g, to)
  
  // 正确的更新逻辑：获取数组（如果不存在则用空数组），添加元素，然后设置回去。
  let neighbors = g.adj.get(from).unwrap_or([])
  neighbors.push((to, weight))
  g.adj.set(from, neighbors)
}

// 此函数签名是正确的，无需修改。
pub fn[V: Eq + Hash, W] get_neighbors(g: Graph[V, W], v: V) -> Option[Array[(V, W)]] {
  g.adj.get(v)
}

// 此函数签名是正确的，V: Eq + Hash 是 keys() 方法所必需的。
// 之前的编译器警告可能是其他错误导致的连锁反应。
pub fn[V: Eq + Hash, W] get_vertices(g: Graph[V, W]) -> Array[V] {
  g.adj.keys().to_array()
}