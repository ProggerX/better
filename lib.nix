pkgs: {
	hs = import ./drv/haskell.nix pkgs;
} // import ./drv pkgs
