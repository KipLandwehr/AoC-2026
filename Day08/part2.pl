#!/usr/bin/perl
use warnings;
use strict;

my $debug = 0;
my $solution;

my $seed = (split ' ', <>)[-1];
my $passStart = (split ' ', <>)[-1];
my $passLen = (split ' ', <>)[-1];

$passStart += 100000000000000;

foreach my $i (0..$passLen-1) {
	$solution .= getChar($passStart+$i);
}

# Print solution
print "Solution: $solution\n";

sub getChar {
	my $c = shift;
	print "getChar($c)\n" if ($debug > 0);
	my $targetIdx = $c - 1;
	return substr($seed, $targetIdx, 1) if ($targetIdx < length($seed));

	my $strLen = length($seed);
	my $iter;
	for ($iter=1 ; $strLen < $c ; $iter++) {
		$strLen += $iter;
		print "\t\tIter $iter, Len $strLen\n" if ($debug > 1);
	}
	# $iter is now one more than the number of iterations *completed*, so decrement it for my sanity
	--$iter;

	# the iter number is the number of characters appended in the last expansion
	# ie. iter=6 added 6 chars
	# those 6 chars would have been the reverse of the substr from char 6 through 11

	# find the relative index of $c within the most recently appended expansion
							# target "c" is character 25 for these notes
	my $expStartChar = ($strLen - $iter) + 1;	# char21 == len26 - iter6 + 1
	my $tarRelChar = ($c - $expStartChar) + 1;	# rel5 == c25 - char21 + 1

	# calculate real index of the *source* for the target index
	my $prevChar = ($iter + $iter) - $tarRelChar;
	if ($debug > 0) {
		print "\tlen $strLen\n";
		print "\titer $iter\n";
		print "\texpStart $expStartChar\n";
		print "\ttarRel $tarRelChar\n";
		print "\tprevChar $prevChar\n";
	}
	return getChar($prevChar);
}
