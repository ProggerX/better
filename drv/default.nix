pkgs: {
	setElfInterpreter = s: drv:
		drv.overrideAttrs (old: {
			nativeBuildInputs = old.nativeBuildInputs ++ [
				pkgs.patchelf
				pkgs.removeReferencesTo
			];
			postInstall = ''patchelf --set-interpreter ${s} $out/bin/*'';
		});
}
