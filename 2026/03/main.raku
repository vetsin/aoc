my @m = lines.map(*.comb);

sub is-hit($y, $x) {
    (@m[$y; $x] // '') eq '#'
}

my $i = 0;
# for every # in the grid
for (^@m X ^@m[0]) -> ($y, $x) {
    next unless is-hit($y, $x);

    # for each # to the right
    for (($x + 1) ..^ @m[$y].elems) -> $right-x {
        next unless is-hit($y, $right-x);
 
        my $side = $right-x - $x;
        my $bottom-y = $y + $side;
        next if $bottom-y >= @m.elems;
 
        next unless is-hit($bottom-y, $right-x);
        next unless is-hit($bottom-y, $x);

        $i++;
    }

}
say $i;

 
my @hits = (^@m X ^@m[0]).grep(-> ($y, $x) { is-hit($y, $x) });

my $i2 = 0;
for ^@hits.elems -> $a {
    my ($y, $x) = @hits[$a];
    for ($a + 1) ..^ @hits.elems -> $b {
        my ($y2, $x2) = @hits[$b];
        my $dy = $y2 - $y;
        my $dx = $x2 - $x;

        next unless $dx > 0 && $dy >= 0;
        
        next unless is-hit($y + $dx, $x - $dy);
        next unless is-hit($y2 + $dx, $x2 - $dy);
        $i2++;
    }
}
say $i2;
