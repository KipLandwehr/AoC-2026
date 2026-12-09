#!/opt/homebrew/bin/perl
use warnings;
use strict;
use Graph;

my $debug = 0;
my $total = 0;

my @coord1;
my @coord2;
my @coord3;
my $target;

if ($ARGV[0] eq "test") {
	@coord1 = (11, 20);
	@coord2 = (10, 22);
	@coord3 = (12, 20);
	$target = 7;
}

if ($ARGV[0] eq "input") {
	@coord1 = (47, 30);
	@coord2 = (29, 59);
	@coord3 = (56, 35);
	$target = 2026;
}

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
#print "Corners: @corners\n";

my @sortedCorners = sort dist_from_TL @corners;
#print "Sorted Corners: @sortedCorners\n";

# corners sorted into the following indices ...
# 0 . . . 1
# . . . . .
# . . . . .
# . . . . .
# 2 . . . 3

my @leftCol = $graph->SP_Dijkstra($sortedCorners[0], $sortedCorners[2]);
my @rightCol = $graph->SP_Dijkstra($sortedCorners[1], $sortedCorners[3]);

die "Columns different heights\n" if ( scalar(@leftCol) != scalar(@rightCol) );

my @grid;
foreach my $i (0..@leftCol-1) {
	push @grid, [ $graph->SP_Dijkstra($leftCol[$i], $rightCol[$i]) ];
}

my %keyPts;
foreach my $i (0..@grid-1) {
	foreach my $j (0..@{$grid[$i]}-1) {
		if ($grid[$i][$j] == 1) {
			$keyPts{1} = [ $j, $i ];
		}
		if ($grid[$i][$j] == 2) {
			$keyPts{2} = [ $j, $i ];
		}
		if ($grid[$i][$j] == 3) {
			$keyPts{3} = [ $j, $i ];
		}
		if ($grid[$i][$j] == $target) {
			$keyPts{$target} = [ $j, $i ];
		}
	}
}

foreach my $k (sort {$a<=>$b} keys %keyPts) {
	print "$k: @{$keyPts{$k}}\n";
}

# ID 1 at 47,30.
# ID 2 at 29,59.
# ID 3 at 56,35.

# expected deltas, [X, Y]
# 1 to 2: [-18, 29]
# 1 to 3: [9, 5]
my @d1to2 = ( ($keyPts{2}[0]-$keyPts{1}[0]), ($keyPts{2}[1]-$keyPts{1}[1]) );
my @d1to3 = ( ($keyPts{3}[0]-$keyPts{1}[0]), ($keyPts{3}[1]-$keyPts{1}[1]) );
my @d1toTar = ( ($keyPts{$target}[0]-$keyPts{1}[0]), ($keyPts{$target}[1]-$keyPts{1}[1]) );
print "1 to 2: @d1to2\n";
print "1 to 3: @d1to3\n";
print "1 to $target: @d1toTar\n";



sub dist_from_TL {
    # $a and $b are automatically populated by Perl
    my @pathA = $graph->SP_Dijkstra($corners[0], $a);
    my @pathB = $graph->SP_Dijkstra($corners[0], $b);
    my $distA = scalar(@pathA);
    my $distB = scalar(@pathB);
    if ($distA < $distB) {
        return -1;
    }
    elsif ($distA > $distB) {
        return 1;
    }
    else {
        # Fallback to alphabetical order if lengths match
        return $a <=> $b;
    }
}
