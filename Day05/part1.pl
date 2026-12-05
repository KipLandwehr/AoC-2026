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
foreach my $i (0 .. @buttons-1) {
	foreach my $j (0 .. @buttons-1) {
		foreach my $k (0 .. @buttons-1) {
			my $display = 0;
			$display = eval $buttons[$i];
			$display = eval $buttons[$j];
			$display = eval $buttons[$k];
			print "$display: $origButtons[$i]$origButtons[$j]$origButtons[$k]\n" if ($debug > 1);
			$values{$display}++;
		}
	}
}

foreach my $k (sort { $a <=> $b } keys %values) {
	print "$k\n" if ($debug > 0);
	$total += $k;
}

# Print solution
print "Solution: $total\n";
