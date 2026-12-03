#!/usr/bin/perl
use warnings;
use strict;

my $debug = 0;
my $total = 0;

my @input;

while (<>) {
	chomp;
	my @line = split //, $_;
	push @input, \@line;
}

for (my $row = 0 ; $row < @input ; $row++) {
	for (my $col = 0 ; $col < @{$input[$row]} ; $col++) {
		print "Checking coord ($row, $col)\n" if ($debug > 1);
		$total += countSquares($row, $col) if ($input[$row][$col] eq '#');
	}
}

# Print solution
print "Solution: $total\n";

sub countSquares {
	my ($sr, $sc) = @_;
	my $r = $sr + 1;
	my $c = $sc + 1;

	print "Entered sub at coord ($sr, $sc)\n" if ($debug > 0);

	my $count = 0;

	while ($r < @input and $c < @{$input[$r]}) {
		$count++ if ($input[$r][$c] eq '#' and $input[$sr][$c] eq '#' and $input[$r][$sc] eq '#');

		++$r;
		++$c;
	}

	return $count;
}
