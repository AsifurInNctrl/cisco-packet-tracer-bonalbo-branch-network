# Addressing and VLAN Plan

All departmental networks use a `/26` prefix (`255.255.255.192`). The parent allocation is `192.168.1.0/24`.

| Department | VLAN | Subnet | Gateway | DHCP pool | Broadcast |
|---|---:|---|---|---|---|
| Admin / IT | 10 | `192.168.1.0/26` | `192.168.1.1` | `ADMIN_IT_POOL` | `192.168.1.63` |
| Finance / HR | 20 | `192.168.1.64/26` | `192.168.1.65` | `FINANCE_HR_POOL` | `192.168.1.127` |
| Customer Service | 30 | `192.168.1.128/26` | `192.168.1.129` | `CUSTOMER_SERVICE_POOL` | `192.168.1.191` |
| Future expansion | — | `192.168.1.192/26` | — | — | `192.168.1.255` |

R1 excludes the first address in each departmental subnet because it is assigned to the router subinterface and used as the default gateway. The three departmental subnets are directly connected to R1.

## Saved wireless-profile addresses

These are values stored in the Packet Tracer file's current wireless profiles, not a real-time DHCP lease table.

| Endpoint | Subnet | Saved IP | Gateway |
|---|---|---|---|
| Laptop 1 | VLAN 10 | `192.168.1.4` | `192.168.1.1` |
| Smartphone 1 | VLAN 10 | `192.168.1.5` | `192.168.1.1` |
| Tablet 1 | VLAN 20 | `192.168.1.68` | `192.168.1.65` |
| Laptop 2 | VLAN 20 | `192.168.1.69` | `192.168.1.65` |
| Laptop 3 | VLAN 20 | `192.168.1.70` | `192.168.1.65` |
| Laptop 4 | VLAN 30 | `192.168.1.130` | `192.168.1.129` |
| Tablet 2 | VLAN 30 | `192.168.1.131` | `192.168.1.129` |

PCs and printers are configured as DHCP clients, but their leased host addresses are not present in the saved XML snapshot.