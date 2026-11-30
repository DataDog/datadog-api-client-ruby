#!/usr/bin/env bash
function finish {
    rm -rf failed.txt
}
trap finish EXIT

bundle install

if [ "$RECORD" == "none" ]; then
    bundle exec cucumber --retry 1
    CUCUMBER_RESULT=$?
else
    bundle exec cucumber
    CUCUMBER_RESULT=$?
fi

exit "$CUCUMBER_RESULT"
