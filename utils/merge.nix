# ~~HEAVILY inspired~~ ADAPTED FROM sodiboo's config

lib:

let
  importAll =
    dir:
    lib.pipe dir [
      lib.filesystem.listFilesRecursive
      (builtins.filter (path: lib.hasSuffix ".mod.nix" "${path}"))
      (map (path: import path))
    ];

  # Utility functions to work with values that
  # may or may not be lists.

  # Wraps a single value in a list, only if
  # it's not already a list.
  ensureList = l: if builtins.isList l then l else [ l ];

  # Concatenates both lists and single values
  # into a flat list.
  concatAnyhow =
    value:
    builtins.concatLists (
      map (
        f:
        assert builtins.isList f;
        f
      ) (map ensureList value)
    );

  # Applies f to a list or a single value, in
  # that case it wraps it into a list.
  mapAnyhow = f: value: map f (ensureList value);

  # Imports every .mod.nix file in some directory tree
  # Concatenates both the NixOS and HM configs.
  concatConfig =
    prev: this:
    {
      nixos = concatAnyhow [
        (prev.nixos or [ ])
        (this.nixos or [ ])
        (lib.flatten (mapAnyhow (builtins.getAttr "nixos") this.use or [ ]))
      ];
      home = concatAnyhow [
        (prev.home or [ ])
        (this.home or [ ])
        (lib.flatten (mapAnyhow (builtins.getAttr "home") this.use or [ ]))
      ];
    }
    // (
      if (prev ? system || this ? system) then
        {
          system = prev.system or this.system;
        }
      else
        { }
    );

  # Concatenates a list of configs.
  concatConfigList = builtins.foldl' concatConfig { };

  # Concatenates the configs for each host from
  # every module into one big module per host.
  mergeModules = modules: builtins.zipAttrsWith (lib.const concatConfigList) modules;

in

{
  fromDirectory =
    dir: ctx:
    let
      normalizeModule = mod: if builtins.isFunction mod then mod (ctx // { inherit final; }) else mod;
      modules = map normalizeModule (importAll dir);

      final = mergeModules modules;
    in
    final;
}
