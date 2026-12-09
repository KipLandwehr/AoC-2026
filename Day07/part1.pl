#!/usr/bin/perl
use warnings;
use strict;

my $debug = 0;
my $total = 0;

my %located;
my %offset;
my %between;

while (<>) {
	chomp;
	if (/^(\w+) is at (\d+),(\d+)$/) {
		$located{$1} = [$2, $3];
	}
	if (/^(\w+) is ([+-]\d+),([+-]\d+) from (\w+)$/) {
		$offset{$1} = [$2, $3, $4];
	}
	if (/^(\w+) is between (\w+) and (\w+)$/) {
		$between{$1} = [$2, $3];
	}
}

my ($x, $y) = getCoords("SHOVEL");

# Print solution
print "Solution: $x,$y\n";

sub getCoords {
	my $target = shift;
	if (defined($located{$target})) {
		return @{$located{$target}};
	}
	elsif (defined($offset{$target})) {
		# get deltas and reference
		my ($dx, $dy, $r) = @{$offset{$target}};
		# get reference coordinates
		my ($rx, $ry) = getCoords($r);
		# calculate x and y
		my $x = $rx + $dx;
		my $y = $ry + $dy;

		# record as located and remove from offset hash
		$located{$target} = [$x, $y];
		delete $offset{$target};

		return @{$located{$target}};
	}
	elsif (defined($between{$target})) {
		# get reference points
		my ($r1, $r2) = @{$between{$target}};
		# get ref coordinates
		my ($r1x, $r1y) = getCoords($r1);
		my ($r2x, $r2y) = getCoords($r2);
		# calculate midpoint
		my $x = ($r1x + $r2x) / 2;
		my $y = ($r1y + $r2y) / 2;

		# record as located and remove from between hash
		$located{$target} = [$x, $y];
		delete $between{$target};

		return @{$located{$target}};
	}
	else {
		die "Unknown location: $target\n";
	}
}
