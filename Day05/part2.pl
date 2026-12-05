#!/usr/bin/perl
use warnings;
use strict;

my $debug = 0;
my $total = 0;


my $input = <>;
chomp $input;
my @origButtons = split /\s+/, $input;

my @buttons;
foreach my $i (0 .. @origButtons-1) {
	my $b = $origButtons[$i];
	#print "$b\t";
	$b = substr($b, 1, -1);
	#print "$b\t";
	if ($b =~ /^\d$/) { $b = 'int($display.' . "$b)"; }
	elsif ($b =~ /^\/\d$/) { $b = 'int($display' . "$b)"; }
	elsif ($b =~ /^(\d)->(\d)$/) { $b = '$display =~ ' . "tr/$1/$2/r"; }
	elsif ($b eq "oct" ) { $b = 'sprintf("%o", $display)'; }
	elsif ($b eq "bksp" ) { $b = 'substr($display, 0, -1) or 0'; }
	else { $b = '$display' . "$b"; }
	#print "$b\n";
	$buttons[$i] = $b;
}

my %values;
findValues(0);

foreach my $k (sort { $a <=> $b } keys %values) {
	print "$k\n" if ($debug > 0);
	$total += $k;
}

# Print solution
print "Solution: $total\n";

sub findValues {
	my $value = shift;

	# if this value has already been recorded, return to caller
	return if (defined($values{$value}));

	# record the starting value
	$values{$value}++;

	foreach my $i (0..@buttons-1) {
		my $display = $value;
		$display = eval $buttons[$i];
		next if ($display > 9999);
		findValues($display);
	}
}
