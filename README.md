# ZijianFeng33 gs
MoonGraph: 一个简洁高效的 MoonBit 图算法库
MoonGraph 是一个为 MoonBit 设计的轻量级、通用的图数据结构与算法库。它采用邻接表实现，支持泛型顶点和权重，并内置了多种核心的图遍历和最短路径算法。无论您是在学习图论，还是需要在项目中快速构建图功能，MoonGraph 都能提供一个简洁、高效的解决方案。

功能特性
泛型图结构: 使用 Graph 结构，允许您自定义顶点 (V) 和边权重 (W) 的类型。

邻接表实现: 高效存储稀疏图，并快速访问节点的邻居。

核心图算法:

深度优先搜索 (DFS): 按照“深度”优先的策略遍历图节点 。   

广度优先搜索 (BFS): 按层级遍历图节点，可用于寻找无权图中的最短路径 。   

迪杰斯特拉算法 (Dijkstra's Algorithm): 计算从单一源点到所有其他节点的最短路径，适用于边权重为非负数的加权图 。   

快速开始
1. 安装
要将 MoonGraph 添加到您的项目中，您需要通过 MoonBit 的构建工具 moon 来管理依赖。

首先，在您的项目根目录下的 moon.mod.json 文件中添加依赖。请将 your-username/moongraph 替换为实际的库地址和版本号 。   

moon.mod.json:

JSON

{
  "name": "your-project/main",
  "deps": {
    "ZijianFeng33/gs": "0.1.0" 
  }
}
推荐使用 moon add ZijianFeng33/gs 命令，它会自动为您完成此步骤。

2. 导入
接下来，在您需要使用本库的包（package）的 moon.pkg.json 文件中，导入 MoonGraph 库。您可以为它设置一个别名（例如 lib）以便在代码中简洁地调用 。   

src/main/moon.pkg.json:

JSON

{
  "is_main": true,
  "import": [
    {
      "path": "ZijianFeng33/gs/lib",
      "alias": "lib"
    }
  ]
}
使用指南 (API)
创建一个图
使用 graph_new() 函数来创建一个新的空图。图的顶点和权重类型将根据您后续添加的边来自动推断。

代码段

// 创建一个图实例
// V (顶点) 和 W (权重) 的类型将被推断为 String 和 Int
let g = @lib.graph_new()
添加边
使用 add_edge() 函数在图中添加一条带权重的有向边。如果边连接的顶点不存在，函数会自动创建它们 。   

代码段

// @lib.add_edge(graph_instance, from_vertex, to_vertex, weight)
@lib.add_edge(g, "A", "B", 1)
@lib.add_edge(g, "A", "C", 4)
算法调用
深度优先搜索 (DFS)
dfs() 函数从一个起始节点开始，返回一个按深度优先顺序遍历的顶点数组 。   

代码段

// 从节点 "A" 开始进行 DFS
let dfs_path_array = @lib.dfs(g, "A")

// 打印遍历路径
println(dfs_path_array.join(" -> ")) 
// 预期输出 (可能的一种): A -> B -> C -> D
广度优先搜索 (BFS)
bfs() 函数从一个起始节点开始，按层级顺序遍历图，返回遍历节点的数组。这对于寻找无权图的最短路径非常有用 。   

代码段

// 从节点 "A" 开始进行 BFS
let bfs_path_array = @lib.bfs(g, "A")

// 打印遍历路径
println(bfs_path_array.join(" -> "))
// 预期输出 (可能的一种): A -> B -> C -> D
迪杰斯特拉算法 (Dijkstra's Algorithm)
dijkstra() 函数计算从一个起始节点到图中所有其他可达节点的最短路径。它返回一个 Map，其中键是目标顶点，值是从起点到该顶点的最短距离 。   

代码段

// 从节点 "A" 开始计算最短路径
let distances = @lib.dijkstra(g, "A")

// 遍历并打印结果
for entry in distances.iter() {
  let vertex = entry.0
  let distance = entry.1
  println("Shortest distance from A to " + vertex + ": " + distance.to_string())
}