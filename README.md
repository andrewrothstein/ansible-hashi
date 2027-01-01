andrewrothstein.hashi
=========
![Build Status](https://github.com/andrewrothstein/ansible-hashi/actions/workflows/build.yml/badge.svg)


Installs HashiCorp software from [https://releases.hashicorp.com](https://releases.hashicorp.com).

Installation
------------

From git, without contacting Ansible Galaxy. Add this to your `requirements.yml` and run `ansible-galaxy role install -r requirements.yml`:

```yml
- name: andrewrothstein.hashi
  src: https://github.com/andrewrothstein/ansible-hashi.git
  scm: git
  version: <commit sha>
```

Use the commit of the [release](https://github.com/andrewrothstein/ansible-hashi/tags) you want. A tag name also works, but a tag can be moved and a commit cannot.

From Ansible Galaxy:

```sh
ansible-galaxy role install andrewrothstein.hashi
```

Either way, the roles this one depends on are installed from git at the commits pinned in [meta/requirements.yml](meta/requirements.yml).

Requirements
------------

See [meta/main.yml](meta/main.yml)

Role Variables
--------------

See [defaults/main.yml](defaults/main.yml)

An app can carry pinned checksums, which are then used in place of the ones HashiCorp's site lists at install time. `dl-checksum.sh` prints them in the right format, after checking HashiCorp's signature on them:

```sh
./dl-checksum.sh vault 2.2.3 2.2.3+ent
```

Set `hashi_require_pinned_checksums: true` to refuse any app without one.

Dependencies
------------

See [meta/main.yml](meta/main.yml)

Example Playbook
----------------

See [test.yml](test.yml)

License
-------

MIT

Author Information
------------------

Andrew Rothstein <andrew.rothstein@gmail.com>
