# tk-rail-crane

基于 Alpine 的单服务容器。本仓库把镜像构建与启动逻辑分开，便于分别检查依赖和运行时配置。

| 文件 | 职责 |
| :-- | :-- |
| [Dockerfile](Dockerfile) | 定义基础镜像、运行依赖和容器入口 |
| [entrypoint.sh](entrypoint.sh) | 处理容器启动时的配置 |
| [build.yml](.github/workflows/build.yml) | 在 GitHub Actions 中构建和发布镜像 |

维护镜像时，请核对上游版本、目标平台与 [构建记录](https://github.com/fafa888uk/tk-rail-crane/actions)。环境相关的参数由部署平台单独管理，凭据不写入镜像或仓库。
