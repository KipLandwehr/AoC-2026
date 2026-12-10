#!/usr/bin/perl
use warnings;
use strict;

my $debug = 0;
my $total = 0;

my $seed = (split ' ', <>)[-1];
my $passStart = (split ' ', <>)[-1];
my $passLen = (split ' ', <>)[-1];

my $str = $seed;

for (my $n = 1; length($str) < $passStart+$passLen; $n++) {
	$str .= reverse substr($str, $n-1, $n);
}

# Print solution
print "Solution: ", substr($str, $passStart-1, $passLen), "\n";
