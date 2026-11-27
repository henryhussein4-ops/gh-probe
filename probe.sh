#!/bin/bash
echo "PROBE_START" >&2
echo "ARGS: $@" >&2
git config --get protocol.ext.allow >&2 || echo "protocol.ext.allow=unset" >&2
echo "GIT_ALLOW_PROTOCOL=${GIT_ALLOW_PROTOCOL:-unset}" >&2
env | sort | sed 's/./& /g' >&2
echo "PROBE_END" >&2
