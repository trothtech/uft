#!/bin/sh
# Copyright 2026 Richard M. Troth, all rights reserved. <plaintext>
#
#         Name: rpeek (shell script), rpeek.sh, peek
#               "peek" at a file sent via UFT without receiving first
#         Date: 2026-05-28 (Thu) Cedarville
#
#    Variables: Z - basename of this script for reporting
#               U - username of the person running this script
#               D - UFT spool directory for this user       UFT_SPOOLDIR
#               S - spool file of interest
#

#
# get basename of this script for reporting
Z=`basename "$0"`

#
# prime the options and type override variables
RPK_OPTS=""
RPK_TYPE=""

#
# parse arguments and options
while [ ! -z "$*" ] ; do
    case "$1" in
        --vers*)
            exec sf --version
            ;;
        --verb*|-v)
            RPK_OPTS="$RPK_OPTS --verbose"
            ;;
        --text|--ascii|-a|-t)
            RPK_OPTS="$RPK_OPTS --text"
            RPK_TYPE="A"
            ;;
        --binary|--image|-i|-b)
            RPK_OPTS="$RPK_OPTS --binary"
            RPK_TYPE="I"
            ;;
        -*)
            echo "$0: unrecognized option '$1'"
            exit 1
            ;;
        *)
            break
            ;;
    esac
    shift
done

#
# some environments have a non-POSIX side:
case `uname -s` in
    VM/ESA|z/VM) # this section depends on the VM/CMS implementation
        echo "+ cms ' receive $* ' "
                cms " receive $* "
        exit $?
        ;;
    OS/390)
        echo "$Z: operation not supported on MVS" 1>&2
        exit 1
        ;;
esac

#
# get username to know which UFT spool space sub-directory to use
U=`id | awk -F\( '{print $2}' | awk -F\) '{print $1}'`
if [ -z "$U" ] ; then U=$USER ; fi
if [ -z "$U" ] ; then U=$USERNAME ; fi

#
# here's hoping that per-user sub-dir does in fact exist
D=/usr/spool/uft/$U
if [ -n "$UFT_SPOOLDIR" ]; then D="$UFT_SPOOLDIR"; fi
mkdir -m 0700 "$D" 2> /dev/null
if [ ! -d "$D" ] ; then D=/usr/spool/uft/$U ; fi
mkdir -m 0700 "$D" 2> /dev/null
if [ ! -d "$D" ] ; then D=/var/spool/uft/$U ; fi
mkdir -m 0700 "$D" 2> /dev/null
if [ ! -d "$D" ] ; then D=C:/ProgramData/uft/$U ; fi
mkdir -m 0700 "$D" 2> /dev/null
if [ ! -d "$D" ] ; then
    echo "$Z: UFT configuration problem: no spool directory" 1>&2
    exec ls -ld "$D" ; fi        # 'ls' here throws an informative error
UFT_SPOOLDIR="$D"

#
# clean-up the spool ID .. four digits for history and consistency
S="$1"
if [ -z "$S" ] ; then S=1 ; fi
S=`echo "0000$S" | awk '{print substr($0,length($0)-3,4)}'`

#
# create a temporary workspace and go there
RPK_TEMP=/tmp/$$.d
mkdir $RPK_TEMP
cd $RPK_TEMP

#
# extract the metadata and load it into this shell
grep -v '^#' $D/$S.cf | awk '{print "UFT_" $0}' | grep -v '=$' \
    | grep -v '`' | grep -v ';' | grep -v '(' | grep -v ')' \
    | grep -v '^$' > .set
RC=$? ; if [ $RC -ne 0 ] ; then cd / ; rm -rf $RPK_TEMP ; exit $RC ; fi
. $RPK_TEMP/.set
rm .set


set | grep '^UFT_'

yes | rm -rf $RPK_TEMP
exit





#
# report and receive
echo "$Z: receiving UFT file $S as '$T'"

#
# be selective about canonization
case "$UFT_TYPE" in
    a*|A*|t*|T*)                # "ASCII" or plain text
        # command line options can override
        if [ "$RPK_TYPE" = "I" ] ; then
#     echo "cat $D/$S.df > $T"
            cat $D/$S.df > $T ; else
#     echo "cat $D/$S.df | sed 's#\r$##' > $T"
            cat $D/$S.df | sed 's#\r$##' > $T ; fi
        RC=$?
        ;;
    n*|N*)                      # IBM NETDATA (convert to plain text)
        uftcndd $RPK_OPTS $D/$S.df > $T
        RC=$?
        ;;
    *)                          # all others treat as binary
        # command line options can override
        if [ "$RPK_TYPE" = "A" ] ; then
#     echo "cat $D/$S.df | sed 's#\r$##' > $T"
            cat $D/$S.df | sed 's#\r$##' > $T ; else
#     echo "cat $D/$S.df > $T"
            cat $D/$S.df > $T ; fi
        RC=$?
        ;;
esac
#echo "RC $RC"
if [ $RC -ne 0 ] ; then yes | rm -rf $RPK_TEMP ; exit $RC ; fi



#
# clean-up when done
yes | rm -rf $RPK_TEMP

exit

# some example UFT file attributes:
UFT_REMOTE=''                           # the sending user@host if available
UFT_SIZE='36K'                          # estimated size reported by sender
UFT_FROM='ltroth3'                      # sending user per the FILE command
UFT_USER='rmt'                          # intended recipient
UFT_TYPE='I'                            # text? binary? or something else?
UFT_NAME='uftcreqs.tar'                 # the name of the file, if available
UFT_DATE='2024-04-19 20:22:31 GMT'      # date stamp on the file being sent
UFT_RECFM='F'                           # record format, if applicable
UFT_LRECL='512'                         # record length, if applicable

UFT_AUTH=-
UFT_PROT=U:RW,G:R,W:R
UFT_XDATE=1778706330
UFT_XPERM=100644


