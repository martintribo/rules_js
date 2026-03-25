"""Macro for declaring workspace packages with both injected and linked targets."""

load("//js/private:js_library.bzl", _js_library = "js_library")
load(":npm_package.bzl", _npm_package = "npm_package")

def workspace_package(name, srcs, package = "", version = "0.0.0", deps = [], visibility = None, **kwargs):
    """Declares both injected and linked targets for a workspace package.

    pnpm supports two linking modes for workspace packages:
    - **injected**: The consumer gets a copy with its own node_modules tree
    - **linked**: The consumer gets a symlink to the source package

    This macro creates both variants so that rules_js can choose the right one
    based on what the pnpm lockfile specifies for each consumer.

    Creates:
      - `{name}injected`: an npm_package target (NpmPackageInfo) for injected consumers
      - `{name}linked`: a js_library target (JsInfo) for symlinked consumers

    Args:
        name: Base name for the targets (e.g. "pkg" creates "pkginjected" and "pkglinked")
        srcs: Source files for the package
        package: npm package name (e.g. "@myorg/lib-a"). Required for injected mode.
        version: npm package version. Defaults to "0.0.0".
        deps: Dependencies, typically including :node_modules for npm dep resolution
        visibility: Bazel visibility
        **kwargs: Additional arguments passed to npm_package
    """
    _npm_package(
        name = name + "injected",
        srcs = srcs + deps,
        package = package,
        version = version,
        visibility = visibility,
        **kwargs
    )

    _js_library(
        name = name + "linked",
        srcs = srcs,
        deps = deps,
        visibility = visibility,
    )
