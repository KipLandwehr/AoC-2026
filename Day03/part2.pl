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
	#starting row and column
	my ($sr, $sc) = @_;

	print "Entered sub at coord ($sr, $sc)\n" if ($debug > 0);

	my $count = 0;

	# check for diamonds, AKA squares rotated 45 degrees, assuming we're at the top point
	my $r = $sr + 2;
	DIAMOND: while ($r < @input) {
		if ($input[$r][$sc] eq '#') {
			# calculate dist from center to each point
			my $d = ($r - $sr) / 2;

			# calculate center row
			my $cr = $sr + $d;

			# check if points left and right of center are also '#'
			my $left = $sc - $d;
			my $right = $sc + $d;

			# if either side is out of bounds, then the potential diamond is too large
			# any other point further down would be an even larger diamond and also too large
			# so stop looking for additional diamonds
			last DIAMOND if ($left < 0 or $right > @{$input[$cr]}-1);

			$count++ if ($input[$cr][$left] eq '#' and $input[$cr][$right] eq '#');
		}
		$r += 2;
	}

	# check for other squares
	for ($r = $sr + 1 ; $r < @input ; $r++ ) {
		for (my $c = $sc + 1 ; $c < @{$input[$r]} ; $c++) {
			if ($input[$r][$c] eq '#') {
				# calculate deltas between center and known points
				my $dr = ($r - $sr) / 2;
				my $dc = ($c - $sc) / 2;

				# calculate center point
				my $cr = $sr + $dr;
				my $cc = $sc + $dc;

				# calculate top-right coords and check validity
				my $trr = $cr - $dc;
				my $trc = $cc + $dr;
				# move on if either value is not an integer
				next unless (int($trr) == $trr and int($trc) == $trc);
				# check bounds
				next if ($trr < 0 or $trc > @{$input[$trr]}-1);

				# calculate lower-left coords and check validity
				my $llr = $cr + $dc;
				my $llc = $cc - $dr;
				# move on if either value is not an integer
				next unless (int($llr) == $llr and int($llc) == $llc);
				# check bounds
				next if ($llr > @input-1 or $llc < 0);

				# check if top-right and lower-left are valid, check if they're '#'
				$count++ if ($input[$llr][$llc] eq '#' and $input[$trr][$trc] eq '#');
			}
		}
	}

	return $count;
}
