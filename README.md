# k2-toolbox — Claude Code セットアップキット

Claude Code（Anthropic 公式の AI コーディング環境）を **Windows / Mac でワンクリックインストール**し、Skill を貯めていける初期環境を整えるキットです。

> **本キットの想定読者**: 春日（KASUGA）の個人コンサル参加者。Claude Code に触れたことがない方が、迷わず最短で動く環境にたどり着けることを目的にしています。

## 同梱物

| ファイル | 用途 |
|---|---|
| `install-Windows.bat` | Windows 用ワンクリックインストーラ |
| `install-Mac.command` | Mac 用ワンクリックインストーラ |
| `manual/01_インストール前の準備.md` | アカウント作成・サブスク選択・OS別注意点 |
| `manual/02_インストーラ実行手順.md` | `.bat` / `.command` の起動とSmartScreen/Gatekeeper回避 |
| `manual/03_初回起動と認証.md` | `claude` 初回起動とログインフロー |
| `manual/04_Skillの追加と運用.md` | `~/.claude/skills/` へのSkill配置と命名規則 |
| `manual/05_トラブルシューティング.md` | よくある詰まりと対処 |

## クイックスタート（3ステップ）

1. 本ZIPを解凍する
2. **Windows**: `install-Windows.bat` をダブルクリック / **Mac**: `install-Mac.command` を右クリック→「開く」
3. ターミナル（Windowsはコマンドプロンプト/PowerShell、Macはターミナル.app）で `claude` と入力

詳しい手順は `manual/` 配下を順番にお読みください。

## 動作要件

- **OS**: Windows 10/11 (64bit) / macOS 12 Monterey 以降
- **Anthropic アカウント**: claude.ai のアカウント（Pro / Max いずれか推奨。無料プランでも起動はできるが、本格運用にはサブスク必須）
- **インターネット接続**

Node.js / Git の事前インストールは **不要**です。Claude Code 公式インストーラがバンドル済みのバイナリを取得します。

## 配布元

- 配布LP: https://mitori-ska.online/k2-bonus/
- 配布元: Suguru KASUGA（[mitori-ska.online](https://mitori-ska.online/)）
- ライセンス: MIT（`LICENSE` 参照）

## サポート

ご不明点・改善要望は配布元LINE公式アカウントのトークから直接ご連絡ください。コンサル参加者の立ち上げを伴走します。
