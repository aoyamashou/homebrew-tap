#!/usr/bin/env python3
"""按三个项目的最新 GitHub release 更新版本号与 sha256（下载资产实测）。"""

import hashlib
import json
import os
import pathlib
import re
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
FILES = {
    "goFinder": "Casks/gofinder.rb",
    "TriDog": "Casks/tridog.rb",
    "goFinder-TUI": "Formula/gofinder-tui.rb",
}


def fetch(url):
    headers = {"User-Agent": "homebrew-tap-updater"}
    token = os.environ.get("GITHUB_TOKEN")
    if token and url.startswith("https://api.github.com/"):
        headers["Authorization"] = f"Bearer {token}"
    with urllib.request.urlopen(urllib.request.Request(url, headers=headers)) as r:
        return r.read()


def asset_names(repo, text, version):
    """文件里引用的资产名（按当前版本号展开）。"""
    if repo == "goFinder":
        return [f"gofinder-{version}-{a}.dmg" for a in ("arm64", "amd64")]
    if repo == "TriDog":
        return [f"TriDog-{version}.zip"]
    return re.findall(r"/(gf_\w+\.tar\.gz)\"", text)


for repo, path in FILES.items():
    file = ROOT / path
    text = file.read_text()
    old = re.search(r'version "([^"]+)"|/download/v([^/"#]+)/', text)
    old = old[1] or old[2]
    api = f"https://api.github.com/repos/aoyamashou/{repo}/releases/latest"
    release = json.loads(fetch(api))
    new = release["tag_name"].removeprefix("v")
    assets = {a["name"]: a["browser_download_url"] for a in release["assets"]}
    new_text = text
    # 版本号相同也重新校验：release 资产可能被替换
    for old_name, new_name in zip(asset_names(repo, text, old), asset_names(repo, text, new)):
        digest = hashlib.sha256(fetch(assets[new_name])).hexdigest()
        if repo == "goFinder":
            key = "arm:  " if "arm64" in new_name else "intel:"
            new_text, n = re.subn(rf'({key} ")[0-9a-f]{{64}}', rf"\g<1>{digest}", new_text)
        elif repo == "TriDog":
            new_text, n = re.subn(r'(sha256 ")[0-9a-f]{64}', rf"\g<1>{digest}", new_text)
        else:
            pattern = rf'(/{re.escape(old_name)}"\n\s*sha256 ")[0-9a-f]{{64}}'
            new_text, n = re.subn(pattern, rf"\g<1>{digest}", new_text)
        if n != 1:
            raise SystemExit(f"{path}: 无法替换 {new_name} 的 sha256")
    new_text = new_text.replace(f'version "{old}"', f'version "{new}"')
    new_text = new_text.replace(f"/download/v{old}/", f"/download/v{new}/")
    if new_text != text:
        file.write_text(new_text)
        print(f"{repo}: {old} -> {new}")
    else:
        print(f"{repo}: {old} 无变化")
