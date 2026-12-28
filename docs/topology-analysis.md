# Extracted Topology Analysis

This document records what I found in the submitted `.pkt` file and how the public portfolio copy is organized.

## Packet Tracer document

- Internal document root: `PACKETTRACER5`
- Saved Packet Tracer version: `8.2.1.0118`
- Devices in the saved topology: 19
- Wired link records: 10
- Departmental VLANs: 10, 20, and 30

## Devices

| Name | Packet Tracer model | Function |
|---|---|---|
| R 1 | Cisco 2911 | Router and DHCP server |
| S1 | Cisco 2960-24TT | Access switch |
| PC 1, PC 2, PC 3 | PC-PT | Department desktops |
| Printer 1, Printer 2, Printer 3 | Printer-PT | Department printers |
| Access Point 1, 2, 3 | AccessPoint-PT | Department wireless access |
| Laptop 1, 2, 3, 4 | Laptop-PT | Wireless clients |
| Smartphone 1 | SMARTPHONE-PT | Admin / IT wireless client |
| Tablet 1, Tablet 2 | TabletPC-PT | Finance / HR and Customer Service wireless clients |
| Power Distribution Device0 | Power Distribution Device | Physical workspace power device |

## Physical cabling

| Switch port | Remote device | Remote port | VLAN / purpose |
|---|---|---|---|
| Fa0/1 | R 1 | Gi0/0 | 802.1Q trunk carrying VLANs 10, 20, and 30 |
| Fa0/2 | PC 1 | FastEthernet0 | VLAN 10 |
| Fa0/3 | Printer 1 | FastEthernet0 | VLAN 10 |
| Fa0/4 | Access Point 1 | Port 0 | VLAN 10 |
| Fa0/5 | PC 2 | FastEthernet0 | VLAN 20 |
| Fa0/6 | Printer 2 | FastEthernet0 | VLAN 20 |
| Fa0/7 | Access Point 2 | Port 0 | VLAN 20 |
| Fa0/8 | PC 3 | FastEthernet0 | VLAN 30 |
| Fa0/9 | Printer 3 | FastEthernet0 | VLAN 30 |
| Fa0/10 | Access Point 3 | Port 0 | VLAN 30 |

## Router configuration found in the submitted file

The original saved router configuration had these Layer 3 subinterfaces:

```text
interface GigabitEthernet0/0.10
 encapsulation dot1Q 10
 ip address 192.168.1.1 255.255.255.192
interface GigabitEthernet0/0.20
 encapsulation dot1Q 20
 ip address 192.168.1.65 255.255.255.192
interface GigabitEthernet0/0.30
 encapsulation dot1Q 30
 ip address 192.168.1.129 255.255.255.192
```

The original router had one DHCP pool per subnet. I renamed the pools for clarity, excluded the three gateway addresses, and removed the inconsistent DNS options that pointed at gateway addresses where no DNS service was configured.

## Switch configuration found in the submitted file

- Fa0/1 was configured as a trunk.
- Fa0/2–Fa0/4 were assigned to VLAN 10.
- Fa0/5–Fa0/7 were assigned to VLAN 20.
- Fa0/8–Fa0/10 were assigned to VLAN 30.
- VLANs 10, 20, and 30 existed, but the original VLAN names were generic.

The public copy names each VLAN, restricts the trunk, enables DHCP snooping, adds PortFast and BPDU Guard to endpoint ports, and shuts down the unused switch ports.

## Wireless configuration found

- Access Point 1 advertises `Admin`.
- Access Point 2 advertises `Finance`.
- Access Point 3 advertises `Customer services`.
- The saved client profiles identify seven wireless clients across the three departmental SSIDs.

The original wireless PSKs were replaced in the public copy with demo-only values. Those placeholders are not suitable for a production network.

## Routing interpretation

The three departmental networks are directly connected to R1 through the three router subinterfaces. The saved configuration does not contain a static route, dynamic routing protocol, WAN uplink, or default route. Inter-VLAN routing is therefore provided locally by the router-on-a-stick configuration; Internet or headquarters connectivity is outside this lab's current scope.

## Evidence limits

The device count, wired link count, router configuration, switch configuration, VLAN table, and saved wireless profile values were read from the submitted file's internal XML. The XML does not contain a live query of every DHCP binding. In particular, the individual DHCP lease addresses for wired PCs and printers are not recorded in the saved snapshot, so this report does not invent those values.