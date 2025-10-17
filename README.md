# gleam2nix js mwe

Try running `nix develop --command just` and get this error:

```
warning: Git tree '/Volumes/repos-not-syncd/gleam2nix-bug' is dirty
error: builder for '/nix/store/kn9vag5ccgl64v8504zx5a3yyv1nq0px-gleam2nix_js_mwe-0.0.0.drv' failed with exit code 1;
       last 23 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/zdl30mk35841h242yr0x38gwrswgby7c-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > error: Unknown module
       >   ┌─ ./src/gleam2nix_js_mwe.gleam:1:1
       >   │
       > 1 │ import gleam/io
       >   │ ^^^^^^^^^^^^^^^
       >
       > No module has been found with the name `gleam/io`.
       >
       > error: Unknown module
       >   ┌─ ./src/gleam2nix_js_mwe.gleam:4:3
       >   │
       > 4 │   io.println("beans")
       >   │   ^^
       >
       > No module has been found with the name `io`.
       >
       For full logs, run:
         nix log /nix/store/kn9vag5ccgl64v8504zx5a3yyv1nq0px-gleam2nix_js_mwe-0.0.0.drv
error: 1 dependencies of derivation '/nix/store/y4bpiakandilmxjk3n5xhngh80n1xp33-gleam2nix_js_mwe-0.0.0.drv' failed to build
```

Then try uncommenting `lustre` from `gleam.toml` and run `nix develop --command just` and get this error:

```
warning: Git tree '/Volumes/repos-not-syncd/gleam2nix-bug' is dirty
error: builder for '/nix/store/qqjknay8vn8hxsxb810xdl852jmrkd4s-gleam_erlang-1.3.0.drv' failed with exit code 1;
       last 7 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/sdwmgq432ql687xzkvgyr0xr9yaysyxq-gleam_erlang-1.3.0
       > source root is gleam_erlang-1.3.0
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > ln: failed to create symbolic link './deps': File exists
       For full logs, run:
         nix log /nix/store/qqjknay8vn8hxsxb810xdl852jmrkd4s-gleam_erlang-1.3.0.drv
```