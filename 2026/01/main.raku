given lines.Bag.sort(-*.value)>>.key.list {
  say [*] .head(3);
  say [*] .tail(3);
}
