#!/usr/bin/perl
use warnings;
use strict;

#use File::Basename qw(dirname);
#use Cwd qw(abs_path);
#use lib dirname(dirname abs_path $0);
#use My::AoC::Helper qw(coordValid getDirOffsetCoord getNeighbors wrapCoord);

my $debug = 0;
my $total = 1;

# Input separator
# $/ = "\n";

my @lines = qx(sort input | uniq -c | sort -r | tail -n 3);
foreach my $l (@lines) {
	my ($c, $v) = split ' ', $l;
	$total *= $v;
}

# Print solution
print "Solution: $total\n";
