# Chaffing and Winnowing

UFT protocol can easily be coaxed into "chaffing and winnowing".
But what exactly is chaffing and winnowing?

Renown cryptographer Ron Rivest proposed "chaffing" as a way to foster
privacy without necessarily using crypgography. Webster's defines chaff
as "something comparatively worthless" and Rivest's proposal suggests
dummy data to be transmitted alongside a real message. The recipient
must separate the "wheat" from the chaff, thus winnowing the traffic.

When combined with encryption (e.g., SSL/TLS), chaffing in UFT may
improve security by making brute force decryption more difficult.

## Chaffing in UFT

UFT does not implement chaffing and winnowing as described by Rivest's
proposal, but in the context of SSL encryption any additional information
makes brute force decipherment more difficult for an attacker.

UFT has two formally supported modes where chaff can be introduced:
comments and no-op commands. Both of these are fully supported in the
protocol, were conceived apart from data protection, and have been
implemented from the very begining. They work for any otherwise
standard transaction.

## Chaffing using Comments

UFT allows comments which are ignored by the receiver. <br/>
A UFT comment begins with either a hash symbol `#` (widely recognized
in Unix) or an asterisk `*` (common in mainframe environments).
Comments are terminated with end-of-line (CR/LF). Comments are not
acknowledged by the receiving server; they are simply discarded.

UFT clients send comments (either form) as a means of providing
debugging info or similar tracking data. A UFT comment can contain any
printable text, even a limited number of unprintable characters such as tabs.

## Chaffing using No-Operation Commands

The NOOP (or NOP) statement is a proper command, meaning that it must
result in a 200-series response from the UFT server, meaning "success".
The arguments to a `NOOP` are ignored and can contain the same content
as a comment. UFT clients can send any number of NOOP commands with all
parameters or arguments being ignored by the server. Yet the command
itself must be acknowledged.

Since everything after the verb is discarded, it provides a
good place for arbitrary content, or chaff. The difference between
chaffing with NOOP and chaffing with comments is that NOOP requires
acknowledgement. Whether server acknowledgement is wanted or not
is a decision for the chaffer.

This means of chaffing is less structured than Rivest's,
but it does not require a key or table or shift of the protocol.

## Winnowing in UFT

Removing chaff from a UFT transaction is automatic. <br/>
Any properly designed UFT server will silently discard all comments
and will correctly acknowledged `NOOP` commands. This chaff is naturally
removed as part of the transaction. This is true for all UFT implementations
going back decades. No change is required on the server side.

It *does* make sense to carry the transaction over an encrypted channel,
whether SSL/TLS or using a proxy program for a tunneled connection.
When a UFT transaction with chaffing is wrapped in encryption,
the whole thing is more difficult for an attacker to crack.

## References

https://en.wikipedia.org/wiki/Chaffing_and_winnowing

https://www.merriam-webster.com/dictionary/chaff


