{
	description = "My nix lib.";
	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
	};
	outputs = _: {
		overlays.default = import ./overlay.nix;
	};
}
