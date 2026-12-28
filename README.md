# Cisco Packet Tracer Project: Bonalbo Branch Network Infrastructure

**Platform:** Cisco Packet Tracer 8.2.1.0118  
**Technologies:** VLANs, IPv4 subnetting, 802.1Q, router-on-a-stick, DHCP, wireless LAN, basic switch hardening

I designed this branch-office LAN for Ridoine Company's proposed Bonalbo branch in Eastern Australia. I separated Admin / IT, Finance / HR, and Customer Service / Reception into their own VLANs and IPv4 subnets. A Cisco 2911 router provides the department gateways, DHCP, and inter-VLAN routing; a Cisco 2960-24TT switch connects the wired devices and wireless access points.

## Topology

![Cisco Packet Tracer topology: one router, one switch and three departmental VLANs](assets/topology-overview.jpg)

**How traffic moves:** End devices connect to S1 in their department's VLAN. The trunk between S1 `Fa0/1` and R1 `Gi0/0` carries VLANs 10, 20, and 30. R1's three subinterfaces route traffic between the departmental networks.

## Devices

| Device | Count | Purpose |
|---|---:|---|
| Cisco 2911 router (R1) | 1 | VLAN gateways, DHCP, inter-VLAN routing |
| Cisco 2960-24TT switch (S1) | 1 | VLAN access ports and router trunk |
| AccessPoint-PT | 3 | One wireless access point per department |
| PCs and printers | 6 | Wired department endpoints |
| Laptops | 4 | Wireless users |
| Smartphone | 1 | Admin / IT wireless user |
| Tablets | 2 | Finance / HR and Customer Service wireless users |
| Power Distribution Device | 1 | Workspace power device in the topology |

The saved topology contains **19 Packet Tracer devices** and **10 wired links** (one router trunk and nine endpoint/access-point links). Seven mobile devices use the departmental wireless networks.

## VLANs and IPv4 addressing

I divided the assigned `192.168.1.0/24` network into four `/26` blocks. Three are used by departments; one remains available for future expansion. Each `/26` uses subnet mask `255.255.255.192` and supports 62 host addresses.

| Department | VLAN | Subnet | Gateway | DHCP client range | Broadcast |
|---|---:|---|---|---|---|
| Admin / IT | 10 | `192.168.1.0/26` | `192.168.1.1` | `192.168.1.2–62` | `192.168.1.63` |
| Finance / HR | 20 | `192.168.1.64/26` | `192.168.1.65` | `192.168.1.66–126` | `192.168.1.127` |
| Customer Service / Reception | 30 | `192.168.1.128/26` | `192.168.1.129` | `192.168.1.130–190` | `192.168.1.191` |
| Reserved | — | `192.168.1.192/26` | — | — | `192.168.1.255` |

## Department connections

| Department | Switch access ports | Wired devices | SSID | Wireless clients |
|---|---|---|---|---|
| Admin / IT | Fa0/2–Fa0/4 · VLAN 10 | PC 1, Printer 1, AP 1 | `Admin` | Laptop 1, Smartphone 1 |
| Finance / HR | Fa0/5–Fa0/7 · VLAN 20 | PC 2, Printer 2, AP 2 | `Finance` | Laptop 2, Laptop 3, Tablet 1 |
| Customer Service / Reception | Fa0/8–Fa0/10 · VLAN 30 | PC 3, Printer 3, AP 3 | `Customer services` | Laptop 4, Tablet 2 |

The router connection uses S1 `Fa0/1` as an 802.1Q trunk to R1 `Gi0/0`. The trunk is restricted to VLANs 10, 20, and 30.

## What I configured and improved

- Created and named VLANs `ADMIN_IT`, `FINANCE_HR`, and `CUSTOMER_SERVICE`.
- Configured R1 subinterfaces `Gi0/0.10`, `.20`, and `.30` as the three default gateways.
- Added one DHCP pool per department and excluded each router gateway address from dynamic assignment.
- Connected one access point to each department VLAN and assigned its department SSID.
- Enabled DHCP snooping for the three user VLANs and trusted the router-facing switch port.
- Enabled PortFast and BPDU Guard on the nine endpoint-facing switch ports.
- Shut down unused switch ports and added interface descriptions.
- Replaced the original saved wireless passphrases in this public copy with demo-only placeholders. Set your own private keys on each access point and its matching clients before testing or reuse.

Inter-VLAN communication is intentionally allowed because the project brief requires devices in all three departments to communicate. There are no inter-VLAN ACLs in this version.

## How to open and verify

1. Open `Bonalbo_Branch_Network_Cisco_Packet_Tracer.pkt` in Cisco Packet Tracer 8.2.1 or a compatible version.
2. Replace the demo wireless keys on each access point and the matching clients.
3. On R1, run `show ip interface brief`, `show ip route`, `show ip dhcp pool`, and `show ip dhcp binding`.
4. On S1, run `show vlan brief`, `show interfaces trunk`, and `show ip dhcp snooping`.
5. Renew DHCP on the wired and wireless clients. Confirm each gets an address in its own subnet, then ping its local gateway and a host in another VLAN.

**Validation boundary:** I checked the edited Packet Tracer file's authentication, decompression, XML structure, device/link counts, and saved CLI configurations. I did not run Packet Tracer's live simulation engine here, so DHCP renewal, wireless association, and ping tests still need to be completed in Packet Tracer. The saved XML contains wireless-profile address snapshots, not a live DHCP lease table.

## Scope and next steps

This project is an independent branch LAN. It does not include an ISP/WAN link, Internet access, NAT, a DNS server, a VPN to headquarters, routing redundancy, or department-isolation ACLs. A future version could add a WAN edge and NAT, DNS, SSH-based management, central logging/NTP, and access policies based on business requirements.

## Repository contents

```text
.
├── Bonalbo_Branch_Network_Cisco_Packet_Tracer.pkt
├── README.md
├── README.txt
├── assets/
│   └── topology-overview.jpg
├── configs/
│   ├── R1-running-config.txt
│   └── S1-running-config.txt
├── docs/
│   ├── addressing-plan.md
│   ├── design-review.md
│   ├── device-inventory.csv
│   ├── topology-analysis.md
│   └── verification-checklist.md
└── create-and-push.ps1
```

The `configs/` folder contains the saved router and switch CLI configurations. The `docs/` folder has the detailed addressing plan, topology analysis, design notes, and verification checklist.

---

**Suggested repository:** `cisco-packet-tracer-bonalbo-branch-network`  
**Project title:** Cisco Packet Tracer Project: Bonalbo Branch Network Infrastructure
