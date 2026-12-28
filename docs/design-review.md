# Design Review and Implementation Notes

## Design decisions

- **One router and one access switch:** this meets the original branch brief and keeps the design suitable for a small site.
- **Three VLANs:** each department has a separate broadcast domain.
- **Three `/26` subnets:** each department receives 62 usable IPv4 addresses, with one quarter of the `/24` retained for future use.
- **Router-on-a-stick:** the single R1-to-S1 trunk carries tagged VLAN traffic, and R1 subinterfaces provide the three default gateways.
- **One AP per department:** each AP is connected to a switch access port in the matching VLAN; its wireless clients use the corresponding SSID.
- **Inter-VLAN routing remains open:** the assignment explicitly requires devices in different departments to communicate.

## Improvements applied in the public Packet Tracer copy

1. Added clear VLAN names in both the switch CLI configuration and persisted VLAN table.
2. Added DHCP exclusions for `192.168.1.1`, `192.168.1.65`, and `192.168.1.129`.
3. Restricted the router trunk to VLANs `10,20,30`.
4. Enabled DHCP snooping for the three departmental VLANs and trusted the router-facing trunk.
5. Enabled PortFast and BPDU Guard on all nine endpoint-facing switch ports.
6. Shut down unused FastEthernet and GigabitEthernet switch ports.
7. Added interface descriptions and explicit `no shutdown` on the router's trunk-facing physical interface.
8. Replaced the original saved WLAN keys with demo-only placeholders to avoid publishing the original passphrases.
9. Removed DHCP DNS options that pointed to each VLAN's gateway even though no DNS service is included in the topology.

## Current limitations

- No WAN/ISP connection, NAT, default route, or Internet reachability is configured. The project is an isolated branch LAN.
- No DNS server is included. DHCP clients receive addressing and gateway information, but DNS resolution must be added separately.
- There is no VPN or routed connection to company headquarters.
- There is no redundant router, switch, or uplink.
- Inter-department traffic is intentionally permitted; no ACL policy is implemented.
- The demo WLAN PSKs in the public file are placeholders only and should be changed before use.

## Recommended next iteration

- Add a WAN edge or ISP cloud, NAT/PAT, and an explicit default route if Internet access is required.
- Add an internal DNS service or configure an approved, reachable upstream resolver.
- Configure SSH-only device management, local administrator credentials, and management-plane access restrictions.
- Add centralized logging and NTP for operational troubleshooting.
- Introduce VLAN ACLs only if the business defines which departmental services should be restricted.
- Add a second switch/router path only if the site's availability requirements justify the additional complexity.

## Validation boundary

The edited `.pkt` passed authenticated decoding, zlib decompression, XML parsing, and static assertions for device/link counts and the updated CLI configuration. The Packet Tracer GUI/simulation engine was not available for runtime DHCP, wireless-association, and ping validation. Run the checklist in `verification-checklist.md` after opening the file in Packet Tracer.