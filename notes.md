vpc 
ipv6 vs ipv4
encryption
tennancy -> dedicated(EC2 created on dedicated physical server), default
______________________________________________________________
encrytion -> monitoring, enforced

Suppose you have:

EC2 A  ------------> EC2 B

Without encryption:

EC2 A ---- Plain IP packets ----> EC2 B

With VPC encryption enabled (on supported traffic):

EC2 A == Encrypted IP packets ==> EC2 B

The applications can still be using HTTP or another protocol. The network encrypts the packets while they're in transit.

For VPC encryption in transit, the encryption is performed by AWS infrastructure (the Nitro System and supporting networking components) for supported traffic. Your EC2 application typically sends normal network packets, and AWS transparently encrypts and decrypts them as they traverse the network.

HTTPS/TLS: The client and server applications (or a load balancer terminating TLS) encrypt and decrypt the data.
VPC encryption in transit: AWS infrastructure (such as the Nitro System for supported traffic) transparently encrypts and decrypts the network packets.
VPN/IPsec: The VPN gateways, routers, or operating systems perform the encryption and decryption.
__________________________________________________________
what is vpc endpoints

A VPC Endpoint is a private connection between a VPC and supported AWS services that enables traffic to remain within the AWS network, eliminating the need for an Internet Gateway, NAT Gateway, or public IP for those service connections.


DNS options
Info
Enable DNS hostnames
Enable DNS resolution

DNS Resolution answers: "Can I convert amazon.com into an IP address?"
DNS Hostnames answers: "Does my EC2 instance itself have a DNS name that other resources can use instead of its IP?"


To do:
encrytion
IPAM IP pool
attache secondary cidr block and create subnet there
data source to get available region
AWS main route table created by VPC

Ingress (Internet → ALB → ECS): ❌ No NAT.
Egress (Private ECS → Internet): ✅ NAT (unless the destination is an AWS service that you access through a VPC Endpoint).

_______________________________________________

VPC
subnet
route table
NAT gateway
internet gateway
data source
modules
wrapper
input output variables

data sources
state file
AWS provided soures
create our own data source to get existing resources details


___________________________________________________________

git rm -r --cached filename
git reset --soft branch-name, hard, mixed
git rebase