[
  {
    name: 'keyword_in_package_name',
    code: |||
      local types = import 'types.libsonnet';
      local pkg = types.testdata['local'].v3;
      pkg.Credentials
      .withMode(pkg.Mode.MODE_READY)
      .withChild(pkg.Credentials)
      ._validate()
    |||,
    result: { mode: 'MODE_READY', child: {} },
  },
]
