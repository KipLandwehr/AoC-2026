#!/usr/bin/perl
use warnings;
use strict;

my $debug = 0;
my $total = 0;

while (<>) {
	chomp;
	my $line = $_;
	my @input = split //, $line;
	my %charCounts;
	$charCounts{$_}++ for @input;
	my $uniqueCount = scalar keys %charCounts;

	# if all one character, then only 1 instruction is needed
	# also only need 1 instruction if all question marks and one other unique character
	if ($uniqueCount == 1 or ($uniqueCount == 2 and defined($charCounts{'?'}))) {
		if ($debug > 0) {
			print "1 : $line\n";
		}
		$total++;
		next;
	}

	# min possible instruction count is number of unique non-'?' chars
	my $possMin = ($charCounts{'?'}) ? $uniqueCount-1 : $uniqueCount;

	my $len = length $line;
	if ($possMin == $len) {
		$total += $possMin;
		next;
	}

	my $window = $possMin;
	SIZE: for ( ; $window < $len ; $window++) {
		foreach my $i (0..($window-1)) {
			my $c = $input[$i];
			for (my $t = $i+$window; $t < $len; $t += $window) {
				if ($c ne $input[$t]) {
					if ($c eq '?') {
						$c = $input[$t];
						next;
					}
					elsif ($input[$t] eq '?') {
						next;
					}
					else {
						# if we found non-matching characters, we need a larger window
						next SIZE;
					}
				}
			}
		}
		# if we make it here, all window positions have all matching chars or '?'
		last SIZE;
	}
	if ($debug > 0) {
		print "$window : $line\n";
	}
	$total += $window;
}

# Print solution
print "Solution: $total\n";
