# Chaffing and Winnowing

UFT protocol can easily be coaxed into "chaffing and winnowing".
But what exactly is chaffing and winnowing?

Renown cryptographer Ron Rivest proposed "chaffing" as a way to foster
privacy without necessarily using crypgography. Webster's defines chaff
as "something comparatively worthless" and Rivest's proposal suggests
dummy data to be transmitted alongside a real message. The recipient
must separate the "wheat" from the chaff, thus winnowing the traffic.

## Chaffing in UFT

The proposed methods of chaffing in UFT are not as complete as Rivest's
proposal, but in the context of SSL encryption any additional information
makes brute force decipherment more difficult for an attacker.

UFT has two formally supported modes where chaff can be introduced:
comments and no-op commands. Both of these are fully supported
in the protocol, were conceived apart from data protection, and have
been implemented from the very begining.

## Chaffing using Comments

A hash-mark or pound-sign in UFT protocol introduces a comment. <br/>
This style comment is widely recognized by Unix developers.

An asterisk in UFT protocol introduces a comment. <br/>
This style comment is widely recognized by mainframe programmers.

UFT clients send comments (either form) as a means of providing
debugging info or similar tracking data. The UFT server discards
comments and does not process them, so a comment can include
arbitrary meaningless data, call it chaff.

## Chaffing using No-Operation Commands

The NOOP (or NOP) statement is a proper command, meaning that it
must result in a 200-series response from the UFT server. UFT clients
can send any number of NOOP commands with all parameters or arguments
being entirely ignored by the server. Yet the command itself must be
acknowledged.

Since everything after the verb is discarded, it provides a
good place for arbitrary content, or chaff. The difference between
chaffing with NOOP and chaffing with comments is that NOOP requires
acknowledgement. Whether server acknowledgement is wanted or not
is a decision for the chaffer.

## Winnowing

Chaff described here is automatically removed by all UFT implementations,
going back decades. No change is required. It *does* make sense to carry
the transaction via encrypted channel, whether SSL/TLS or using a proxy
program for a tunneled connection.

## References

https://en.wikipedia.org/wiki/Chaffing_and_winnowing

https://www.merriam-webster.com/dictionary/chaff


