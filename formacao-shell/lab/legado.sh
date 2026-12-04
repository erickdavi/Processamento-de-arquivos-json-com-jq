#!/usr/bin/env bash
grep -E '^5[0-9]{2} ' -- "$1" | wc -l
