pub(open) trait Infinity {
  /// 返回该类型的无穷大表示值。
  infinity() -> Self
}
pub fn[V: Eq + Hash, W: Compare + Add + Default] dijkstra(g: Graph[V, W], start_node: V) -> Map[V, W] {
  let distances: Map[V, W] = Map::new() // 存储从起点到各顶点的最短距离
  let pq: Array[(W, V)] = [] // 使用数组模拟优先队列，存储（距离，顶点）

  // 检查起点是否存在于图中
  if get_neighbors(g, start_node) == None {
    return distances // 如果起点不存在，返回空的距离映射
  }

  // 初始化起点距离为 0
  distances[start_node] = W::default() // 起点距离为 0
  pq.push((W::default(), start_node))

  while not(pq.is_empty()) {
    // 简单的优先队列实现：找到距离最小的元素
    let mut min_idx = 0
    for i = 1; i < pq.length(); i = i + 1 {
      if pq[i].0 < pq[min_idx].0 {
        min_idx = i
      }
    }
    let (d, u) = pq[min_idx]
    let _ = pq.remove(min_idx)

    // 如果找到了更短的路径，则忽略当前路径
    match distances.get(u) {
      Some(dist) => {
        if d > dist {
          continue
        }
      }
      None => continue
    }

    match get_neighbors(g, u) {
      Some(neighbors) => {
        for neighbor_data in neighbors {
          let (v, weight) = neighbor_data
          let new_dist = d + weight
          match distances.get(v) {
            Some(current_dist) => {
              if new_dist < current_dist {
                distances[v] = new_dist
                pq.push((new_dist, v))
              }
            }
            None => {
              distances[v] = new_dist
              pq.push((new_dist, v))
            }
          }
        }
      }
      None => ()
    }
  }
  distances
}