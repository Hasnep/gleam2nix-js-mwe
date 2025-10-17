# Run everything
build:
    @echo 'Build the project normally'
    gleam build
    @echo 'Make sure gleam.nix is up to date'
    gleam2nix
    @echo 'Build the project'
    nix build
