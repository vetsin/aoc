my @c = <r o y g b v>;
my $in = get;
sub idx($i) {
  (0, |$i.comb.map({ 
    @c.first($_, :k) 
  })).rotor(2 => -1).map({
    (.[1]-.[0])%6||6
  }).sum;
}
say idx($in);
# P2
my $bag = $in.comb.Bag;
say idx($bag.keys.sort({ 
  -(@c.first($_, :k) || 6)
}).map({ 
  $_ x $bag{$_} 
}).join)
