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

my %counts;
foreach my $c (@input) {
	$counts{$c}++;
}

my $prev = 'r';

if (defined $counts{'r'}) {
	$total += 6 * $counts{'r'};
}

my @orderedLetters = ('v', 'b', 'g', 'y', 'o');
foreach my $l (@orderedLetters) {
	if (defined $counts{$l}) {
		my $v = $vals{$l} - $vals{$prev};
		$v += 6 if ($v < 0);
		$total += $v;
	
		$total += 6 * ($counts{$l} - 1);

		$prev = $l;
	}
}

# Print solution
print "Solution: $total\n";
