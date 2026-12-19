A simple role to install RuuviBridge on Debian.

This role assumes you can use your bluetooth interface. If you are on a freshly
installed raspberry pi, this is not the case because rfkill will be blocking
it by default.

To fix this, set your country code using `raspi-config` and then either reboot
or use rfkill to identify your bluetooth hardware (`rfkill list`) and then
unblock it (`rfkill unblock 0`). After this, `rckill list` should show that
bluetooth is netiher soft blocked nor hard blocked.

# Examples
## Playbook
Here's an example of a playbook to install RuuviBridge on the local machine. It
does not require you have SSH running.

```yaml
- hosts: localhost
  connection: local
  become: true
  roles:
    - role: hax0rbana_adam.ruuvibridge
```

# Official repo location
All activity takes place on the official GitLab instance:
[https://gitlab.hax0rbana.org/public-repos/ansible/ruuvibridge](https://gitlab.hax0rbana.org/public-repos/ansible/ruuvibridge)

Any other hosting providers, such as GitHub.com and GitLab.com, are just mirrors
and we do not monitor the issue trackers over there.

# Support
## Matrix channel
You can also join our Matrix channel: #ansible:hax0rbana.org

This is a good place to ask questions or make requests without having to sign
up for another account.

## Fediverse
If you prefer the Fediverse to Matrix, you can find the primary author of this
package at: `@adam@hax0rbana.social`

# Contributing
See [contributor guidelines](CONTRIBUTING.md).

# License
This project is licensed under MIT License. See [LICENSE](LICENSE) for more details.
