pkgs: {
	shell = drv: drv.overrideAttrs { returnShellEnv = true; };
	simple = {
		path ? ./.,
		hsPkgs ? pkgs.haskellPackages,
		extraTools ? []
	}: hsPkgs.developPackage {
		root = path;
		modifier = drv:
			pkgs.haskell.lib.addBuildTools drv extraTools;
	};
}

