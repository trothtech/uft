# UFT Batch Mode

It is sometimes helpful to use a batch file of sorts with UFT.
Think of this as an offline mode of the UFT protocol.

Files sent by others can be retrieved in batch format
where they would normally be received in their original form,
and batch formatted files can be re-directed or forwarded as needed.

## A UFT "batch file"

Batch mode UFT looks visually just like online UFT
except that the `DATA` command is a marker and not an actual command.

A UFT batch file must contain the following UFT commands,
with optional metadata commands, then a `DATA` command,
followed by the payload.

* FILE size from auth
* USER recipient
* TYPE type
* META metadata, multiple lines
* DATA
* payload (the body of the file)

The `DATA` command here has no "burst size".
It simply indicates the end of instructions and the start of the file body.

In batch mode, there is no use of `EOF`, `ABORT`, or `QUIT`.

`FILE` must be the first command in a UFT batch file.

`USER` should follow `FILE` and indicatesthe intended recipieint.
Note that the recipieint can be overridden by batch processing tools.

`TYPE` should follow `USER`.
This `TYPE` command is exactly the same as its online counterpart.

The `META` command, including all meta statements, must follow `TYPE`.
The same `META` statements are allowed in batch mode as are allowed
in online mode.

`DATA` should come next, delivering the file contents.
There can be only *one* `DATA` statements in batch mode.

## UFT Supplemental Commands

The following UFT online commands are not allowed in batch mode.

* CPQ
* MSG
* AGENT
* HELP
* NOOP
* EOF
* ABORT
* QUIT

## UFT Response Codes

Since a batch file is a static entity,
there is no concept of response codes in the context of the batch file.
Programs which convey a UFT batch file to/from online operation
will recognize and respond appropriately to UFT response codes.

## Example Batch File

An example UFT batch file might look like ...

    FILE 15 sender@127.0.0.1 -
    USER targuser
    TYPE A
    NAME sample.txt
    META DATE 2026-09-23 23:14:52 EST
    META XDATE 1790205292
    DATA
    this R a test\\r\\n

That last line is the actual file. <br/>
`sender` is the sending user. `targuser` is the recipient.
In this case the sending host is the IPv4 local address (127.0.0.1).
"15" is the estimated size of the payload (an exact match in this example).
The dash is a place holder for the authentication token, which would be
conditionally supplied by the tool which processes this file.

Everything following `DATA` to the end of the batch file
is taken as-is, byte-for-byte, as the canonized payload,
here type A for Internet plain text.

## Batch Tools

There are two commands in the implementation for handling UFT batch:

* `uftxdspl` for retrieving a sent file in batch format
* `uftctcp2` for sending a batch file to an online UFT server


