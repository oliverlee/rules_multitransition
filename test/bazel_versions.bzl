"""
Versions of Bazel for the integration tests.
"""

visibility(["//test/..."])

# the versions of Bazel and their flags, starting with the minimum version
#
# `--experimental_remote_repo_contents_cache` keeps reproducible repos, e.g.
# the ARM toolchain, in the remote cache. Bazel 7.1.0 doesn't have the flag.
BAZEL_VERSIONS = [
    {
        "flags": ["--lockfile_mode=off", "--config=bazel7"],
        "startup_flags": [],
        "version": "7.1.0",
    },
    {
        "flags": ["--config=bazel8"],
        "startup_flags": ["--experimental_remote_repo_contents_cache"],
        "version": "pinned",
    },
    {
        "flags": ["--lockfile_mode=off", "--config=bazel8"],
        "startup_flags": ["--experimental_remote_repo_contents_cache"],
        "version": "8.x",
    },
    {
        "flags": ["--lockfile_mode=off", "--config=bazel9"],
        "startup_flags": ["--experimental_remote_repo_contents_cache"],
        "version": "9.x",
    },
]
