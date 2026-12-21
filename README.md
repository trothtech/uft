# UFT

Unsolicited File Transfer

Here, "unsolicited" does not mean "unwanted"
but rather that the recipient did not fetch the file
and the sender might not have sign-on credentials on the target host.

UFT is sometimes expanded to "Universal File Transfer",
a name with less baggage. There is also the title "Sender-Initiated
File Transfer" or SIFT, which usually refers to an offline or batch
variant of UFT protocol.

## The Protocol and the Project

This repository holds markdown documents which attempt to describe
UFT protocol. It also has runnable code, two unique implementations.
The repository has both POSIX and VM/CMS components.

## UFT and NJE

UFT was created to do over direct TCP/IP what was traditionally done
using IBM NJE protocol. But UFT is a from-scratch development without
any of the overhead in NJE. In particular, the client and server are
independent programs. You can run a UFT client program without needing
the UFT server locally. And you can, of course, run a UFT server
without having to install the client, if that suits your needs.

* UFT implementations are native to the platform. <br/>
(C for Unix, Linux, Windows, Mac; Rexx and Pipelines for VM/CMS)
Plus, IBM integrated UFT with RSCS and VM TCP/IP.

* There is no store-and-forward. <br/>
(Thus there is no need for layered additional topology.)
More secure than (e.g.) NJE because of end-to-end encryption.

This is not to say that one cannot forward stored UFT traffic.
The point is that UFT does not *require* capturing a file in flight
before it can be conveyed to its destination.

* UFT works behind NAT. <br/>
UFT clients can connect to any "outside" UFT server.

* UFT is automatable. <br/>
Commands allow for easy scripting, e.g., via `cron` or similar.

* There is no master node. <br/>
Every UFT instance is fully independent.

* UFT protocol can be proxied or tunneled. <br/>
That is, it can be carried over other channels
when TCP/IP connectivity is inhibited or firewalled.

## UFT for POSIX Systems

The POSIX (Unix, Linux, and other Unix-like systems)
source is in the `src` directory.

The usual sequence of steps to build UFT on a POSIX system is ...

    ./configure
    make
    make install
    make clean

The `configure` script is not very sophisticated.
The only option it takes is `--prefix`.

The `sf` UFT client command sends files to UFT servers. <br/>
Use either "-a" for plain text files or "-i" for binary files.

Files received by the UFT server are held in a sort of "delivery dock"
for disposition by the target user. There are two commands: `rls`
to list files waiting on the dock, and `rcv` to receive selected files.

## UFT for VM/CMS

UFT mimics the operation of IBM's RSCS and other IBM mainframe
file transfer networking (specifically NJE). So naturally, there is a
VM/CMS implementation of UFT. The VM/CMS implementation was not
originally maintained in this project but is now included in this new home.

See the `cms` directory.

The VM/CMS UFT implementation is intended to work with existing
commands and utilities on the VM/CMS system. `rdrlist` and `receive`
remain unchanged. There is a UFT-enabled `sf` command which can be used
in place of stock `sendfile`.

## Download

Pre-compiled and otherwise runnable packages are available from

http://www.casita.net/pub/uft/


