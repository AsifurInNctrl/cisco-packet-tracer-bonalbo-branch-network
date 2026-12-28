CISCO PACKET TRACER PROJECT: BONALBO BRANCH NETWORK INFRASTRUCTURE
Cisco Packet Tracer | VLANs | Router-on-a-Stick | DHCP | Wireless LAN

PROJECT OVERVIEW
Created and documented using Cisco Packet Tracer 8.2.1.0118.
I designed and configured this branch-office network for Ridoine Company's proposed Bonalbo branch in Eastern Australia. I used one Cisco 2911 router and one Cisco 2960-24TT switch to connect Admin/IT, Finance/HR, and Customer Service/Reception. Each department has its own VLAN, IPv4 subnet, DHCP pool, and wireless access point. I enabled communication between departments using router-on-a-stick.

TOPOLOGY INVENTORY
- 1 Cisco 2911 router (R1)
- 1 Cisco 2960-24TT switch (S1)
- 3 AccessPoint-PT devices
- 3 PCs and 3 printers
- 4 laptops, 1 smartphone, and 2 tablets
- 1 Power Distribution Device
- 19 Packet Tracer devices total and 10 wired Ethernet links

IP ADDRESSING PLAN
Admin / IT: VLAN 10, 192.168.1.0/26, gateway 192.168.1.1, usable range 192.168.1.1-192.168.1.62, broadcast 192.168.1.63.
Finance / HR: VLAN 20, 192.168.1.64/26, gateway 192.168.1.65, usable range 192.168.1.65-192.168.1.126, broadcast 192.168.1.127.
Customer Service / Reception: VLAN 30, 192.168.1.128/26, gateway 192.168.1.129, usable range 192.168.1.129-192.168.1.190, broadcast 192.168.1.191.
Reserved: 192.168.1.192/26 for future use.
Subnet mask: 255.255.255.192. Each department subnet supports 62 usable host addresses.

ROUTING AND DHCP
R1 uses subinterfaces Gi0/0.10, Gi0/0.20, and Gi0/0.30 with 802.1Q tags 10, 20, and 30. Each subinterface is the default gateway for its VLAN. R1 provides a separate DHCP pool for each department and excludes the gateway address from dynamic allocation. The three subnets are directly connected, so no static or dynamic routing protocol is needed inside this one-router design.

SWITCH PORTS
Fa0/1 is the trunk to R1 Gi0/0. Fa0/2-Fa0/4 are Admin/IT VLAN 10. Fa0/5-Fa0/7 are Finance/HR VLAN 20. Fa0/8-Fa0/10 are Customer Service VLAN 30. The trunk is restricted to VLANs 10, 20, and 30.

WIRELESS NETWORKS
Admin SSID: Admin, Access Point 1, Laptop 1 and Smartphone 1.
Finance SSID: Finance, Access Point 2, Laptop 2, Laptop 3, and Tablet 1.
Customer Service SSID: Customer services, Access Point 3, Laptop 4, and Tablet 2.
The public Packet Tracer copy contains demo-only wireless PSK placeholders. Replace them on each AP and matching client before reuse.

IMPROVEMENTS IN THIS PORTFOLIO COPY
- Named the three VLANs for easier administration.
- Excluded the router gateway addresses from DHCP.
- Restricted the trunk to VLANs 10, 20, and 30.
- Enabled DHCP snooping and trusted only the router-facing trunk.
- Enabled PortFast and BPDU Guard on endpoint access ports.
- Administratively disabled unused switch ports.
- Added interface descriptions and explicitly enabled the router trunk interface.
- Removed DHCP DNS options that pointed clients at gateway addresses where no DNS service exists.
- Replaced the original wireless keys with demo-only placeholders for public sharing.

HOW I WOULD VERIFY THE LAB
On R1: show ip interface brief; show ip route; show ip dhcp pool; show ip dhcp binding.
On S1: show vlan brief; show interfaces trunk; show ip dhcp snooping.
On clients: ipconfig /all and ping the department gateways and hosts in other VLANs. Replace the demo wireless keys before testing wireless association.

VALIDATION NOTE
The edited file passed Packet Tracer-container authentication, decompression, XML parsing, and configuration checks. Live simulation, DHCP renewal, and ping tests were not run in this environment; complete those checks in Packet Tracer after opening the file.

SCOPE LIMITATIONS
The branch is modelled as an independent LAN. There is no WAN/ISP link, NAT, DNS server, VPN to headquarters, routing redundancy, or inter-department ACL policy. Inter-VLAN communication remains allowed to satisfy the project brief.

FILES
Bonalbo_Branch_Network_Cisco_Packet_Tracer.pkt - editable Packet Tracer project.
README.md - full project documentation.
assets/topology-overview.jpg - topology screenshot.
configs/ - R1 and S1 saved CLI configurations.
docs/ - addressing, design review, and verification notes.

PUBLISH TO GITHUB
The project is already in this repository. To publish local changes, install Git for Windows and GitHub CLI, run gh auth login, open PowerShell in this folder, and execute .\create-and-push.ps1.