#!/usr/bin/perl
use warnings;
use strict;

my $debug = 0;
my $total = 0;

my %vals = (
	'r' => 0,
	'o' => 1,
	'y' => 2,
	'g' => 3,
	'b' => 4,
	'v' => 5,
);

my $inLine = <>;
chomp $inLine;
my @input = split //, $inLine;

my $prev = 'r';
foreach my $c (@input) {
	if ($c eq $prev) {
		$total += 6;
	}
	else {
		my $steps = $vals{$c} - $vals{$prev};
		$steps += 6 if ( $steps < 0 );
		$total += $steps;
	}
	$prev = $c;
}

# Print solution
print "Solution: $total\n";
