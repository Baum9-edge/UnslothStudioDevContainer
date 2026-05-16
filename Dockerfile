# ご指定の全部入り最新イメージをベースに
FROM unsloth/unsloth:2026.5.2-pt2.10.0-vllm-0.16.0-cu12.8-studio-release-v0.1.39-beta-llamacpp-fix

# ワークスペースの設定
WORKDIR /workspace

# 日本語環境やユーティリティの追加（必要に応じて）
USER root
RUN apt-get update && apt-get install -y \
    curl git vim procps \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# デフォルトユーザーに戻す (unslothイメージの作法に従う)
USER unsloth

# 学習データやモデル保存用のディレクトリを作成
RUN mkdir -p /workspace/models /workspace/datasets /workspace/outputs



# # ご指定の全部入り最新イメージをベースに
# FROM unsloth/unsloth:2026.5.2-pt2.10.0-vllm-0.16.0-cu12.8-studio-release-v0.1.39-beta-llamacpp-fix

# # ワークスペースの設定
# WORKDIR /workspace

# # 日本語環境やユーティリティの追加（必要に応じて）
# USER root
# RUN apt-get update && apt-get install -y \
#     curl git vim procps \
#     && apt-get clean && rm -rf /var/lib/apt/lists/*

# # 1. 既存の1000番(ubuntu)を一時的に別のUID(例えば2000)へ退避させる
# RUN usermod -u 2000 ubuntu && groupmod -g 2000 ubuntu
# RUN usermod -u 1000 unsloth && groupmod -g 1000 unsloth

# RUN chown -R unsloth:unsloth /home/unsloth

# # デフォルトユーザーに戻す (unslothイメージの作法に従う)
# USER unsloth

# # 学習データやモデル保存用のディレクトリを作成
# # RUN mkdir -p /workspace/models /workspace/datasets /workspace/outputs