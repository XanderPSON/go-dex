# Progress

- 2026-12-13: Forked sbd1017/go-dex, added the NAS container files, deployed to BeepoNAS at http://beeponas.tail06a2b4.ts.net:4190/dex/ (tailnet only, password login for admin). First import from pogo-player: 1,174 entries, 0 skipped. Learned: docker-compose reads `$` in config.env as a variable (write `$$` in the password hash); `tailscale serve` only answers by name, not by IP.
