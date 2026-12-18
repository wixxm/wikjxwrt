#!/usr/bin/env bash
# From the checkout root, stage only the expected x86_64 release files.
set -euo pipefail
src=openwrt/bin/targets/x86/64
out=$(mktemp -d "$RUNNER_TEMP/firmware.XXXXXX")
prefix=wikjxwrt-x86-64-generic
images=("$prefix-kernel.bin" "$prefix"-{ext4,squashfs}-{combined-efi,combined,rootfs}.img.gz)
for name in "${images[@]}"; do
    file="$src/$name"
    if [[ ! -f $file || ! -s $file ]]; then
        echo "::error::Missing or empty firmware: $name" >&2
        exit 1
    fi
    cp "$file" "$out/"
    if [[ $name == *.gz ]]; then
        gzip -t "$out/$name"
    fi
done

# Use the checkouts actually compiled, not remote branches at release time.
{
    echo "workflow=$GITHUB_SHA"
    echo "run=$GITHUB_SERVER_URL/$GITHUB_REPOSITORY/actions/runs/$GITHUB_RUN_ID"
    echo "attempt=$GITHUB_RUN_ATTEMPT"
    pushd openwrt >/dev/null
    cat "$RUNNER_TEMP/wikjxwrt-inputs.txt"
    sha256sum .config
    for dir in . feeds/* feeds/packages/utils/coremark feeds/packages/lang/golang package/v2ray-geodata; do
        [[ -d "$dir/.git" || -f "$dir/.git" ]] || continue
        rev=$(git -C "$dir" rev-parse HEAD)
        printf '%s=%s\n' "$dir" "$rev"
    done
    popd >/dev/null
} > "$out/build-info.txt"
for file in "$src"/{config,feeds,version}.buildinfo "$src"/*.manifest; do
    if [[ -s $file ]]; then cp "$file" "$out/"; fi
done
cd "$out"
sha256sum -- * > sha256sums
sha256sum -c sha256sums
hash=$(sha256sum "$OTA_IMAGE")
echo "ota_sha256=${hash%% *}" >> "$GITHUB_OUTPUT"
echo "FIRMWARE=$out" >> "$GITHUB_ENV"
