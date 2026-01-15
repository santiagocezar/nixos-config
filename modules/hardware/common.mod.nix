{ final, ... }:

{
  _pc.use = final._all;
  _srv.use = final._all;
  # _cloud.use = final._all;
  # _local.use = final._all;

  e102.use = [
    final._pc
    final._local
  ];
  e123.use = [
    final._srv
    final._local
  ];
  e1001.use = [
    final._srv
    final._local
  ];
  adachix00.use = [
    final._pc
    final._local
  ];
  eggcarrier.use = [
    final._srv
    final._cloud
  ];
}
