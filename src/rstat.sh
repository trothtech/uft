#!/bin/sh
# Copyright 2025, 2026 Richard M. Troth, all rights reserved. <plaintext>
#
#         Name: rstat (shell script), rstat.sh
#               'stat' files in the user's UFT "receive pool"
#       Author: Rick Troth, Cedarville, Ohio, USA
#         Date: 2025-08-06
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
# some environments have a non-POSIX side:
case `uname -s` in
    VM/ESA|z/VM) # this section depends on the VM/CMS implementation
        cms " pipe rstat | > /tmp/$$.rstat "
        RC=$? ; if [ $RC -eq 0 ] ; then cat /tmp/$$.rstat ; RC=$? ; fi
        rm -f /tmp/$$.rstat
        exit $RC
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
# clean-up the spool ID .. four digits for historical reasons
S="$1"
if [ -z "$S" ] ; then S=1 ; fi
S=`echo "0000$S" | awk '{print substr($0,length($0)-3,4)}'`

#
# extract the metadata and load it into this shell
grep -v '^#' $D/$S.cf | awk '{print "UFT_" $0}' | grep -v '=$' \
    | grep -v '`' | grep -v ';' | grep -v '(' | grep -v ')' \
    | grep -v '^$' > /tmp/$$.set
RC=$? ; if [ $RC -ne 0 ] ; then rm -f /tmp/$$.set ; exit $RC ; fi
. /tmp/$$.set
rm /tmp/$$.set

set | grep '^UFT_'

exit

# some example UFT file attributes:
UFT_REMOTE=''                           # the sending user@host if available
UFT_SIZE='36K'                          # estimated size reported by sender
UFT_FROM='ltroth3'                      # sending user per the FILE command
UFT_USER='rmt'                          # intended recipient
UFT_TYPE='I'                            # text? binary? or something else?
UFT_NAME='uftcreqs.tar'                 # the name of the file, if available
UFT_DATE='2024-04-19 20:22:31'          # date stamp on the file being sent
UFT_RECFM='F'                           # record format, if applicable
UFT_LRECL='512'                         # record length, if applicable


