# Verification Checklist

Complete these checks after opening `Bonalbo_Branch_Network_Cisco_Packet_Tracer.pkt` in Cisco Packet Tracer.

## 1. Router checks (R1)

- [ ] `show ip interface brief` — confirm Gi0/0 and subinterfaces .10, .20, and .30 are up/up.
- [ ] `show running-config` — confirm the three dot1Q subinterfaces and DHCP pools.
- [ ] `show ip route` — confirm all three `/26` networks appear as directly connected routes.
- [ ] `show ip dhcp pool` — confirm one pool for each department.
- [ ] `show ip dhcp binding` — review active client leases after clients request DHCP.

## 2. Switch checks (S1)

- [ ] `show vlan brief` — confirm VLAN 10, 20, and 30 have the correct names and access ports.
- [ ] `show interfaces trunk` — confirm Fa0/1 is trunking and only VLANs 10,20,30 are allowed.
- [ ] `show ip dhcp snooping` — confirm snooping is enabled for VLANs 10,20,30 and Fa0/1 is trusted.
- [ ] `show spanning-tree interface fa0/2 detail` — confirm edge-port protections are enabled.
- [ ] Confirm Fa0/11–Fa0/24 and Gi0/1–Gi0/2 are administratively down.

## 3. Wired client checks

- [ ] Confirm PC 1, PC 2, PC 3, and all three printers use DHCP.
- [ ] Confirm each client receives an address in the subnet for its switch access VLAN.
- [ ] Ping the local default gateway from each department.

## 4. Wireless checks

- [ ] Replace the demo-only PSKs on each AP and its matching client profiles.
- [ ] Confirm Laptop 1 and Smartphone 1 join SSID `Admin`.
- [ ] Confirm Laptop 2, Laptop 3, and Tablet 1 join SSID `Finance`.
- [ ] Confirm Laptop 4 and Tablet 2 join SSID `Customer services`.
- [ ] Confirm each wireless client receives a DHCP address from the matching `/26` subnet.

## 5. Inter-VLAN checks

- [ ] From VLAN 10, ping the VLAN 20 gateway `192.168.1.65`.
- [ ] From VLAN 20, ping the VLAN 30 gateway `192.168.1.129`.
- [ ] From VLAN 30, ping the VLAN 10 gateway `192.168.1.1`.
- [ ] Test endpoint-to-endpoint communication across VLANs, not only gateway reachability.

## 6. Expected design boundaries

- [ ] Do not expect Internet reachability: no ISP/WAN, NAT, or default route is included.
- [ ] Do not expect DNS resolution: no DNS server is included in this version.
- [ ] Inter-VLAN traffic is permitted to satisfy the project requirement.