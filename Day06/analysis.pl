#!/opt/homebrew/bin/perl
use warnings;
use strict;
use Graph;

my $debug = 0;
my $total = 0;

my %graphOpts = (
	undirected => 1
);

my $graph = Graph->new(%graphOpts);

while (<>) {
	chomp;
	my ($node, $neighStr) = split /-/;
	my @neigh = split /,/, $neighStr;

	foreach my $n (@neigh) {
		$graph->add_weighted_edge($node, $n, 1);
	}
}

my $nodeCount = $graph->vertices();
print "Node count: $nodeCount\n";

my @orphans = grep { $graph->degree($_) == 0 } $graph->vertices();
my @leaves = grep { $graph->degree($_) == 1 } $graph->vertices();
my @corners = grep { $graph->degree($_) == 2 } $graph->vertices();
my @edges = grep { $graph->degree($_) == 3 } $graph->vertices();
my @interior = grep { $graph->degree($_) == 4 } $graph->vertices();

print "Orphan count: ", scalar(@orphans), "\n";
print "Leaf count: ", scalar(@leaves), "\n";
print "Corner count: ", scalar(@corners), "\n";
print "Edge count: ", scalar(@edges), "\n";
print "Interior count: ", scalar(@interior), "\n";

# find distances between corners
foreach my $i (@corners) {
	print "Corner $i:\n";
	foreach my $j (@corners) {
		next if ($i == $j);
		my @path = $graph->SP_Dijkstra($i, $j);
		print "\t$j: ", scalar(@path)-1, "\n";
	}
}

