# SnowLuma.Docker.Framework

把 SnowLuma 的 Linux **lite** 发行包打成容器镜像。SnowLuma 的
[`release.yml`](https://github.com/XueyuanPang-Google/SnowLuma/blob/main/.github/workflows/release.yml) 在发布 release 后、
[`dev-build.yml`](https://github.com/XueyuanPang-Google/SnowLuma/blob/main/.github/workflows/dev-build.yml) 在 `dev`
分支构建后，跨仓库 `workflow_dispatch` 到这里。

- `docker-image.yml` 两种来源：正式版按 `snowluma_tag` 取 release 资产，dev 按 `artifact_run_id` 取对方运行产物。
- 不在本仓库做业务构建，只做“取包 → 建镜像 → 推送”。源码与真值都在
  [SnowLuma](https://github.com/XueyuanPang-Google/SnowLuma)。
- 需要本仓库 secret `SNOWLUMA_SOURCE_TOKEN`：只用于读取来源仓库的 release / artifact。

## 手动构建

```bash
gh workflow run docker-image.yml \
  -f image=ghcr.io/xueyuanpang-google/snowluma \
  -f tag=v1.14.22 \
  -f snowluma_repository=XueyuanPang-Google/SnowLuma \
  -f snowluma_tag=v1.14.22 \
  -f platforms=linux/amd64
```

推 Docker Hub 时把 `image` 换成 `docker.io/<用户>/snowluma`，并额外配
`DOCKERHUB_USERNAME` / `DOCKERHUB_TOKEN`。
