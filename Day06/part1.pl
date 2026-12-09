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

my @corners = grep { $graph->degree($_) == 2 } $graph->vertices();

# find vertex with same distance to each corner
VERTEX: foreach my $i ($graph->vertices()) {
	my $dist;
	foreach my $j (@corners) {
		my @path = $graph->SP_Dijkstra($i, $j);
		unless (defined($dist)) { $dist = scalar(@path); }
		next VERTEX unless ( $dist == scalar(@path) );
	}
	print "Solution: $i\n";
	last;
}
